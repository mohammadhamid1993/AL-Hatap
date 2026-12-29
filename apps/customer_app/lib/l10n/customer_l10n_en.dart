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
  String get marketingOffer =>
      'Would you like to hear about offers and new products and services? You can stop this in your profile at any time.';

  @override
  String get marketingAgree => 'Yes, tell me';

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
      'So you hear at once when bookings and orders are confirmed.';

  @override
  String get pushEnable => 'Turn on notifications';

  @override
  String get pushBlocked =>
      'Notifications are off in your device or browser settings. Turn them on there to get updates.';

  @override
  String get privacy => 'Privacy policy';

  @override
  String get privacyIntro =>
      'This explains what the Al-Hatap Center app keeps about you, why, and how to delete it.';

  @override
  String get privacyDataTitle => 'What we keep';

  @override
  String get privacyData =>
      'Your name, phone number and picture if you add one, your cars and their photos, your bookings and orders, the work done on your cars, your visits, loyalty, coupons and reminders, which friend invited you, your likes and comments, and your reviews, which the centre reads. Your password is stored encrypted and nobody at the centre can read it.';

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
      'Supabase stores the data and Cloudflare serves our website; when you sign in, Cloudflare may check that you are not a robot. If you turn notifications on, OneSignal and the services of Google, Apple and the browser receive their text and an identifier of your device. Opening the map requests its pictures from a map provider. If you open WhatsApp, its own policy applies.';

  @override
  String get privacyDeleteTitle => 'Deleting your account';

  @override
  String get privacyDelete =>
      'Open My account, then Profile, then Delete account, in the app or on the website. We delete your name, phone, addresses, pictures, comments, likes and plate numbers at once. Amounts and dates remain without any link to you, because the centre\'s accounts depend on them.';

  @override
  String get privacyContactTitle => 'Questions about your data';

  @override
  String get privacyContact => 'Contact the centre on WhatsApp or visit it.';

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

  @override
  String get linkVisits => 'Link earlier visits';

  @override
  String get oilTitle => 'Next oil change';

  @override
  String get oilOther => 'Another car';

  @override
  String get oilOff => 'Reminder is off';

  @override
  String get oilRemind => 'Remind me in time';

  @override
  String get oilRemindHelp =>
      'A notification 7 days before, 1 day before and on the day.';

  @override
  String get oilEdit => 'Change date';

  @override
  String get oilDate => 'Next change';

  @override
  String get includes => 'What is included';

  @override
  String get chooseServiceFirst => 'Choose at least one service.';

  @override
  String get chooseVehicleFirst => 'Add your car to continue.';

  @override
  String get chooseTimeFirst => 'Choose a time.';

  @override
  String get tabAll => 'All';

  @override
  String get tabActive => 'In progress';

  @override
  String get tabDone => 'Completed';

  @override
  String get nothingInTab => 'Nothing here right now.';

  @override
  String get bookAgain => 'Book again';

  @override
  String get rateBooking => 'How was our service?';

  @override
  String get rateOrder => 'How was your order?';

  @override
  String get rateMessage =>
      'Your opinion reaches the centre and helps us improve.';

  @override
  String get rateComment => 'Tell us more (optional)';

  @override
  String get rateSend => 'Send review';

  @override
  String get rateThanks => 'Thank you. The centre has your review.';

  @override
  String get yourReview => 'Your review';

  @override
  String get rateNow => 'Rate now';

  @override
  String get coupon => 'Discount code';

  @override
  String get couponApply => 'Apply';

  @override
  String get couponRemove => 'Remove code';

  @override
  String get favorites => 'Favorites';

  @override
  String get favoriteAdd => 'Like';

  @override
  String get favoriteRemove => 'Unlike';

  @override
  String get favoritesEmptyTitle => 'No saved products';

  @override
  String get favoritesEmptyMessage =>
      'Products you like are kept here. We tell you when they are back or cost less.';

  @override
  String get historyDocument => 'Service record';

  @override
  String get historyShare => 'Save or share PDF';

  @override
  String get historyOpen => 'View and download record';

  @override
  String get historyTotal => 'Total paid';

  @override
  String get plate => 'Plate';

  @override
  String get pushFailed =>
      'Notifications outside the app could not start on this device. Everything still shows on this page. Reopen the app, and tell the centre if it goes on.';

  @override
  String get pushUnsupported =>
      'This browser has no support for notifications. Install the app on your phone or open it in Chrome.';

  @override
  String get ourServices => 'Our services';

  @override
  String oilDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String oilDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
    );
    return '$_temp0';
  }

  @override
  String oilDueOn(String date) {
    return 'Next change: $date';
  }

  @override
  String oilLast(String date) {
    return 'Last change: $date';
  }

  @override
  String endsInDays(String days, String hours) {
    return 'Ends in ${days}d ${hours}h';
  }

  @override
  String endsInHours(String hours, String minutes) {
    return 'Ends in ${hours}h ${minutes}m';
  }

  @override
  String moreItems(String count) {
    return '+$count more';
  }

  @override
  String stars(String count) {
    return '$count out of 5';
  }

  @override
  String historyMade(String date) {
    return 'Made on $date';
  }

  @override
  String get back => 'Back';

  @override
  String get searchAll => 'Search services and products';

  @override
  String get searchNothing => 'Nothing matches this search.';

  @override
  String get products => 'Products';

  @override
  String get nextVisit => 'Your next visit';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String inDays(int count) {
    return 'In $count days';
  }

  @override
  String inHours(String hours, String minutes) {
    return 'In $hours h $minutes min';
  }

  @override
  String inMinutes(String minutes) {
    return 'In $minutes min';
  }

  @override
  String get nowDue => 'It is time';

  @override
  String get directions => 'Directions';

  @override
  String get changeTime => 'Change the time';

  @override
  String get timeChanged =>
      'Your time has changed. We will tell you once it is confirmed.';

  @override
  String currentTime(String time) {
    return 'Now: $time';
  }

  @override
  String get quickBooking => 'Quick booking';

  @override
  String get nearestTimes => 'Nearest times';

  @override
  String get otherTime => 'Another time';

  @override
  String get addService => 'Add another service';

  @override
  String get noNearest => 'No times soon. Choose another day.';

  @override
  String get extraTitle => 'Suggested extra work';

  @override
  String get extraMessage => 'We do it only if you agree.';

  @override
  String get extraAccept => 'Agree';

  @override
  String get extraDecline => 'No, thanks';

  @override
  String get extraWaiting => 'An extra is waiting for your answer';

  @override
  String extraStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'waiting': 'Waiting for you',
      'accepted': 'You agreed',
      'declined': 'You declined',
      'withdrawn': 'Withdrawn',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String likes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count likes',
      one: '1 like',
    );
    return '$_temp0';
  }

  @override
  String get comments => 'Comments';

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: '1 comment',
    );
    return '$_temp0';
  }

  @override
  String get commentsClosed => 'Comments are closed.';

  @override
  String get commentsEmpty => 'Be the first to comment.';

  @override
  String get commentWrite => 'Write a comment';

  @override
  String get commentSignIn => 'Sign in to comment';

  @override
  String get commentSend => 'Send';

  @override
  String get reply => 'Reply';

  @override
  String replyTo(String name) {
    return 'Reply to $name';
  }

  @override
  String get commentDelete => 'Delete the comment';

  @override
  String get commentDeleteMessage => 'Its replies go with it.';

  @override
  String get centreBadge => 'The centre';

  @override
  String get someone => 'A customer';

  @override
  String get avatarChoose => 'Choose a picture';

  @override
  String get avatarRemove => 'Remove the picture';

  @override
  String get about => 'About us';

  @override
  String get aboutDefault =>
      'Al-Hatap Auto Service Center: oil changes, maintenance, tires and accessories in one place.';

  @override
  String get workingHours => 'Opening hours';

  @override
  String get closed => 'Closed';

  @override
  String version(String number) {
    return 'Version $number';
  }

  @override
  String photoCredits(String names) {
    return 'Photos: $names (CC BY 2.0, edited)';
  }

  @override
  String level(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'silver': 'Silver',
      'gold': 'Gold',
      'diamond': 'Diamond',
      'other': 'New',
    });
    return '$_temp0';
  }

  @override
  String get levelTitle => 'Your level';

  @override
  String visitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visits',
      one: '1 visit',
    );
    return '$_temp0';
  }

  @override
  String levelNext(int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more visits to $level',
      one: '1 more visit to $level',
    );
    return '$_temp0';
  }

  @override
  String get myCoupons => 'My coupons';

  @override
  String couponUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get couponUse => 'Enter it when you check out in the store.';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'The code is copied.';

  @override
  String get friendTitle => 'Invite a friend';

  @override
  String friendMessage(String amount) {
    return 'After your friend\'s first service, you both get a coupon worth $amount.';
  }

  @override
  String get friendShare => 'Share the invitation';

  @override
  String friendText(String amount, String link) {
    return 'Join Al-Hatap Center with this link and get a coupon worth $amount after your first service: $link';
  }

  @override
  String get friendCode => 'Friend\'s code (optional)';

  @override
  String get invitedTitle => 'Your account is ready';

  @override
  String invitedMessage(String name) {
    return 'Hello $name. Choose a password to open your account and find your cars and services in it.';
  }

  @override
  String get invitedSignIn =>
      'This number has an account. Enter its password to bring your cars and services into it.';

  @override
  String get invitedOpen => 'Open my account';

  @override
  String get invitedInvalid =>
      'This invitation has expired or was already used. Sign in if you opened your account, or ask the centre for a new link.';

  @override
  String fitsYourCar(String car) {
    return 'Fits your $car';
  }

  @override
  String get fitsBadge => 'Fits your car';

  @override
  String get allProducts => 'All products';

  @override
  String get privacyPublicTitle => 'What everyone sees';

  @override
  String get privacyPublic =>
      'A comment you write is shown to everyone with your name and picture. You can delete it at any time. Likes are only counted, without your name.';

  @override
  String get book => 'Book';

  @override
  String get chooseService => 'Choose your service';

  @override
  String get levelHere => 'You are here';

  @override
  String get levelReached => 'Reached';

  @override
  String get sounds => 'Sounds';

  @override
  String get soundsHint =>
      'When a booking or an order is sent, on likes, and as the loyalty gauge moves up';

  @override
  String get couponCheckTotal =>
      'Coupon applied. Check the total, then send the order.';

  @override
  String get carHello => 'Welcome';

  @override
  String get carNoneTitle => 'Add your car';

  @override
  String get carNoneMessage => 'See what fits it and when its oil is due';

  @override
  String get carAddMine => 'Add my car';

  @override
  String get carAddOther => 'Add another car';

  @override
  String get carAddPhoto => 'Add a photo';

  @override
  String get carSwitch => 'Switch';

  @override
  String get carPlateCountry => 'IRAQ';

  @override
  String get carLastVisit => 'Last visit';

  @override
  String get carNoVisit => 'No visit yet';

  @override
  String get carNextOil => 'Next oil change';

  @override
  String get carNoOil => 'After the first change';

  @override
  String get carHistory => 'History';

  @override
  String carServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count services',
      one: '1 service',
      zero: 'Nothing yet',
    );
    return '$_temp0';
  }

  @override
  String get carFits => 'Right for your car';

  @override
  String get carOilSoon => 'Due soon';

  @override
  String get carOilLate => 'Overdue';

  @override
  String carMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'My cars: $count',
      one: 'My car',
    );
    return '$_temp0';
  }

  @override
  String get carBookThis => 'Book for this car';

  @override
  String get carNoPhoto => 'No photo yet';
}
