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

  @override
  String treeTitle(String clan) {
    return '$clan family tree';
  }

  @override
  String get searchMembers => 'Search members';

  @override
  String generationRange(int first, int last) {
    return 'Generations $first – $last';
  }

  @override
  String get allGenerations => 'All generations';

  @override
  String get allBranches => 'All branches';

  @override
  String branchValue(int number) {
    return 'Branch $number';
  }

  @override
  String treeRoot(String name) {
    return 'Root: $name';
  }

  @override
  String get chooseTreeRoot => 'Choose the tree root';

  @override
  String generationOrdinal(int number) {
    return 'Generation $number';
  }

  @override
  String generationBranch(int generation, int branch) {
    return 'Generation $generation · Branch $branch';
  }

  @override
  String wifeLabel(int number) {
    return 'Wife · Generation $number';
  }

  @override
  String husbandLabel(int number) {
    return 'Husband · Generation $number';
  }

  @override
  String youLabel(int number) {
    return 'Generation $number · You';
  }

  @override
  String get you => 'You';

  @override
  String get untilNow => 'present';

  @override
  String expandBranch(int count) {
    return 'Expand branch ($count)';
  }

  @override
  String get collapseBranch => 'Collapse branch';

  @override
  String get treeGestureHint => 'Pinch to zoom · Drag to move';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get centerTree => 'Center the tree';

  @override
  String get fullScreen => 'Full screen';

  @override
  String get emptyTreeTitle => 'The family tree is empty';

  @override
  String get emptyTreeBody =>
      'Add the first person to start building the tree.';

  @override
  String get clanMembers => 'Clan members';

  @override
  String get memberSearchHint => 'Search by name…';

  @override
  String get memberNotFound => 'No matching members.';

  @override
  String get memberStatus => 'Status';

  @override
  String get living => 'Living';

  @override
  String get deceased => 'Deceased';

  @override
  String get groupBy => 'Group by';

  @override
  String get byGeneration => 'By generation';

  @override
  String get byBranch => 'By branch';

  @override
  String bornIn(String year) {
    return 'Born $year';
  }

  @override
  String get memberProfile => 'Member profile';

  @override
  String knownAs(String name) {
    return 'Known as: $name';
  }

  @override
  String get viewOnTree => 'View on tree';

  @override
  String get personalInfo => 'Personal information';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get birthYear => 'Year of birth';

  @override
  String get deathYear => 'Year of death';

  @override
  String get homePlace => 'Hometown';

  @override
  String get residence => 'Current residence';

  @override
  String get occupation => 'Occupation';

  @override
  String get contactPrivate =>
      'Private contact details are protected by the privacy settings.';

  @override
  String get biography => 'Biography';

  @override
  String get familyRelations => 'Family relations';

  @override
  String get noRelations => 'Not linked to anyone in the tree yet.';

  @override
  String get father => 'Father';

  @override
  String get mother => 'Mother';

  @override
  String get husband => 'Husband';

  @override
  String get wife => 'Wife';

  @override
  String get spouse => 'Spouse';

  @override
  String get siblings => 'Siblings';

  @override
  String get children => 'Children';

  @override
  String get relatedPhotos => 'Related photos & heirlooms';

  @override
  String get addMember => 'Add member';

  @override
  String get editMember => 'Edit member';

  @override
  String lastUpdated(String name, String date) {
    return 'Last updated: $name · $date';
  }

  @override
  String get portrait => 'Portrait';

  @override
  String get portraitHint =>
      'Pick a clear portrait to show on the family tree.';

  @override
  String get uploadFromDevice => 'Upload from device';

  @override
  String get changePortrait => 'Change portrait';

  @override
  String get basicInfo => 'Basic information';

  @override
  String get memberName => 'Full name *';

  @override
  String get memberNameHint => 'E.g. Dương Hoàng Nam';

  @override
  String get nickname => 'Nickname';

  @override
  String get nicknameHint => 'E.g. Bé Bo';

  @override
  String get gender => 'Gender';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get birthDateHint => 'DD/MM/YYYY or just the year (e.g. 1995)';

  @override
  String get birthYearHint => 'E.g. 1995';

  @override
  String get birthYearOnly => 'Exact day/month unknown (year only)';

  @override
  String sameSolarDate(String date) {
    return 'Solar date: $date';
  }

  @override
  String sameLunarDate(String date) {
    return 'Lunar date: $date';
  }

  @override
  String get errorDate => 'Invalid date';

  @override
  String get errorDeathYear => 'Must be after the year of birth';

  @override
  String get branchAndRelations => 'Branch & relations';

  @override
  String get branch => 'Branch';

  @override
  String get generationSuggested => 'Generation (suggested)';

  @override
  String get chooseMember => 'Choose or find a member…';

  @override
  String get clearChoice => 'Clear selection';

  @override
  String get addOtherRelation => 'Add adoptive parents or another marriage';

  @override
  String get moreInfoAndPrivacy => 'More details & visibility';

  @override
  String get biographyHint =>
      'A short note on life, education or contributions…';

  @override
  String get infoVisibility => 'Who can see this information';

  @override
  String get visibilityClan => 'All clan members';

  @override
  String get visibilityRelatives => 'Admins and close relatives only';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deleteMemberBody =>
      'Deleting this member breaks the links between generations in the tree. Please think carefully.';

  @override
  String get deleteMember => 'Delete member';

  @override
  String deleteMemberTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteMemberWarning => 'This cannot be undone.';

  @override
  String get memberA => 'Member A';

  @override
  String get memberAYou => 'Member A (you by default)';

  @override
  String get memberB => 'Member B';

  @override
  String get swapMembers => 'Swap the two members';

  @override
  String get findKinship => 'Find relationship';

  @override
  String get chooseTwoMembers => 'Please choose both members';

  @override
  String youCall(String name) {
    return 'You call $name';
  }

  @override
  String memberCalls(String a, String b) {
    return '$a calls $b';
  }

  @override
  String kinshipOwn(String a, String b, String term) {
    return '$b is $term of $a.';
  }

  @override
  String kinshipViaFather(
    String a,
    String b,
    String term,
    String parent,
    int generation,
    int branch,
  ) {
    return '$b is $term of $a’s father ($parent), Generation $generation · Branch $branch.';
  }

  @override
  String kinshipViaMother(
    String a,
    String b,
    String term,
    String parent,
    int generation,
    int branch,
  ) {
    return '$b is $term of $a’s mother ($parent), Generation $generation · Branch $branch.';
  }

  @override
  String get youInSentence => 'you';

  @override
  String get reverseWay => 'The other way round';

  @override
  String callsYou(String term) {
    return 'Calls you $term';
  }

  @override
  String callsOther(String name, String term) {
    return 'Calls $name $term';
  }

  @override
  String get relationPath => 'Relationship path';

  @override
  String get viewOnFamilyTree => 'View on the family tree';

  @override
  String get kinshipUnknown => 'Not enough data to tell the relationship';

  @override
  String get kinshipUnknownBody =>
      'These two members are not linked through parents to a shared ancestor in the tree. In-law relationships are not supported yet.';

  @override
  String get clanChronicle => 'Clan chronicle';

  @override
  String get clanOrigins => 'Clan origins';

  @override
  String get founder => 'Founding ancestor';

  @override
  String get foundedIn => 'Founded';

  @override
  String foundedValue(String year, int generations) {
    return '$year ($generations generations)';
  }

  @override
  String get historicMilestones => 'Historic milestones';

  @override
  String get noMilestones => 'No milestones yet.';

  @override
  String get familyPrecepts => 'Traditions & family precepts';

  @override
  String get historicDocuments => 'Related historical documents';

  @override
  String get addMilestone => 'Add a milestone';

  @override
  String get milestoneYear => 'Year *';

  @override
  String get milestoneYearHint => 'E.g. 1975';

  @override
  String get milestoneTitle => 'Title *';

  @override
  String get milestoneTitleHint => 'E.g. Ancestral hall restored';

  @override
  String get milestoneBody => 'Description';

  @override
  String get saveMilestone => 'Save milestone';

  @override
  String get editHall => 'Edit ancestral hall';

  @override
  String clanHall(String clan) {
    return 'ANCESTRAL HALL OF $clan';
  }

  @override
  String get hallDirections => 'Directions to the hall';

  @override
  String get hallHistory => 'History & caretaker';

  @override
  String get caretaker => 'Caretaker';

  @override
  String get ritualSchedule => 'Ceremony schedule';

  @override
  String get visitorRules => 'Visitor guidelines';

  @override
  String get hallPhotos => 'Photos of the hall';

  @override
  String get noHallTitle => 'No ancestral hall yet';

  @override
  String get noHallBody =>
      'Admins can add the address, ceremony schedule and caretaker.';

  @override
  String get ancestralGraves => 'Ancestral graves';

  @override
  String get addGrave => 'Add a grave';

  @override
  String get graveSearchHint => 'Search by name…';

  @override
  String get allPlaces => 'All places';

  @override
  String get noGraveFound => 'No matching graves.';

  @override
  String get noGravesTitle => 'No graves yet';

  @override
  String get noGravesBody =>
      'Admins can add burial places and directions so relatives can visit easily.';

  @override
  String get graveMapTitle => 'Map of graves';

  @override
  String graveMapBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count graves marked',
      one: '1 grave marked',
    );
    return '$_temp0. A detailed map is coming later.';
  }

  @override
  String elder(String name) {
    return '$name';
  }

  @override
  String get viewDetail => 'View details';

  @override
  String get graveDetail => 'Grave details';

  @override
  String get editGrave => 'Edit grave';

  @override
  String get locationAndDirections => 'Location & directions';

  @override
  String get coordinates => 'Coordinates';

  @override
  String get directions => 'Directions';

  @override
  String get epitaphAndCare => 'Epitaph & care';

  @override
  String get buriedOn => 'Buried on';

  @override
  String get yearlyAnniversary => 'Yearly anniversary';

  @override
  String get lastRepair => 'Last restored';

  @override
  String careNote(String note) {
    return 'Care notes: $note';
  }

  @override
  String get treeProfile => 'Family profile';

  @override
  String get memorialSpace => 'Memorial space';

  @override
  String get chooseMemorialPerson => 'Choose a person';

  @override
  String get noMemorialTitle => 'No one to remember yet';

  @override
  String get noMemorialBody => 'Members marked as deceased will appear here.';

  @override
  String get foreverInMemory => 'Forever in our family’s memory';

  @override
  String nextAnniversaryNote(String date, String left) {
    return 'Next anniversary: $date · $left';
  }

  @override
  String get bioAndContributions => 'Life & contributions';

  @override
  String get memoryPhotos => 'Photos to remember';

  @override
  String get familyTributes => 'Tributes from the family';

  @override
  String get writeTribute => 'Write a tribute';

  @override
  String get tributeLabel => 'Tribute';

  @override
  String tributeHint(String name) {
    return 'Write a few words to $name…';
  }

  @override
  String get send => 'Send';

  @override
  String get noTributes => 'No tributes yet.';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String unreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Unread ($count)',
      zero: 'Unread',
    );
    return '$_temp0';
  }

  @override
  String get filterEvents => 'Events';

  @override
  String get filterClan => 'Clan';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get earlier => 'Earlier';

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      zero: 'Just now',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String get read => 'Read';

  @override
  String get joinRequest => 'Join request';

  @override
  String get approve => 'Approve';

  @override
  String get reject => 'Decline';

  @override
  String get noNotificationsTitle => 'No new notifications';

  @override
  String get noNotificationsBody =>
      'Reminders of anniversaries, birthdays and clan activity will appear here.';

  @override
  String get viewAllNotifications => 'View all notifications';

  @override
  String get confirm => 'Confirm';

  @override
  String clanCode(String code) {
    return 'Clan ID: $code';
  }

  @override
  String get editClanInfo => 'Edit clan information';

  @override
  String get accounts => 'Accounts';

  @override
  String get pendingApproval => 'Pending';

  @override
  String get adminFunctions => 'Administration';

  @override
  String get manageMembers => 'Manage family members';

  @override
  String get manageBranches => 'Manage branches';

  @override
  String branchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count branches',
      one: '1 branch',
    );
    return '$_temp0';
  }

  @override
  String branchLeader(String name) {
    return 'Head: $name';
  }

  @override
  String get manageAccounts => 'Accounts and permissions';

  @override
  String get joinRequests => 'Join requests';

  @override
  String pendingCount(int count) {
    return '$count pending';
  }

  @override
  String get inviteMembers => 'Invite members';

  @override
  String get editHistory => 'Edit history';

  @override
  String get noEdits => 'No edits yet.';

  @override
  String get exportData => 'Export family data';

  @override
  String get clanPrivacy => 'Clan privacy';

  @override
  String get requireApproval => 'Admins must approve new members';

  @override
  String get hidePhone => 'Hide phone numbers of living members';

  @override
  String get transferAdmin => 'Transfer administration';

  @override
  String get transferAdminBody =>
      'Hand administration over to another clan member.';

  @override
  String get chooseReceiver => 'Choose the new admin';

  @override
  String get noReceiver => 'No other accounts to transfer to';

  @override
  String get transferConfirmTitle => 'Transfer administration?';

  @override
  String transferConfirmBody(String name) {
    return 'After transferring to $name, you become a regular member and cannot undo this yourself.';
  }

  @override
  String get sensitiveArea => 'Sensitive actions';

  @override
  String get leaveClan => 'Leave clan';

  @override
  String leaveClanTitle(String name) {
    return 'Leave $name?';
  }

  @override
  String get leaveClanBody =>
      'You will lose access to this family tree until you are invited again.';

  @override
  String get deleteClan => 'Delete clan permanently';

  @override
  String deleteClanTitle(String name) {
    return 'Permanently delete $name?';
  }

  @override
  String get deleteClanBody =>
      'The whole tree, heirlooms and events will be deleted for every member. This cannot be undone.';

  @override
  String get accountsTitle => 'Members and permissions';

  @override
  String get accountSearchHint => 'Search accounts…';

  @override
  String activeAccounts(int count) {
    return 'Active ($count)';
  }

  @override
  String pendingAccounts(int count) {
    return 'Pending ($count)';
  }

  @override
  String get accountNotFound => 'No matching accounts.';

  @override
  String get noPendingAccounts => 'No pending requests.';

  @override
  String get roleLeader => 'Clan leader';

  @override
  String get roleLeaderBody =>
      'View, add, edit, delete, invite members and manage permissions';

  @override
  String get roleAdminBody => 'View, add, edit, delete and invite members';

  @override
  String get roleMemberBody => 'View the tree, heirlooms and events';

  @override
  String get accountActive => 'Active';

  @override
  String linkedTo(String name) {
    return 'Family profile: $name';
  }

  @override
  String get notLinked => 'Not linked to a family profile';

  @override
  String get link => 'Link';

  @override
  String get linkProfile => 'Link a family profile';

  @override
  String get changeRole => 'Change role';

  @override
  String get updateRole => 'Update role';

  @override
  String get changeRoleTitle => 'Change this role?';

  @override
  String get changeRoleBody =>
      'This directly affects who can edit the family tree and approve members.';

  @override
  String get scanToJoin => 'Scan to request to join the family tree';

  @override
  String validUntil(String date, int days) {
    return 'Valid until $date ($days days left)';
  }

  @override
  String get copyCode => 'Copy invite code';

  @override
  String get copied => 'Copied';

  @override
  String get shareLink => 'Share link';

  @override
  String get saveQr => 'Save QR code';

  @override
  String get approvalNote =>
      'New members who join by code or QR must be approved by an admin before they can see the family tree.';

  @override
  String get manageInvite => 'Manage invite code';

  @override
  String get regenerateCode => 'New code';

  @override
  String get revokeCode => 'Revoke code';

  @override
  String get regenerateTitle => 'Create a new code?';

  @override
  String get revokeTitle => 'Revoke this code?';

  @override
  String get oldCodeInvalid => 'The old code will stop working.';

  @override
  String get codeRevokedTitle => 'Invite code revoked';

  @override
  String get codeRevokedBody =>
      'Create a new code when you want to invite more members.';

  @override
  String get layoutPreview => 'Layout preview';

  @override
  String get exportFormat => 'File format';

  @override
  String get exportScope => 'Scope';

  @override
  String get paperSize => 'Paper size';

  @override
  String get paperOrientation => 'Orientation';

  @override
  String get paperPortrait => 'Portrait';

  @override
  String get paperLandscape => 'Landscape';

  @override
  String get exportStyle => 'Style';

  @override
  String get styleTraditional => 'Traditional';

  @override
  String get styleMinimal => 'Minimal';

  @override
  String get exportPhotos => 'Show portraits';

  @override
  String get exportYears => 'Show birth and death years';

  @override
  String get exportHidePrivate => 'Hide private details of living people';

  @override
  String exportHeading(String clan) {
    return '$clan FAMILY TREE';
  }

  @override
  String exportFileName(String clan, String year) {
    return '$clan family tree $year';
  }

  @override
  String get preview => 'Preview';
}
