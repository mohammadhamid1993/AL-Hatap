import 'package:core/core.dart';
import 'package:services/services.dart' show Photo;
import 'package:supabase/supabase.dart';
import 'package:validators/validators.dart';

import 'remote.dart';

class AuthRepository {
  const AuthRepository(this._client, this._cache);

  final SupabaseClient _client;
  final OfflineCache _cache;

  String? get userId => _client.auth.currentUser?.id;

  /// The signed-in user's id, now and after every change.
  Stream<String?> watchUserId() async* {
    yield userId;
    yield* _client.auth.onAuthStateChange
        .map((state) => state.session?.user.id)
        // A failed refresh reaches the stream as an error; being offline must
        // not sign anyone out.
        .handleError((Object _) {});
  }

  /// [captcha] is Turnstile's answer, where the project asks for one.
  Future<void> signIn(String phone, String password, {String? captcha}) =>
      guard(
        () => _client.auth.signInWithPassword(
          email: _address(phone),
          password: password,
          captchaToken: captcha,
        ),
      );

  Future<void> signUp({
    required String name,
    required String phone,
    required String password,
    String? captcha,
  }) => guard(
    () => _client.auth.signUp(
      email: _address(phone),
      password: password,
      data: {'full_name': name.trim()},
      captchaToken: captcha,
    ),
  );

  Future<void> signOut() async {
    await _cache.clearPersonal();
    // Ends this device's session even when the server cannot be reached.
    try {
      await _client.auth.signOut(scope: SignOutScope.local);
    } on Exception catch (error) {
      if (failureFrom(error) is! NetworkFailure) rethrow;
    }
  }

  Future<void> changePassword({
    required String phone,
    required String current,
    required String replacement,
    String? captcha,
  }) => guard(() async {
    // Proves that whoever holds the unlocked phone also knows the password.
    await _client.auth.signInWithPassword(
      email: _address(phone),
      password: current,
      captchaToken: captcha,
    );
    await _client.auth.updateUser(UserAttributes(password: replacement));
  });

  /// Always succeeds, whether or not the phone has an account.
  Future<void> requestPasswordReset(String phone) => guard(
    () =>
        _client.rpc<void>('request_password_reset', params: {'p_phone': phone}),
  );

  Future<void> resetPassword({
    required String phone,
    required String code,
    required String password,
  }) async {
    try {
      await guard(
        () => _client.functions.invoke(
          'reset-password',
          body: {'phone': phone, 'code': code.trim(), 'password': password},
        ),
      );
    } on UnexpectedFailure catch (failure) {
      final cause = failure.cause;
      if (cause case FunctionException(details: {'error': final String code})) {
        throw RejectedFailure(code, cause: cause);
      }
      rethrow;
    }
  }

  Future<void> deleteAccount() => guard(() async {
    final folder = _client.storage.from('vehicles');
    final photos = await folder.list(path: userId);
    if (photos.isNotEmpty) {
      await folder.remove([for (final file in photos) '$userId/${file.name}']);
    }
    final pictures = _client.storage.from('avatars');
    // Row policies show people only their own.
    final own = await pictures.list();
    if (own.isNotEmpty) {
      await pictures.remove([for (final file in own) file.name]);
    }
    await _client.rpc<void>('delete_my_account');
    await signOut();
  });

  /// Shows [photo] with the customer's name, or nothing when null.
  Future<void> setAvatar(Photo? photo, {String? previous}) => guard(() async {
    final files = _client.storage.from('avatars');
    String? path;
    if (photo != null) {
      final type = photo.mimeType.split('/').last;
      path = '${newId()}.${type == 'jpeg' ? 'jpg' : type}';
      await files.uploadBinary(
        path,
        photo.bytes,
        fileOptions: FileOptions(contentType: photo.mimeType),
      );
    }
    await _client
        .from('profiles')
        .update({'avatar_path': path})
        .eq('user_id', userId!);
    if (previous != null) await cleanUp(() => files.remove([previous]));
  });

  /// Returns the stored path.
  Future<String> uploadVehiclePhoto(Photo photo) => guard(() async {
    final path = '$userId/${newId()}';
    await _client.storage
        .from('vehicles')
        .uploadBinary(
          path,
          photo.bytes,
          fileOptions: FileOptions(contentType: photo.mimeType),
        );
    return path;
  });

  /// A link to a private photo that works for one hour.
  Future<String> vehiclePhotoUrl(String path) =>
      guard(() => _client.storage.from('vehicles').createSignedUrl(path, 3600));

  /// For a photo no vehicle shows any more.
  Future<void> removeVehiclePhoto(String path) =>
      cleanUp(() => _client.storage.from('vehicles').remove([path]));

  static String _address(String phone) =>
      loginAddress(phone) ?? (throw const RejectedFailure('invalid_phone'));
}
