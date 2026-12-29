// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'admin_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AdminL10nEn extends AdminL10n {
  AdminL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-Hatap Admin';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get bookings => 'Bookings';

  @override
  String get orders => 'Orders';

  @override
  String get services => 'Services';

  @override
  String get products => 'Products';

  @override
  String get inventory => 'Inventory';

  @override
  String get customers => 'Customers';

  @override
  String get offers => 'Offers';

  @override
  String get reports => 'Reports';

  @override
  String get reason => 'Reason';

  @override
  String numberBetween(Object min, Object max) {
    return 'Enter a number from $min to $max';
  }

  @override
  String codeSendOnly(Object phone) {
    return 'Send it to this number only: $phone';
  }

  @override
  String validUntil(Object time) {
    return 'Valid until $time';
  }

  @override
  String get sendWhatsApp => 'Send on WhatsApp';

  @override
  String get makeMainPicture => 'Make this the main picture';

  @override
  String get addPicture => 'Add a picture';

  @override
  String get rewardFound => 'The customer has a free oil change';

  @override
  String get rewardFoundMessage =>
      'Use the free oil change now, or keep it for another visit?';

  @override
  String get rewardKeep => 'Keep it';

  @override
  String get rewardUse => 'Use the free oil change';

  @override
  String get hidden => 'Hidden';

  @override
  String get notFound => 'This item doesn\'t exist or was deleted.';

  @override
  String get deniedTitle => 'This is not an administrator account';

  @override
  String get deniedMessage =>
      'Ask the owner to add you under Settings, Staff, or sign in with another account.';

  @override
  String get codePrompt =>
      'Open your authenticator app and enter the code it shows.';

  @override
  String get authenticatorCode => 'Authenticator code';

  @override
  String get sixDigits => 'The code has 6 digits';

  @override
  String get confirm => 'Confirm';

  @override
  String get enrolIntro =>
      'The panel needs a second sign-in step. Install an authenticator app such as Google Authenticator on your phone, then start.';

  @override
  String get enrolStart => 'Start setup';

  @override
  String get enrolQr =>
      'Scan this code with the authenticator app, then enter the number it shows.';

  @override
  String get enrolByHand => 'Or enter this key by hand';

  @override
  String get today => 'Today';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get customPeriod => 'Custom period';

  @override
  String get periodTooLong => 'The longest period is one year.';

  @override
  String get topProducts => 'Top products';

  @override
  String get topServices => 'Top services';

  @override
  String get waitingOrders => 'Orders to confirm';

  @override
  String get waitingBookings => 'Bookings to confirm';

  @override
  String get nothingWaiting => 'Nothing is waiting for you.';

  @override
  String get lowStock => 'Low stock';

  @override
  String get low => 'Low';

  @override
  String get passwordRequests => 'Password requests';

  @override
  String get revenue => 'Revenue';

  @override
  String get revenueProducts => 'Products';

  @override
  String get revenueServices => 'Services';

  @override
  String get revenueNote =>
      'Revenue is what completed orders and services brought in. It is not profit.';

  @override
  String get noneInPeriod => 'Nothing in this period.';

  @override
  String get newCustomers => 'New customers';

  @override
  String get totalCustomers => 'All customers';

  @override
  String get deletedCustomer => 'Deleted customer';

  @override
  String get waiting => 'To confirm';

  @override
  String get day => 'Day';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get monthHint =>
      'The number is how many bookings there are. Press a day to see them.';

  @override
  String bookingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
      zero: 'no bookings',
    );
    return '$_temp0';
  }

  @override
  String get noBookings => 'No bookings';

  @override
  String get noBookingsMessage => 'There are no bookings in this period.';

  @override
  String bookingNumber(Object number) {
    return 'Booking $number';
  }

  @override
  String get customerNote => 'Customer\'s note';

  @override
  String bookingMessage(Object number, Object time, Object status) {
    return 'Hello, about your booking $number at Al-Hatap on $time. Status: $status.';
  }

  @override
  String priceFrom(Object price) {
    return 'From $price';
  }

  @override
  String get rewardRequested => 'Asked to use the free oil change';

  @override
  String get confirmBooking => 'Accept';

  @override
  String get startWork => 'Start work';

  @override
  String get completeBooking => 'Complete booking';

  @override
  String get completeIntro => 'Enter what was paid for each service.';

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get history => 'Status history';

  @override
  String get call => 'Call';

  @override
  String get openCustomer => 'Open customer';

  @override
  String orderNumber(Object number) {
    return 'Order $number';
  }

  @override
  String get active => 'In progress';

  @override
  String get ended => 'Ended';

  @override
  String get all => 'All';

  @override
  String get noOrders => 'No orders';

  @override
  String get noOrdersMessage => 'No orders match this filter.';

  @override
  String get invoice => 'Invoice';

  @override
  String get notEnoughStock => 'Not enough stock';

  @override
  String get notEnoughStockMessage =>
      'The order was not changed. Add the missing stock, or decline the order.';

  @override
  String neededOfAvailable(Object needed, Object available) {
    return 'Needs $needed, has $available';
  }

  @override
  String get editDeliveryFee => 'Change delivery fee';

  @override
  String get confirmOrder => 'Accept order';

  @override
  String get markReady => 'Ready for pickup';

  @override
  String get markOut => 'Out for delivery';

  @override
  String get markCompleted => 'Handed over';

  @override
  String orderMessage(Object number, Object total, Object status) {
    return 'Hello, about your order $number from Al-Hatap for $total. Status: $status.';
  }

  @override
  String get rejectOrder => 'Decline order';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get locationRemoved =>
      'The delivery location was removed when its retention period ended.';

  @override
  String get openMap => 'Open in maps';

  @override
  String get print => 'Print';

  @override
  String get shareInvoice => 'Share invoice';

  @override
  String get customer => 'Customer';

  @override
  String get receiving => 'Hand-over';

  @override
  String get category => 'Category';

  @override
  String get categories => 'Categories';

  @override
  String get nameAr => 'Arabic name';

  @override
  String get nameEn => 'English name (optional)';

  @override
  String get visible => 'Visible to customers';

  @override
  String get categoryEmpty => 'No services in this category.';

  @override
  String get newService => 'New service';

  @override
  String get editService => 'Edit service';

  @override
  String get deleteForever => 'This will be deleted for good.';

  @override
  String get descriptionAr => 'Arabic description';

  @override
  String get descriptionEn => 'English description (optional)';

  @override
  String get price => 'Price (IQD)';

  @override
  String get priceIsStarting => 'This is a starting price';

  @override
  String get durationMinutes => 'Duration in minutes';

  @override
  String get sortOrder => 'Order in lists';

  @override
  String get sortOrderHelp => 'Lower numbers come first';

  @override
  String get countsForLoyalty => 'Counts towards loyalty (oil change)';

  @override
  String get bookable => 'Can be booked in the app';

  @override
  String get noProducts => 'No products';

  @override
  String get noProductsMessage =>
      'No products match, or none have been added yet.';

  @override
  String get featured => 'Featured';

  @override
  String get noCategories => 'There are no categories yet.';

  @override
  String get newProduct => 'New product';

  @override
  String get editProduct => 'Edit product';

  @override
  String get addSpec => 'Add a specification';

  @override
  String get specLabelAr => 'Arabic label';

  @override
  String get specValueAr => 'Arabic value';

  @override
  String get specLabelEn => 'English label (optional)';

  @override
  String get specValueEn => 'English value (optional)';

  @override
  String get specs => 'Specifications';

  @override
  String get addFit => 'Add a compatible car';

  @override
  String get allModels => 'All models';

  @override
  String get yearFrom => 'From year (optional)';

  @override
  String get yearTo => 'To year (optional)';

  @override
  String get fits => 'Compatible cars';

  @override
  String get fitsAll => 'Fits every car';

  @override
  String get addCategoryFirst => 'Add a category first';

  @override
  String get initialQuantity => 'Quantity in stock now';

  @override
  String get noLowStock => 'No products are low on stock.';

  @override
  String quantityIs(Object count) {
    return 'Quantity: $count';
  }

  @override
  String get pendingChanges => 'Changes not on the server yet';

  @override
  String get waitingToSend => 'Waiting for a connection';

  @override
  String get discard => 'Discard change';

  @override
  String get sendNow => 'Send now';

  @override
  String get addStock => 'Add stock';

  @override
  String get removeStock => 'Remove stock';

  @override
  String get quantity => 'Quantity';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get savedForLater =>
      'No connection. The change is saved and will be sent once you are back online.';

  @override
  String get lowStockThreshold => 'Low-stock limit';

  @override
  String get movements => 'Stock movements';

  @override
  String get noMovements => 'No movements yet.';

  @override
  String stockReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'initial': 'Opening stock',
      'restock': 'Restock',
      'adjustment': 'Adjustment',
      'order_confirmed': 'Order confirmed',
      'order_cancelled': 'Order cancelled',
      'other': '$reason',
    });
    return '$_temp0';
  }

  @override
  String get newCustomer => 'New customer account';

  @override
  String get fullName => 'Full name';

  @override
  String get newCustomerNote =>
      'Enter the customer and their car, then send them the link on WhatsApp. They choose a password and find their car, services and loyalty card ready.';

  @override
  String get customerExists => 'This number is already registered';

  @override
  String get accountExistsMessage =>
      'An app account uses this number. Numbers are not verified, so check who the customer is before using it.';

  @override
  String get customerExistsMessage =>
      'There is already a customer record with this number.';

  @override
  String get createAnyway => 'Create a separate record';

  @override
  String get searchCustomers => 'Search by name or phone';

  @override
  String get noCustomers => 'No customers';

  @override
  String get noCustomersMessage => 'No customers match.';

  @override
  String get noName => 'No name';

  @override
  String get withoutAccount => 'No account';

  @override
  String get blocked => 'Suspended';

  @override
  String get passwordRequestsNote =>
      'Check that you are dealing with the owner of the number, then send the code to that same number.';

  @override
  String get noPasswordRequests => 'No requests';

  @override
  String get codeAlreadyIssued =>
      'A code was issued. Issuing a new one cancels it.';

  @override
  String get issueCode => 'Issue code';

  @override
  String get passwordCode => 'Password code';

  @override
  String passwordCodeMessage(Object code) {
    return 'Your code to set a new password in the Al-Hatap app: $code. Do not share it.';
  }

  @override
  String get reject => 'Decline';

  @override
  String get recordVisit => 'Record a visit';

  @override
  String get service => 'Service';

  @override
  String get vehicleOptional => 'Car (optional)';

  @override
  String get none => 'None';

  @override
  String get amountPaid => 'Amount paid (IQD)';

  @override
  String get addVehicle => 'Add a car';

  @override
  String get invitation => 'Account link';

  @override
  String invitationMessage(String name, String link) {
    return 'Hello $name, AL-HATAP Auto Service Center prepared an account for you with your cars and services. Open the link and choose a password:\n$link\nThe link is yours alone. Do not share it.';
  }

  @override
  String get invite => 'Send account link';

  @override
  String get block => 'Suspend account';

  @override
  String get unblock => 'Lift suspension';

  @override
  String get blockMessage =>
      'The customer will not be able to book or order until you lift this.';

  @override
  String greeting(Object name) {
    return 'Hello $name, this is Al-Hatap Auto Service Center.';
  }

  @override
  String get loyalty => 'Loyalty';

  @override
  String get punches => 'Oil changes counted';

  @override
  String get rewardsAvailable => 'Free oil changes available';

  @override
  String get vehicles => 'Cars';

  @override
  String get noVehicles => 'No cars registered.';

  @override
  String get serviceHistory => 'Service history';

  @override
  String get noRecords => 'No services recorded.';

  @override
  String get voidRecord => 'Void record';

  @override
  String get voided => 'Voided';

  @override
  String get deleteCustomer => 'Delete customer';

  @override
  String get noOffers => 'No offers';

  @override
  String get noOffersMessage =>
      'Add an offer to show it on the app\'s home page.';

  @override
  String get stopped => 'Stopped';

  @override
  String get expired => 'Ended';

  @override
  String startsOn(Object date) {
    return 'Starts $date';
  }

  @override
  String get showingNow => 'Showing now';

  @override
  String get newOffer => 'New offer';

  @override
  String get editOffer => 'Edit offer';

  @override
  String get pictureRequired => 'Choose a picture for the offer.';

  @override
  String get choosePicture => 'Choose picture';

  @override
  String get titleAr => 'Arabic title';

  @override
  String get titleEn => 'English title (optional)';

  @override
  String get startsOnLabel => 'First day';

  @override
  String get endsOnLabel => 'Last day (optional)';

  @override
  String get opens => 'Opens';

  @override
  String get product => 'Product';

  @override
  String get activeOffer => 'Offer is on';

  @override
  String get date => 'Date';

  @override
  String get ordersCompleted => 'Completed orders';

  @override
  String get servicesDone => 'Services done';

  @override
  String get times => 'Times';

  @override
  String get count => 'Count';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get centre => 'Centre details';

  @override
  String get bookingSettings => 'Bookings and working hours';

  @override
  String get delivery => 'Delivery';

  @override
  String get vehicleNames => 'Car makes and models';

  @override
  String get auditLog => 'Activity log';

  @override
  String get whatsappNumber => 'The centre\'s WhatsApp number';

  @override
  String get addressAr => 'Address in Arabic';

  @override
  String get addressEn => 'Address in English';

  @override
  String get mapLocation => 'Map location';

  @override
  String get mapLocationHelp =>
      'Copy the coordinates from Google Maps, like 33.3152, 44.3661';

  @override
  String get loyaltyCount => 'Oil changes needed for a free one';

  @override
  String get retentionDays => 'Days to keep a delivery location';

  @override
  String get retentionHelp =>
      'Counted after the order ends, then the location is deleted';

  @override
  String get workingHours => 'Working hours';

  @override
  String get opensAt => 'Opens at';

  @override
  String get closesAt => 'Closes at';

  @override
  String get closed => 'Closed';

  @override
  String get holidays => 'Holidays';

  @override
  String get addHoliday => 'Add a holiday';

  @override
  String get noHolidays => 'No upcoming holidays.';

  @override
  String get holidayNote =>
      'Holidays and changed hours do not cancel existing bookings.';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get capacity => 'Cars served at the same time';

  @override
  String get maxPerDay => 'Most bookings per day (optional)';

  @override
  String get emptyMeansNoLimit => 'Leave empty for no limit';

  @override
  String get maxPerCustomer => 'Most open bookings per customer';

  @override
  String get slotInterval => 'Time between slots';

  @override
  String get minNotice => 'Shortest notice before a booking (minutes)';

  @override
  String get maxDaysAhead => 'Furthest ahead to book (days)';

  @override
  String get cancelCutoff => 'Latest cancellation before a booking (minutes)';

  @override
  String get defaultFee => 'Standard delivery fee';

  @override
  String get deliverHere => 'Deliver to this governorate';

  @override
  String get specialFee => 'Special fee (optional)';

  @override
  String get emptyMeansDefault => 'Leave empty to use the standard fee';

  @override
  String get deliveryAvailable => 'Delivery is available';

  @override
  String get governorates => 'Governorates';

  @override
  String get noDeliveryHere => 'No delivery';

  @override
  String get addMake => 'Add a make';

  @override
  String get addModel => 'Add a model';

  @override
  String get deleteMake => 'Delete make';

  @override
  String get deleteMakeMessage =>
      'The make and all its models will be deleted for good.';

  @override
  String auditAction(String action) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'insert': 'Added',
      'update': 'Changed',
      'delete': 'Deleted',
      'set_booking_status': 'Status changed',
      'complete_booking': 'Completed',
      'record_visit': 'Visit recorded',
      'void_service_record': 'Voided',
      'set_order_status': 'Status changed',
      'set_order_delivery_fee': 'Delivery fee changed',
      'create_walk_in_customer': 'Created',
      'set_customer_blocked': 'Suspended or restored',
      'create_invitation': 'Invitation created',
      'redeem_invitation': 'Record linked',
      'issue_password_reset': 'Code issued',
      'reject_password_reset': 'Declined',
      'delete_customer': 'Deleted',
      'resend_notification': 'Sent again',
      'announce_offer': 'Announced',
      'propose_extra': 'Extra work proposed',
      'reschedule_booking': 'Time changed',
      'send_message': 'Notification sent',
      'send_broadcast': 'Notification sent',
      'delete_comment': 'Comment deleted',
      'other': '$action',
    });
    return '$_temp0';
  }

  @override
  String auditEntity(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'app_settings': 'Centre details',
      'admin_users': 'Administrators',
      'vehicle_makes': 'Car makes',
      'vehicle_models': 'Car models',
      'service_categories': 'Service categories',
      'services': 'Services',
      'service_images': 'Service pictures',
      'product_categories': 'Product categories',
      'products': 'Products',
      'product_images': 'Product pictures',
      'product_vehicle_compatibility': 'Product compatibility',
      'banners': 'Offers',
      'inventory': 'Stock',
      'booking_settings': 'Booking settings',
      'business_hours': 'Working hours',
      'holidays': 'Holidays',
      'delivery_settings': 'Delivery settings',
      'governorates': 'Governorates',
      'bookings': 'Bookings',
      'orders': 'Orders',
      'service_records': 'Service history',
      'profiles': 'Customers',
      'password_reset_requests': 'Password requests',
      'notifications': 'Notifications',
      'comments': 'Comments',
      'customer_levels': 'Customer levels',
      'coupons': 'Coupons',
      'other': '$entity',
    });
    return '$_temp0';
  }

  @override
  String get sentNotifications => 'Notification log';

  @override
  String get noNotifications => 'No notifications have been sent yet.';

  @override
  String get resend => 'Send again';

  @override
  String pushState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'queued': 'Waiting to be sent',
      'accepted': 'Handed to the push service',
      'delivered': 'Reached the device',
      'failed': 'Not delivered',
      'other': '$state',
    });
    return '$_temp0';
  }

  @override
  String pushError(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'not_subscribed':
          'The customer has notifications off and sees this only in the app.',
      'expired': 'It became too old before it could be sent.',
      'no_account': 'The customer no longer has an account.',
      'unreachable': 'The push service could not be reached.',
      'other': 'The push service refused it. ($code)',
    });
    return '$_temp0';
  }

  @override
  String get oldPrice => 'Price before discount (IQD)';

  @override
  String get oldPriceHelp =>
      'Optional. Shown crossed out with the discount. Customers pay the current price.';

  @override
  String get coupons => 'Coupons';

  @override
  String get newCoupon => 'New coupon';

  @override
  String get editCoupon => 'Edit coupon';

  @override
  String get noCoupons => 'No coupons yet';

  @override
  String get noCouponsMessage =>
      'Create a code that customers type when they order from the store.';

  @override
  String get couponCode => 'Coupon code';

  @override
  String get couponCodeHelp => '3 to 20 letters or digits, without spaces.';

  @override
  String get couponStoreOnly =>
      'Coupons take money off products in store orders. They do not cover delivery fees or service bookings.';

  @override
  String get couponKind => 'Discount type';

  @override
  String get couponPercent => 'Percentage';

  @override
  String get couponAmount => 'Fixed amount';

  @override
  String get percentOff => 'Percent off';

  @override
  String get amountOff => 'Amount off (IQD)';

  @override
  String get maxDiscount => 'Largest discount (IQD, optional)';

  @override
  String get minSubtotal => 'Smallest order (IQD)';

  @override
  String get maxUses => 'Total uses (optional)';

  @override
  String get maxUsesPerCustomer => 'Uses per customer';

  @override
  String get activeCoupon => 'Coupon is on';

  @override
  String get usedUp => 'Used up';

  @override
  String get oilDays => 'Oil change reminder (days)';

  @override
  String get oilDaysHelp =>
      'A reminder is made after every oil change. Customers can change its date.';

  @override
  String get discountEnds => 'Last day of the discount (optional)';

  @override
  String get discountEndsHelp =>
      'Customers see a countdown. The old price returns by itself after this day.';

  @override
  String get reviews => 'Reviews';

  @override
  String get noReviews => 'No reviews yet';

  @override
  String get noReviewsMessage =>
      'Customers can rate a finished booking or order. What they say appears here.';

  @override
  String get openBooking => 'Open booking';

  @override
  String get openOrder => 'Open order';

  @override
  String get customerReview => 'Customer review';

  @override
  String couponUses(Object count, Object max) {
    return 'Used $count of $max';
  }

  @override
  String couponUsesOpen(Object count) {
    return 'Used $count';
  }

  @override
  String ratingOf(Object count) {
    return '$count out of 5';
  }

  @override
  String get descriptionHelp =>
      'Start a line with a dash - to list it under “What is included”.';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get open => 'Open';

  @override
  String get comments => 'Comments';

  @override
  String get closedTitle => 'This section is not open to you';

  @override
  String get closedMessage => 'Ask the owner to add it to your permissions.';

  @override
  String get alerts => 'Notifications';

  @override
  String alertsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications: $count unread',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String get noAlerts => 'No notifications';

  @override
  String get noAlertsMessage => 'New bookings, orders and comments show here.';

  @override
  String get alertsOnPhone =>
      'To get these on your phone while the panel is closed: open the customer app, sign in with this same account and allow notifications.';

  @override
  String get lockedTitle => 'The panel is locked';

  @override
  String get lockedMessage =>
      'The panel was not used for a while. Enter the code of your authenticator app to go on where you left off.';

  @override
  String get security => 'Security and devices';

  @override
  String get lockAfter => 'Automatic lock';

  @override
  String get lockHelp =>
      'The panel locks on this device when it is not used for this long, and opens with the authenticator code.';

  @override
  String minutes(String count) {
    return '$count minutes';
  }

  @override
  String get devices => 'Devices signed in to your account';

  @override
  String get devicesHelp =>
      'If you see a device you do not know, sign it out and change your password.';

  @override
  String get endOthers => 'Sign out of all other devices';

  @override
  String get endedOthers => 'Signed out of the other devices.';

  @override
  String get thisDevice => 'This device';

  @override
  String get endSession => 'Sign out';

  @override
  String signedInAt(String time) {
    return 'Signed in: $time';
  }

  @override
  String lastSeen(String time) {
    return 'Last used: $time';
  }

  @override
  String get commentsEverywhere =>
      'Comments are open on all services and products';

  @override
  String get takesComments => 'Takes comments';

  @override
  String get noComments => 'No comments yet';

  @override
  String get noCommentsMessage =>
      'What customers write on services and products shows here.';

  @override
  String get reply => 'Reply';

  @override
  String get replyText => 'Your reply, in the name of the centre';

  @override
  String get send => 'Send';

  @override
  String get deleteComment => 'Delete comment';

  @override
  String get deleteCommentMessage =>
      'The comment and all replies to it will be deleted.';

  @override
  String get centreReply => 'Reply of the centre';

  @override
  String get closeComments => 'Close its comments';

  @override
  String get openComments => 'Open its comments';

  @override
  String get rejectBooking => 'Reject';

  @override
  String get moveBooking => 'Change time';

  @override
  String get moved => 'Time changed';

  @override
  String get reasonFull => 'That time is full';

  @override
  String get reasonClosed => 'The centre is closed then';

  @override
  String get reasonParts => 'The part is not available';

  @override
  String get reasonStock => 'Out of stock';

  @override
  String get reasonArea => 'We do not deliver there';

  @override
  String get reasonNoAnswer => 'We could not reach you';

  @override
  String get chooseTime => 'Choose a time';

  @override
  String get noFreeTimes => 'No free times on this day.';

  @override
  String get freeHour => 'Free';

  @override
  String get extras => 'Extra work';

  @override
  String get addExtra => 'Extra work the customer approves';

  @override
  String get askCustomer => 'Send to the customer';

  @override
  String get extraHelp =>
      'The customer gets the price and accepts or declines on their phone. What they accepted is recorded when the booking is completed.';

  @override
  String get extraName => 'Work needed';

  @override
  String extraStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'waiting': 'Waiting for the customer',
      'accepted': 'Accepted',
      'declined': 'Declined',
      'withdrawn': 'Withdrawn',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String get extraWaiting => 'Extra work waits for the customer';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get customerCreated => 'The customer was created. Finish the rest.';

  @override
  String get withCar => 'Add their car';

  @override
  String get withService => 'Record a service done for them';

  @override
  String get createAndSend => 'Create and send the link';

  @override
  String get level => 'Level (visits)';

  @override
  String levelName(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'silver': 'Silver',
      'gold': 'Gold',
      'diamond': 'Diamond',
      'other': '$level',
    });
    return '$_temp0';
  }

  @override
  String get levels => 'Customer levels';

  @override
  String get levelsHelp =>
      'A customer rises by the number of visits, and sees the perks you write here.';

  @override
  String get levelVisits => 'Starts at this many visits';

  @override
  String get perksAr => 'Perks in Arabic (optional)';

  @override
  String get perksEn => 'Perks in English (optional)';

  @override
  String get sendMessage => 'Send a notification';

  @override
  String get broadcasts => 'Notify customers';

  @override
  String get noBroadcasts => 'Nothing sent yet';

  @override
  String get noBroadcastsMessage =>
      'Send a greeting, an offer, a product or a service to all your customers or to some of them.';

  @override
  String get notifyAbout => 'Notify customers';

  @override
  String broadcastKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'greeting': 'Greeting or news',
      'offer': 'Offer',
      'product': 'Product',
      'service': 'Service',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String get offer => 'Offer';

  @override
  String get offerNotShowing => 'not showing now';

  @override
  String get kindTitle => 'What about?';

  @override
  String get audienceTitle => 'Who to?';

  @override
  String audienceGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'all': 'All customers',
      'make': 'By make of car',
      'level': 'By level',
      'away': 'Not here for a while',
      'newcomers': 'Never been here',
      'people': 'Customers I choose',
      'other': '$group',
    });
    return '$_temp0';
  }

  @override
  String audienceMake(Object make) {
    return 'Owners of $make';
  }

  @override
  String audienceLevel(Object level) {
    return '$level level';
  }

  @override
  String get customerLevel => 'Level';

  @override
  String audienceAway(int days) {
    return 'Not here for $days days';
  }

  @override
  String get awayFor => 'Last visit more than';

  @override
  String daysCount(int days) {
    return '$days days ago';
  }

  @override
  String audiencePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count customers',
      one: 'One customer',
    );
    return '$_temp0';
  }

  @override
  String get choosePeople => 'Choose customers';

  @override
  String get peopleHelp => 'Up to 20 customers with an account in the app.';

  @override
  String previewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reaches $count customers.',
      one: 'Reaches one customer.',
      zero: 'Reaches nobody at present.',
    );
    return '$_temp0';
  }

  @override
  String previewNotAgreed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count customers did not agree to offers and are left out.',
      one: 'One customer did not agree to offers and is left out.',
    );
    return '$_temp0';
  }

  @override
  String readBy(int read, int all) {
    return 'Read by $read of $all';
  }

  @override
  String get ideas => 'Ready ideas';

  @override
  String get ideaFridayTitle => 'Blessed Friday';

  @override
  String get ideaFridayBody => 'Al-Hatap wishes you a blessed Friday.';

  @override
  String get ideaEidTitle => 'Eid Mubarak';

  @override
  String get ideaEidBody => 'Best wishes from everyone at Al-Hatap.';

  @override
  String get ideaThanksTitle => 'Thank you';

  @override
  String get ideaThanksBody =>
      'It is a pleasure to look after your car. See you soon at Al-Hatap.';

  @override
  String productPitch(Object price) {
    return 'Price $price. Tap to see it and order.';
  }

  @override
  String servicePitch(Object price) {
    return 'Price $price. Tap to see it and book.';
  }

  @override
  String get newOfferTitle => 'New offer';

  @override
  String get messageTitle => 'Title';

  @override
  String get messageBody => 'Text';

  @override
  String get messageHelp =>
      'It always shows inside the customer’s app, and reaches their phone if they allowed notifications.';

  @override
  String messageSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent to $count customers.',
      one: 'Sent to one customer.',
      zero: 'Nobody to send it to.',
    );
    return '$_temp0';
  }

  @override
  String get staff => 'Staff';

  @override
  String get newStaff => 'Add staff';

  @override
  String get newStaffHelp =>
      'The person signs up in the customer app first; then add their number here. On their first sign-in to the panel they link an authenticator app.';

  @override
  String get staffMay => 'May use';

  @override
  String staffArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'bookings': 'Bookings',
      'orders': 'Orders',
      'customers': 'Customers',
      'catalog': 'Services, products and stock',
      'offers': 'Offers and notifications',
      'comments': 'Comments and reviews',
      'reports': 'Reports and revenue',
      'settings': 'Centre settings',
      'other': '$area',
    });
    return '$_temp0';
  }

  @override
  String get staffActive => 'May sign in';

  @override
  String get editStaff => 'Change permissions';

  @override
  String get removeStaff => 'Remove';

  @override
  String get removeStaffMessage =>
      'They can no longer open the panel. Their customer account stays.';

  @override
  String get owner => 'Owner';

  @override
  String get ownerMay => 'All sections, staff and the activity log';

  @override
  String auditField(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'name_ar': 'Arabic name',
      'name_en': 'English name',
      'title_ar': 'Arabic title',
      'title_en': 'English title',
      'description_ar': 'Arabic description',
      'description_en': 'English description',
      'price': 'Price',
      'old_price': 'Old price',
      'discount_ends_at': 'End of discount',
      'is_active': 'Active',
      'is_featured': 'Featured',
      'is_bookable': 'Bookable',
      'status': 'Status',
      'starts_at': 'Time',
      'ends_at': 'End',
      'quantity': 'Quantity',
      'low_stock_threshold': 'Alert level',
      'sort_order': 'Order',
      'comments_open': 'Comments open',
      'comments_enabled': 'Comments open everywhere',
      'permissions': 'Permissions',
      'delivery_fee': 'Delivery fee',
      'whatsapp_phone': 'WhatsApp number',
      'about_ar': 'About, Arabic',
      'about_en': 'About, English',
      'referral_amount': 'Referral coupon',
      'min_visits': 'Visits',
      'perks_ar': 'Perks, Arabic',
      'perks_en': 'Perks, English',
      'duration_minutes': 'Duration',
      'category_id': 'Category',
      'is_blocked': 'Blocked',
      'other': '$field',
    });
    return '$_temp0';
  }

  @override
  String get aboutAr => 'About the centre, in Arabic';

  @override
  String get aboutEn => 'About the centre, in English';

  @override
  String get aboutHelp => 'Shown on the “About” page of the customer app.';

  @override
  String get referralAmount => 'Invite-a-friend coupon (IQD)';

  @override
  String get referralHelp =>
      'The customer and their friend each get this discount after the friend’s first service. Leave it empty to turn invitations off.';

  @override
  String get referralDays => 'Days the coupon is valid';
}
