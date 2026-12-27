import 'package:models/models.dart';

abstract final class Routes {
  static const home = '/';

  static const services = '/services';
  static String service(String id) => '$services/item/$id';

  static const store = '/store';
  static String product(String id) => '$store/product/$id';
  static const cart = '$store/cart';
  static const checkout = '$cart/checkout';

  static const bookings = '/bookings';
  static String newBooking([String? serviceId]) =>
      serviceId == null ? '$bookings/new' : '$bookings/new?service=$serviceId';
  static String booking(String id) => '$bookings/view/$id';

  static const account = '/account';
  static const settings = '$account/settings';
  static const privacy = '$account/privacy';
  static const profile = '$account/profile';
  static const vehicles = '$account/vehicles';
  static const newVehicle = '$vehicles/new';
  static String vehicle(String id) => '$vehicles/view/$id';
  static const orders = '$account/orders';
  static String order(String id) => '$orders/view/$id';
  static const loyalty = '$account/loyalty';
  static const notifications = '$account/notifications';

  /// [from] is where to continue after signing in.
  static String signIn([String? from]) => _auth('sign-in', from);
  static String signUp([String? from]) => _auth('sign-up', from);
  static const resetPassword = '$account/reset-password';

  static String _auth(String page, String? from) => Uri(
    path: '$account/$page',
    queryParameters: from == null ? null : {'from': from},
  ).toString();

  /// Only paths inside this app: the value comes from the address bar.
  static String afterSignIn(String? from) =>
      from != null && RegExp(r'^/(?![/\\])').hasMatch(from) ? from : account;
}

/// The page a notification is about.
String? notificationRoute(NotificationType type, String? entityId) =>
    switch (type) {
      NotificationType.booking when entityId != null => Routes.booking(
        entityId,
      ),
      NotificationType.order when entityId != null => Routes.order(entityId),
      NotificationType.loyalty => Routes.loyalty,
      NotificationType.offer => Routes.home,
      _ => null,
    };
