import 'package:models/models.dart';

abstract final class Routes {
  static const dashboard = '/';
  static const alerts = '/alerts';
  static const bookings = '/bookings';
  static String booking(String id) => '$bookings/view/$id';
  static const orders = '/orders';
  static String order(String id) => '$orders/view/$id';
  static String invoice(String id) => '${order(id)}/invoice';
  static const services = '/services';
  static const newService = '$services/new';
  static String service(String id) => '$services/view/$id';
  static const products = '/products';
  static const newProduct = '$products/new';
  static String product(String id) => '$products/view/$id';
  static const productCategories = '$products/categories';
  static const inventory = '/inventory';
  static String stock(String productId) => '$inventory/view/$productId';
  static const customers = '/customers';
  static const newCustomer = '$customers/new';
  static String customer(String id) => '$customers/view/$id';
  static const passwordRequests = '$customers/password-requests';
  static const comments = '/comments';
  static const reviews = '$comments/reviews';
  static const offers = '/offers';
  static const newOffer = '$offers/new';
  static String offer(String id) => '$offers/view/$id';
  static const broadcasts = '/messages';

  /// Writes a notification, begun for one customer or about one thing.
  static String newBroadcast({
    String? customer,
    String? offer,
    String? product,
    String? service,
  }) => Uri(
    path: '$broadcasts/new',
    queryParameters: switch ({
      'to': ?customer,
      'offer': ?offer,
      'product': ?product,
      'service': ?service,
    }) {
      final begun when begun.isNotEmpty => begun,
      _ => null,
    },
  ).toString();
  static const coupons = '$offers/coupons';
  static const newCoupon = '$coupons/new';
  static String coupon(String id) => '$coupons/view/$id';
  static const reports = '/reports';
  static const settings = '/settings';
  static const centreSettings = '$settings/centre';
  static const bookingSettings = '$settings/booking';
  static const deliverySettings = '$settings/delivery';
  static const vehicleSettings = '$settings/vehicles';
  static const sentNotifications = '$settings/notifications';
  static const levels = '$settings/levels';
  static const staff = '$settings/staff';
  static const security = '$settings/security';
  static const auditLog = '$settings/log';
}

/// Where an alert leads.
String? alertRoute(NotificationType type, String? id) => switch (type) {
  NotificationType.staffBooking when id != null => Routes.booking(id),
  NotificationType.staffOrder when id != null => Routes.order(id),
  NotificationType.staffComment => Routes.comments,
  NotificationType.staffReview => Routes.reviews,
  NotificationType.staffRequest => Routes.passwordRequests,
  NotificationType.staffSecurity => Routes.security,
  _ => null,
};
