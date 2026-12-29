import 'package:models/models.dart';

abstract final class Routes {
  static const home = '/';
  static const search = '/search';

  static const services = '/services';
  static String service(String id) => '$services/item/$id';
  static String serviceCategory(String id) => '$services/category/$id';

  static const store = '/store';
  static String product(String id) => '$store/product/$id';
  static const cart = '$store/cart';
  static const checkout = '$cart/checkout';

  static const bookings = '/bookings';
  static String newBooking([String? serviceId]) =>
      bookAgain([?serviceId], null);

  /// The same work on the same car.
  static String bookAgain(List<String> serviceIds, String? vehicleId) => Uri(
    path: '$bookings/new',
    queryParameters: serviceIds.isEmpty && vehicleId == null
        ? null
        : {
            if (serviceIds.isNotEmpty) 'service': serviceIds.join(','),
            'car': ?vehicleId,
          },
  ).toString();
  static String booking(String id) => '$bookings/view/$id';
  static String bookingTime(String id) => '${booking(id)}/time';

  static const account = '/account';
  static const settings = '$account/settings';
  static const about = '$account/about';
  static const privacy = '$account/privacy';
  static const profile = '$account/profile';
  static const vehicles = '$account/vehicles';
  static const newVehicle = '$vehicles/new';
  static String vehicle(String id) => '$vehicles/view/$id';
  static String vehicleHistory(String id) => '${vehicle(id)}/history';
  static const favorites = '$account/favorites';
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
String? notificationRoute(
  NotificationType type,
  String? entityId,
) => switch (type) {
  NotificationType.booking when entityId != null => Routes.booking(entityId),
  NotificationType.order when entityId != null => Routes.order(entityId),
  NotificationType.loyalty => Routes.loyalty,
  NotificationType.extra when entityId != null => Routes.booking(entityId),
  NotificationType.referral => Routes.loyalty,
  NotificationType.offer || NotificationType.reminder => Routes.home,
  NotificationType.product when entityId != null => Routes.product(entityId),
  NotificationType.service when entityId != null => Routes.service(entityId),
  NotificationType.productComment when entityId != null => Routes.product(
    entityId,
  ),
  NotificationType.serviceComment when entityId != null => Routes.service(
    entityId,
  ),
  NotificationType.test || NotificationType.message => Routes.notifications,
  _ => null,
};
