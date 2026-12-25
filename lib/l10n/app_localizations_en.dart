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
}
