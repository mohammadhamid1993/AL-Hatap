// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shared_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SharedL10nEn extends SharedL10n {
  SharedL10nEn([String locale = 'en']) : super(locale);

  @override
  String get centerName => 'Al-Hatap Auto Service Center';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get appearanceLight => 'Light';

  @override
  String get settingNotSaved =>
      'The change is applied, but it couldn\'t be saved on this device.';

  @override
  String get notFoundTitle => 'This page doesn\'t exist';

  @override
  String get notFoundMessage => 'The link may be old or mistyped.';

  @override
  String get backToHome => 'Back to home';

  @override
  String get connectionMissing => 'The app isn\'t connected to a server yet.';

  @override
  String connectionInvalid(String keys) {
    return 'Server settings are invalid: $keys';
  }

  @override
  String serverError(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'invalid_phone':
          'That phone number is not valid. Write it like 07701234567.',
      'invalid_name': 'Enter a name of at least two letters.',
      'invalid_credentials': 'The phone number or password is wrong.',
      'user_already_exists': 'This number already has an account. Sign in, or ask for help with the password.',
      'weak_password': 'That password is too short. Use at least 8 characters.',
      'same_password': 'The new password is the same as the current one.',
      'over_request_rate_limit':
          'Too many attempts. Wait a little and try again.',
      'invalid_code': 'That code is wrong or has expired.',
      'mfa_verification_failed': 'The authenticator code is wrong.',
      'account_blocked': 'Your account is suspended. Contact the centre.',
      'not_authenticated': 'Sign in first.',
      'forbidden': 'You are not allowed to do this.',
      'not_found': 'This item no longer exists.',
      'slot_unavailable': 'That time is no longer available. Choose another.',
      'service_unavailable':
          'One of the chosen services is no longer available.',
      'too_many_bookings': 'You have reached the limit of open bookings.',
      'too_late_to_cancel':
          'It is too late to change or cancel in the app. Contact the centre.',
      'vehicle_not_found': 'The chosen car was not found.',
      'vehicle_has_bookings': 'This car has an open booking. Cancel it first.',
      'too_many_vehicles': 'You have reached the limit of cars.',
      'invalid_year': 'The year is not valid.',
      'no_reward_available': 'There is no reward available.',
      'reward_not_applicable': 'The reward is for oil changes only.',
      'reward_must_be_free': 'With a reward the amount must be zero.',
      'reward_available': 'The customer has an unused free oil change.',
      'reward_already_used':
          'The reward this earned has been used, so it cannot be voided.',
      'product_unavailable': 'A product is no longer for sale. Check the cart.',
      'price_changed':
          'The price has changed. Check the new total, then send the order.',
      'too_many_orders': 'You have too many orders waiting for confirmation.',
      'delivery_unavailable': 'Delivery is not available for this governorate.',
      'has_active_orders': 'An order or booking is in progress. The account can be deleted once it is finished.',
      'is_admin': 'An administrator account cannot be deleted.',
      'invalid_transition': 'The status has changed. Refresh and try again.',
      'insufficient_stock': 'There is not enough stock.',
      'reason_required': 'Enter a reason.',
      'invalid_amount': 'The amount is not valid.',
      'invalid_quantity': 'The quantity is not valid.',
      'invalid_value': 'One of the values is not valid.',
      'invalid_period': 'The period is not valid.',
      'already_exists': 'This already exists.',
      'already_voided': 'This was already voided.',
      'in_use': 'It cannot be deleted because other records use it. You can deactivate it.',
      'account_exists': 'This number has an account in the app.',
      'customer_exists': 'This customer is already registered.',
      'customer_not_found': 'This customer no longer exists.',
      'order_not_editable': 'This order can no longer be changed.',
      'already_queued': 'This is already waiting to be sent.',
      'offer_not_showing':
          'The offer is not showing now. Turn it on and check its dates.',
      'already_announced': 'This offer was already announced.',
      'file_too_large': 'The picture is too large. The limit is 5 MB.',
      'coupon_invalid': 'This coupon is not valid.',
      'coupon_expired': 'This coupon has expired.',
      'coupon_minimum': 'The amount is below the minimum for this coupon.',
      'coupon_already_used': 'You have already used this coupon.',
      'coupon_used_up': 'This coupon has been used up.',
      'already_reviewed': 'We already have your review. Thank you.',
      'invalid_date': 'Choose a date after today.',
      'comments_closed': 'Comments are closed.',
      'too_many_attempts': 'Too many attempts. Try again later.',
      'booking_not_movable': 'This booking cannot be moved now.',
      'booking_not_open': 'This booking is closed.',
      'already_answered': 'This was already answered.',
      'not_a_new_customer': 'A friend’s code is for new customers only.',
      'already_invited': 'You have already used a friend’s code.',
      'captcha_failed':
          'We could not check that you are not a robot. Try again.',
      'no_account': 'This customer has no account in the app.',
      'no_account_with_phone': 'No account has this number. The person must first sign up in the customer app.',
      'is_owner': 'An owner’s rights cannot be changed.',
      'no_recipients': 'Nobody can receive this at present.',
      'invalid_levels': 'Each level needs more visits than the one before.',
      'other': 'That did not work. Try again.',
    });
    return '$_temp0';
  }

  @override
  String get errorNetwork => 'No internet connection. Try again.';

  @override
  String get errorSession => 'Your session has ended. Sign in again.';

  @override
  String get errorUnexpected => 'Something went wrong. Try again.';

  @override
  String get retry => 'Try again';

  @override
  String get offlineNotice =>
      'No connection. Showing the last data saved on this device.';

  @override
  String get captchaTitle => 'One moment, checking you are not a robot';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get saved => 'Saved';

  @override
  String get phone => 'Phone number';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get passwordRule => 'At least 8 characters';

  @override
  String get notConnectedTitle => 'The app is not ready yet';

  @override
  String price(String amount) {
    return '$amount IQD';
  }

  @override
  String get free => 'Free';

  @override
  String minutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String bookingStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending': 'Waiting for confirmation',
      'confirmed': 'Confirmed',
      'in_progress': 'In progress',
      'completed': 'Completed',
      'cancelled': 'Cancelled',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String orderStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending_confirmation': 'Waiting for confirmation',
      'preparing': 'Preparing',
      'ready_for_pickup': 'Ready for pickup',
      'out_for_delivery': 'Out for delivery',
      'completed': 'Completed',
      'rejected': 'Declined',
      'cancelled': 'Cancelled',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String fulfillment(String method) {
    String _temp0 = intl.Intl.selectLogic(method, {
      'delivery': 'Delivery',
      'pickup': 'Pickup from the centre',
      'other': '$method',
    });
    return '$_temp0';
  }

  @override
  String get loadMore => 'Show more';

  @override
  String get cannotOpen => 'Your device could not open this link.';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get discount => 'Discount';

  @override
  String discountWithCode(String code) {
    return 'Discount ($code)';
  }

  @override
  String get deliveryFee => 'Delivery fee';

  @override
  String get total => 'Total';

  @override
  String get payInCash => 'Pay in cash on hand-over';

  @override
  String get make => 'Make';

  @override
  String get model => 'Model';

  @override
  String get other => 'Not in the list';

  @override
  String get makeName => 'Make name';

  @override
  String get modelName => 'Model name';

  @override
  String get year => 'Year';

  @override
  String get plate => 'Plate number';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get search => 'Search';

  @override
  String get unsavedTitle => 'Changes not saved';

  @override
  String get unsavedMessage =>
      'If you leave now, what you typed on this page is lost.';

  @override
  String get unsavedLeave => 'Leave without saving';
}
