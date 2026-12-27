// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Digital Family Clan';

  @override
  String get welcome => 'Welcome to Digital Family Clan';

  @override
  String get language => 'Language';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
      zero: 'No members yet',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Preserving roots – Connecting generations';

  @override
  String get splashLoading => 'Preparing your family space…';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Continue';

  @override
  String get start => 'Get started';

  @override
  String get back => 'Back';

  @override
  String get onboardingTitle1 => 'Every family\nhas its roots';

  @override
  String get onboardingBody1 =>
      'Digitize your family tree and keep your ancestors’ stories intact for generations to come.';

  @override
  String get onboardingTitle2 => 'Bring your\nrelatives together';

  @override
  String get onboardingBody2 =>
      'Explore members, look up how to address each other and stay close across every branch.';

  @override
  String get onboardingTitle3 => 'Keep memories\nfor the future';

  @override
  String get onboardingBody3 =>
      'Store precious photos, get lunar-calendar memorial reminders and pass on family stories.';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signInSubtitle => 'Sign in to manage and connect your family tree';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get signIn => 'Sign in';

  @override
  String get orSignInWith => 'Or sign in with';

  @override
  String get noAccount => 'No account yet?';

  @override
  String get signUp => 'Sign up';

  @override
  String get signUpTitle => 'Begin the journey back to your roots';

  @override
  String get signUpSubtitle =>
      'Create an account to join or start a family tree';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Dương Minh An';

  @override
  String get passwordHint => 'At least 8 characters';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get agreePrefix => 'I agree to the ';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get agreeAnd => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get agreeSuffix => ' of Digital Family Clan.';

  @override
  String get createAccount => 'Create account';

  @override
  String get orSignUpWith => 'Or sign up with';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get recoverTitle => 'Reset your password';

  @override
  String get recoverSubtitle =>
      'Enter your registered email. We will send a reset link so you can get back to your family tree.';

  @override
  String get accountEmail => 'Account email';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetSentTitle => 'Reset link sent';

  @override
  String resetSentBody(String email) {
    return 'Please check $email (including Spam) within 15 minutes.';
  }

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get errorRequired => 'This field is required';

  @override
  String get errorEmail => 'Enter a valid email';

  @override
  String get errorPasswordLength => 'Use at least 8 characters';

  @override
  String get errorPasswordMismatch => 'Passwords do not match';

  @override
  String get errorTerms => 'Accept the terms to continue';

  @override
  String get errorYear => 'Enter a valid year';

  @override
  String get comingSoon => 'This feature is coming soon.';

  @override
  String get ok => 'OK';

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get yourClans => 'Your families';

  @override
  String joinedClans(int count) {
    return 'Joined ($count)';
  }

  @override
  String clanStats(int members, int generations) {
    return '$members members · $generations generations';
  }

  @override
  String get roleAdmin => 'Administrator';

  @override
  String get roleMember => 'Member';

  @override
  String get clanActive => 'In use';

  @override
  String get clanSwitch => 'Switch';

  @override
  String get noClanTitle => 'You have not joined a family yet';

  @override
  String get noClanBody =>
      'Start a new family tree or enter an invite code to connect with your family.';

  @override
  String get createNewClan => 'Create a new family';

  @override
  String get joinClan => 'Join a family';

  @override
  String get createClanTitle => 'Create a family';

  @override
  String get crestTitle => 'Crest or profile photo';

  @override
  String get crestHint => 'JPG or PNG · Up to 5MB';

  @override
  String get uploadPhoto => 'Upload';

  @override
  String get clanName => 'Family name *';

  @override
  String get clanNameHint => 'E.g. Dương Tộc';

  @override
  String get clanSurname => 'Surname *';

  @override
  String get clanSurnameHint => 'E.g. Dương';

  @override
  String get clanYear => 'Year founded';

  @override
  String get optional => 'Optional';

  @override
  String get hometown => 'Hometown *';

  @override
  String get hometownHint => 'E.g. Tiền Giang, Vietnam';

  @override
  String get rootPerson => 'Root of the family tree';

  @override
  String get rootPersonHint => 'E.g. Dương Văn Minh';

  @override
  String get clanAbout => 'About the family';

  @override
  String get clanAboutHint => 'A few words about its origins and traditions';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyRequest => 'Allow join requests';

  @override
  String get privacyRequestBody =>
      'People with an invite code or link can ask to join, pending your approval.';

  @override
  String get privacyPrivate => 'Fully private';

  @override
  String get privacyPrivateBody =>
      'Only people invited directly by an administrator can join.';

  @override
  String get adminHint =>
      'Once created, your account becomes the Administrator of this family.';

  @override
  String get createClan => 'Create family';

  @override
  String get joinClanTitle => 'Find your family';

  @override
  String get inviteCode => 'Family invite code';

  @override
  String get findClan => 'Find family';

  @override
  String get scanQr => 'Scan QR';

  @override
  String get openLink => 'Open link';

  @override
  String get clanNotFound => 'No family found with this code';

  @override
  String get searchResult => 'Search result';

  @override
  String hometownValue(String place) {
    return 'Hometown: $place';
  }

  @override
  String get messageToAdmin => 'Message to the administrator';

  @override
  String get messageToAdminHint =>
      'I am Dương Minh An, grandson of Dương Quốc Hùng (Branch 1).';

  @override
  String get sendJoinRequest => 'Send join request';

  @override
  String get requestPending => 'Request pending approval';

  @override
  String requestPendingBody(String clan) {
    return 'The administrator of $clan has received your request and will reply soon.';
  }

  @override
  String get tabHome => 'Home';

  @override
  String get tabTree => 'Tree';

  @override
  String get tabCalendar => 'Calendar';

  @override
  String get tabHeirlooms => 'Heirlooms';

  @override
  String get tabProfile => 'Profile';

  @override
  String get cancel => 'Cancel';

  @override
  String get choose => 'Choose';

  @override
  String get close => 'Close';

  @override
  String get edit => 'Edit';

  @override
  String get share => 'Share';

  @override
  String get more => 'More options';

  @override
  String get search => 'Search';

  @override
  String get download => 'Download';

  @override
  String get all => 'All';

  @override
  String get notifications => 'Notifications';

  @override
  String get traditionalTree => 'TRADITIONAL FAMILY TREE';

  @override
  String get statGenerations => 'Generations';

  @override
  String get statBranches => 'Branches';

  @override
  String get nextAnniversary => 'Next memorial day';

  @override
  String get viewCalendar => 'View calendar';

  @override
  String get quickAccess => 'Quick access';

  @override
  String get shortcutTree => 'Family tree';

  @override
  String get shortcutKinship => 'Kinship lookup';

  @override
  String get shortcutHistory => 'Clan history';

  @override
  String get shortcutTemple => 'Ancestral house';

  @override
  String get shortcutGraves => 'Graves';

  @override
  String get shortcutMemorial => 'Memorial';

  @override
  String get exportTree => 'Export tree';

  @override
  String get upcomingEvents => 'Upcoming events';

  @override
  String get recentHeirlooms => 'Recent heirlooms';

  @override
  String get heirloomStore => 'Heirlooms';

  @override
  String monthShort(int month) {
    return 'M$month';
  }

  @override
  String lunarDate(String date) {
    return '$date lunar';
  }

  @override
  String lunarShort(String date) {
    return '$date lunar';
  }

  @override
  String lunarMonth(int month) {
    return 'Lunar month $month';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String get eventPast => 'Past';

  @override
  String get allDay => 'All day';

  @override
  String get eventAnniversary => 'Memorial';

  @override
  String get eventBirthday => 'Birthday';

  @override
  String get eventGathering => 'Gathering';

  @override
  String get eventHoliday => 'Holiday';

  @override
  String get eventOther => 'Other';

  @override
  String get clanCalendar => 'Clan calendar';

  @override
  String get clanCalendarSubtitle => 'Solar and lunar dates side by side';

  @override
  String monthYear(int month, String year) {
    return '$month/$year';
  }

  @override
  String monthYearShort(int month, String year) {
    return '$month/$year';
  }

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get today => 'Today';

  @override
  String get viewByMonth => 'By month';

  @override
  String get viewAsList => 'List';

  @override
  String get weekdaysShort => 'Mon,Tue,Wed,Thu,Fri,Sat,Sun';

  @override
  String selectedDay(String date) {
    return 'Selected day: $date';
  }

  @override
  String get noEvents => 'No clan events.';

  @override
  String get eventDetail => 'Event details';

  @override
  String get place => 'Place';

  @override
  String get placeHint => 'E.g. Dương ancestral house';

  @override
  String get map => 'Map';

  @override
  String get eventHonoree => 'In memory of';

  @override
  String get eventOrganizer => 'Organizer';

  @override
  String get eventNotes => 'Notes & how to attend';

  @override
  String get attendanceTitle => 'Will you attend?';

  @override
  String get attendGoing => 'Going';

  @override
  String get attendMaybe => 'Maybe';

  @override
  String get attendDeclined => 'Can\'t go';

  @override
  String remindBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Remind $days days before',
      one: 'Remind 1 day before',
    );
    return '$_temp0';
  }

  @override
  String get addToDeviceCalendar => 'Add to device calendar';

  @override
  String get createEvent => 'Create event';

  @override
  String get editEvent => 'Edit event';

  @override
  String get eventName => 'Event name *';

  @override
  String get eventNameHint => 'E.g. Memorial of Dương Văn Minh';

  @override
  String get eventType => 'Event type';

  @override
  String get relatedMember => 'Related member';

  @override
  String get relatedMemberHint => 'E.g. Dương Văn Minh (Gen. 4)';

  @override
  String get timeAndLunar => 'Time & lunar date';

  @override
  String get lunarCalendar => 'Lunar';

  @override
  String get solarCalendar => 'Solar';

  @override
  String get date => 'Date';

  @override
  String get startTime => 'Start time';

  @override
  String get allDayEvent => 'All-day event';

  @override
  String get repeatYearly => 'Repeat yearly';

  @override
  String get repeatLunar => 'Yearly by lunar date';

  @override
  String get repeatSolar => 'Yearly by solar date';

  @override
  String get repeatNone => 'Does not repeat';

  @override
  String get shortMonth => 'If a year lacks this lunar day (e.g. the 30th)';

  @override
  String get shortMonthMove => 'Move to the last lunar day (29th)';

  @override
  String get shortMonthSkip => 'Skip that year';

  @override
  String get remindLabel => 'Remind before';

  @override
  String days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get custom => 'Custom';

  @override
  String get note => 'Note';

  @override
  String get eventNoteHint =>
      'How to attend, offerings or notes for the family…';

  @override
  String get audience => 'Who gets notified';

  @override
  String audienceClan(int count) {
    return 'Whole clan ($count members)';
  }

  @override
  String get audienceBranch => 'Branch 1 only';

  @override
  String get audienceAdmins => 'Administrators only';

  @override
  String get saveEvent => 'Save event';

  @override
  String get heirlooms => 'Heirlooms';

  @override
  String get heirloomStoreSubtitle => 'Memories & documents of the clan';

  @override
  String heirloomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heirlooms',
      one: '1 heirloom',
    );
    return '$_temp0';
  }

  @override
  String get featuredAlbum => 'Featured album';

  @override
  String get familyCollections => 'Family collections';

  @override
  String get createAlbum => 'Create album';

  @override
  String get newAlbum => 'New album';

  @override
  String get albumName => 'Album name';

  @override
  String get newAlbumHint => 'E.g. Vu Lan 2026';

  @override
  String get typePhoto => 'Photo';

  @override
  String get typeVideo => 'Video';

  @override
  String get typeDocument => 'Document';

  @override
  String get typeStory => 'Story';

  @override
  String get generation => 'Generation';

  @override
  String generationValue(int number) {
    return 'Gen. $number';
  }

  @override
  String get time => 'Time';

  @override
  String get noHeirlooms => 'No heirlooms yet.';

  @override
  String get albumDetail => 'Album details';

  @override
  String createdOn(String date) {
    return 'Created $date';
  }

  @override
  String createdBy(String name) {
    return 'Created by $name';
  }

  @override
  String get photosAndVideos => 'Photos & videos';

  @override
  String get attachments => 'Attachments';

  @override
  String photoIndex(int index, int total) {
    return 'Photo $index / $total';
  }

  @override
  String get addHeirloom => 'Add heirloom';

  @override
  String get heirloomType => 'Heirloom type';

  @override
  String get uploading => 'Uploading photo…';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get photoLibrary => 'Library';

  @override
  String get heirloomTitle => 'Heirloom title *';

  @override
  String get heirloomTitleHint => 'Making bánh tét on Tết eve';

  @override
  String get heirloomStory => 'Description / story behind it';

  @override
  String get heirloomStoryHint =>
      'The whole family making bánh tét by the wood fire.';

  @override
  String get dateOrPeriod => 'Date / period';

  @override
  String get chooseAlbum => 'Album';

  @override
  String get tagMembers => 'Tag members & generations';

  @override
  String get tagMembersHint => 'E.g. Dương Thị Lan, Gen. 6';

  @override
  String get visibility => 'Visible to';

  @override
  String get visibilityTagged => 'Tagged members only';

  @override
  String get saveHeirloom => 'Save heirloom';

  @override
  String get settings => 'Settings';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get saveProfile => 'Save profile';

  @override
  String get linkedMember => 'Linked family tree profile';

  @override
  String get myClan => 'My clan';

  @override
  String get clanInUse => 'Clan in use';

  @override
  String get switchClan => 'Switch clan';

  @override
  String get management => 'Management';

  @override
  String get manageClan => 'Manage clan';

  @override
  String get application => 'App';

  @override
  String get securityAndPrivacy => 'Security and privacy';

  @override
  String get helpSupport => 'Help and support';

  @override
  String get aboutApp => 'About the app';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String signOutBody(String clan) {
    return 'You will need to sign in again to access the family tree and heirlooms of $clan.';
  }

  @override
  String get appearance => 'Appearance';

  @override
  String get displayMode => 'Display mode';

  @override
  String get followSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get textSize => 'Text size';

  @override
  String get textSizeNormal => 'Default';

  @override
  String get textSizeLarge => 'Large';

  @override
  String get textSizeExtraLarge => 'Extra large';

  @override
  String get calendarAndNotices => 'Calendar and notifications';

  @override
  String get showLunar => 'Show lunar dates';

  @override
  String get remindAnniversary => 'Memorial reminders';

  @override
  String get remindBirthday => 'Birthday reminders';

  @override
  String get remindEvent => 'Clan event reminders';

  @override
  String get activityNotice => 'Activity notifications';

  @override
  String get data => 'Data';

  @override
  String get syncData => 'Sync data';

  @override
  String get syncNow => 'Sync now';

  @override
  String get lastSync => 'Last sync';

  @override
  String get neverSynced => 'Never';

  @override
  String get manageCache => 'Manage cache';

  @override
  String get information => 'Information';

  @override
  String get appVersion => 'App version';

  @override
  String get sendFeedback => 'Send feedback';

  @override
  String get feedbackLabel => 'Your feedback';

  @override
  String get feedbackHint => 'What you like or would improve';

  @override
  String get feedbackSubmit => 'Submit';

  @override
  String get accountSecurity => 'Account security';

  @override
  String get changePassword => 'Change password';

  @override
  String get changePasswordBody =>
      'Update it regularly to protect your account';

  @override
  String get twoStep => 'Two-step verification';

  @override
  String get twoStepBody => 'Ask for a code when signing in on a new device';

  @override
  String get biometric => 'Biometric lock';

  @override
  String get biometricBody => 'Use Face ID or fingerprint to open the app';

  @override
  String get signedInDevices => 'Signed-in devices';

  @override
  String signedInDevicesBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active devices',
      one: '1 active device',
    );
    return '$_temp0';
  }

  @override
  String get showBirthday => 'Show birthday';

  @override
  String get showBirthdayBody => 'Let clan members see your birthday';

  @override
  String get showContact => 'Show contact details';

  @override
  String get showContactBody => 'Show phone number and email on your profile';

  @override
  String get showAddress => 'Show address';

  @override
  String get showAddressBody => 'Show where you live to your branch';

  @override
  String get profileVisibility => 'Profile visibility';

  @override
  String get profileVisibilityBody => 'Control who can see your profile';

  @override
  String get withinClan => 'Within the clan';

  @override
  String get personalData => 'Personal data';

  @override
  String get downloadMyData => 'Download my data';

  @override
  String get manageDataAccess => 'Manage data access';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody =>
      'Deleting your account removes your sign-in details and personal access. Historical records kept by the clan stay in the family tree.';

  @override
  String get requestDeleteAccount => 'Request account deletion';

  @override
  String get securityChangeTitle => 'Confirm security change';

  @override
  String get securityChangeBody =>
      'This changes how you sign in and open the app.';

  @override
  String get pickSolarDate => 'Pick a solar date';
}
