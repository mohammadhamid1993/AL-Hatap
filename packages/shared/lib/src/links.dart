/// The customers' site, for links people send each other.
const customerSite = 'https://al-hatap-customer.pages.dev';

/// Where someone the centre registered chooses a password.
String invitationLink(String code) =>
    Uri.parse('$customerSite/account/invite/${Uri.encodeComponent(code)}')
        .toString();

/// Where a friend signs up, with the inviter's [code] filled in.
String friendLink(String code) =>
    Uri.parse('$customerSite/account/sign-up')
        .replace(queryParameters: {'friend': code})
        .toString();
