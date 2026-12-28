// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'customer_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CustomerL10nEn extends CustomerL10n {
  CustomerL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-Hatap';

  @override
  String get home => 'Home';

  @override
  String get services => 'Services';

  @override
  String get store => 'Store';

  @override
  String get bookings => 'Bookings';

  @override
  String get account => 'Account';

  @override
  String get homeTitle => 'Welcome';

  @override
  String get homeMessage =>
      'Oil changes, maintenance, tires and accessories in one place.';

  @override
  String get openStore => 'Open the store';

  @override
  String get servicesEmptyTitle => 'No services to show';

  @override
  String get servicesEmptyMessage => 'The centre has not added services yet.';

  @override
  String get storeEmptyTitle => 'No products to show';

  @override
  String get storeEmptyMessage => 'No products match your choice.';

  @override
  String get bookingsEmptyTitle => 'No bookings';

  @override
  String get bookingsEmptyMessage =>
      'Book your first visit at a time that suits you.';

  @override
  String get accountEmptyTitle => 'You\'re not signed in';

  @override
  String get accountEmptyMessage =>
      'Sign in to book visits, follow your orders and collect loyalty.';

  @override
  String get signUp => 'Create account';

  @override
  String get fullName => 'Full name';

  @override
  String get haveAccount => 'I have an account';

  @override
  String get noAccount => 'I don\'t have an account';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get resetIntro =>
      'Ask for a code, and the centre will send it to your registered number on WhatsApp. It works for 30 minutes.';

  @override
  String get requestCode => 'Ask for a code';

  @override
  String get codeRequested =>
      'If the number is registered, the centre will send you a code on WhatsApp.';

  @override
  String get haveCode => 'I have the code';

  @override
  String get resetCode => 'Code';

  @override
  String get newPassword => 'New password';

  @override
  String get setPassword => 'Set password';

  @override
  String get passwordChanged => 'Password changed.';

  @override
  String get currentPassword => 'Current password';

  @override
  String get changePassword => 'Change password';

  @override
  String get profile => 'Profile';

  @override
  String get marketing => 'Receive offers';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountMessage =>
      'Your account, cars, loyalty and rewards are deleted for good, and unconfirmed bookings and orders are cancelled. This cannot be undone.';

  @override
  String get vehicles => 'My cars';

  @override
  String get addVehicle => 'Add a car';

  @override
  String get editVehicle => 'Edit car';

  @override
  String get vehiclesEmptyTitle => 'No cars';

  @override
  String get vehiclesEmptyMessage =>
      'Add your car to book for it and find parts that fit.';

  @override
  String get photo => 'Car photo';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get deleteVehicleMessage =>
      'The car disappears from your account. The centre keeps its service history.';

  @override
  String get serviceHistory => 'Service history';

  @override
  String get serviceHistoryEmpty => 'No services recorded for this car.';

  @override
  String get bookNow => 'Book a visit';

  @override
  String get newBooking => 'New booking';

  @override
  String priceFrom(String price) {
    return 'From $price';
  }

  @override
  String get notBookable =>
      'This service cannot be booked in the app. Contact the centre.';

  @override
  String get chooseServices => 'Services';

  @override
  String get chooseVehicle => 'Car';

  @override
  String get chooseDay => 'Day';

  @override
  String get chooseTime => 'Time';

  @override
  String get noSlots => 'No free times on this day.';

  @override
  String get noOpenDays => 'The centre has not set its opening hours yet.';

  @override
  String get useReward => 'Use my free oil change';

  @override
  String get noteOptional => 'Notes (optional)';

  @override
  String get estimatedTotal => 'Estimated price';

  @override
  String get duration => 'Approximate time';

  @override
  String get sendBooking => 'Send booking';

  @override
  String get bookingSent =>
      'The centre has your booking. We will tell you when it is confirmed.';

  @override
  String bookingNumber(int number) {
    return 'Booking $number';
  }

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get cancelBookingMessage => 'The time becomes free for someone else.';

  @override
  String cancelUntil(String duration) {
    return 'You can cancel in the app up to $duration before the visit.';
  }

  @override
  String get freeOilChange => 'Free oil change';

  @override
  String get reason => 'Reason';

  @override
  String get search => 'Search products';

  @override
  String get allCategories => 'All';

  @override
  String get forMyCar => 'Fits my car';

  @override
  String get anyCar => 'Any car';

  @override
  String get availabilityOnOrder =>
      'Not in stock now. You can order it and the centre will confirm.';

  @override
  String get available => 'In stock';

  @override
  String get fitsAll => 'Fits every car';

  @override
  String get fits => 'Fits';

  @override
  String get specs => 'Specifications';

  @override
  String get allModels => 'all models';

  @override
  String yearsRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get addToCart => 'Add to cart';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get cart => 'Cart';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyMessage => 'Add products from the store to order them.';

  @override
  String get quantity => 'Quantity';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String get remove => 'Remove';

  @override
  String get noLongerSold =>
      'This product is no longer for sale. Remove it to continue.';

  @override
  String get checkout => 'Check out';

  @override
  String get receiveMethod => 'How to receive it';

  @override
  String get governorate => 'Governorate';

  @override
  String get location => 'Delivery location';

  @override
  String get chooseOnMap => 'Choose on the map';

  @override
  String get changeLocation => 'Change location';

  @override
  String get locationChosen => 'Location chosen';

  @override
  String get locationRequired => 'Choose the delivery location on the map.';

  @override
  String get locationPrivacy =>
      'The location is used only to deliver this order, then deleted.';

  @override
  String get useThisLocation => 'Use this location';

  @override
  String get myLocation => 'My location';

  @override
  String get locationUnavailable =>
      'Your location could not be found. Move the map to it.';

  @override
  String get mapHint => 'Move the map until the pin is over the place.';

  @override
  String get sendOrder => 'Send order';

  @override
  String get orderSent =>
      'The centre has your order. We will tell you when it is confirmed.';

  @override
  String get openMap => 'Open location in maps';

  @override
  String get orders => 'My orders';

  @override
  String orderNumber(int number) {
    return 'Order $number';
  }

  @override
  String get ordersEmptyTitle => 'No orders';

  @override
  String get ordersEmptyMessage => 'Your store orders will appear here.';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get cancelOrderMessage =>
      'The centre will not process it once cancelled.';

  @override
  String get reorder => 'Order again';

  @override
  String get share => 'Share';

  @override
  String get contactWhatsApp => 'Contact on WhatsApp';

  @override
  String orderQuestion(int number) {
    return 'Hello, I have a question about order $number.';
  }

  @override
  String get track => 'Progress';

  @override
  String get notFound => 'We could not find this page in your account.';

  @override
  String get loyalty => 'Loyalty card';

  @override
  String loyaltyRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more for a free oil change',
      one: '1 more for a free oil change',
      zero: 'Card complete',
    );
    return '$_temp0';
  }

  @override
  String loyaltyProgress(int done, int target) {
    return '$done of $target';
  }

  @override
  String loyaltyRule(int target) {
    return 'Every $target paid oil changes earn a free one: oil, filter and labour.';
  }

  @override
  String rewardsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count free oil changes',
      one: 'You have a free oil change',
    );
    return '$_temp0';
  }

  @override
  String get rewards => 'Rewards';

  @override
  String rewardEarned(String date) {
    return 'Earned on $date';
  }

  @override
  String rewardUsed(String date) {
    return 'Used on $date';
  }

  @override
  String get history => 'History';

  @override
  String get historyEmpty => 'Nothing recorded yet.';

  @override
  String get inviteTitle => 'Visited us before?';

  @override
  String get inviteMessage =>
      'Enter the invitation code the centre sent you to move your past visits to this account.';

  @override
  String get inviteCode => 'Invitation code';

  @override
  String get link => 'Link';

  @override
  String get linked => 'Your past visits are now in this account.';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsEmptyTitle => 'No notifications';

  @override
  String get notificationsEmptyMessage =>
      'Updates on bookings, orders and loyalty will appear here.';

  @override
  String get markRead => 'Mark all as read';

  @override
  String get offers => 'Offers';

  @override
  String get featured => 'Featured products';

  @override
  String get seeAll => 'See all';

  @override
  String get visitUs => 'Visit us';

  @override
  String unread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
    );
    return '$_temp0';
  }

  @override
  String get pushOffer =>
      'Turn on notifications to hear as soon as your bookings and orders change.';

  @override
  String get pushEnable => 'Turn on notifications';

  @override
  String get pushBlocked =>
      'Notifications are off in your device or browser settings. Turn them on there to get updates.';

  @override
  String get pushOn => 'Notifications are on for this device.';

  @override
  String get pushDisable => 'Turn off';

  @override
  String get privacy => 'Privacy policy';

  @override
  String get privacyIntro =>
      'This explains what the Al-Hatap Center app keeps about you, why, and how to delete it.';

  @override
  String get privacyDataTitle => 'What we keep';

  @override
  String get privacyData =>
      'Your name and phone number, your cars and their photos if you add them, your bookings, orders, the work done on your cars and your loyalty status. Your password is stored encrypted, and nobody at the center can read it.';

  @override
  String get privacyDeliveryTitle => 'Delivery address and location';

  @override
  String get privacyDelivery =>
      'We ask for your device\'s location only when you press the locate button for a delivery order. The address and location are kept with the order and deleted automatically some time after it ends. We never track you.';

  @override
  String get privacyUseTitle => 'How we use it';

  @override
  String get privacyUse =>
      'To carry out your bookings and orders, follow the upkeep of your cars and tell you about updates. We send offers only if you agree. We do not sell your data or show ads.';

  @override
  String get privacySharingTitle => 'Who processes it for us';

  @override
  String get privacySharing =>
      'Data is stored with Supabase, and our website is served by Cloudflare. If you turn on notifications, OneSignal and the services of Google, Apple and your browser receive their text and an identifier for your device. Opening the map requests its images from a map provider. If you open WhatsApp, its own policy applies.';

  @override
  String get privacyDeleteTitle => 'Deleting your account';

  @override
  String get privacyDelete =>
      'Open My account, then Profile, then Delete account, in the app or on the website. Your name, phone, addresses, photos and plate numbers are deleted at once. Amounts and dates stay, tied to nobody, because the center\'s accounts depend on them.';

  @override
  String get privacyContactTitle => 'Questions about your data';

  @override
  String get privacyContact => 'Contact the center on WhatsApp or visit it.';

  @override
  String get signUpPrivacy =>
      'By creating an account you agree to the privacy policy.';

  @override
  String wasPrice(String price) {
    return 'Was $price';
  }

  @override
  String discount(int percent) {
    return '$percent% off';
  }

  @override
  String get pauseSlides => 'Pause slides';

  @override
  String get playSlides => 'Play slides';

  @override
  String get previousSlide => 'Previous offer';

  @override
  String get nextSlide => 'Next offer';

  @override
  String get installApp => 'Install the app';

  @override
  String get installTitle => 'Install our app on your phone';

  @override
  String get installMessage =>
      'Opens from your home screen with one tap, and notifies you about bookings and orders.';

  @override
  String get install => 'Install';

  @override
  String get installHow => 'How to install';

  @override
  String get later => 'Later';

  @override
  String get gotIt => 'Got it';

  @override
  String get installIos1 =>
      'Tap the Share button in your browser. It may be inside the three-dot button.';

  @override
  String get installIos2 => 'Choose \"Add to Home Screen\", then \"Add\".';

  @override
  String get installIos3 =>
      'Open the app from its new icon, then turn on notifications.';

  @override
  String get installAndroid1 =>
      'Open the browser menu (three dots or three lines).';

  @override
  String get installAndroid2 =>
      'Choose \"Install app\" or \"Add to Home screen\".';

  @override
  String get installAndroid3 => 'Open the app from its new icon.';

  @override
  String get installInApp1 =>
      'You are browsing inside another app, which cannot install this one.';

  @override
  String get installInApp2 =>
      'Open this page\'s menu and choose to open it in a browser, such as Safari or Chrome.';

  @override
  String get installInApp3 => 'You will be offered the installation there.';

  @override
  String get pushTitle => 'Turn on notifications';
}
