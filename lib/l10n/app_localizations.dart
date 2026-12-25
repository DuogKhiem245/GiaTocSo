import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// Tên ứng dụng
  ///
  /// In vi, this message translates to:
  /// **'Gia Tộc Số'**
  String get appTitle;

  /// Câu chào ở màn hình đầu tiên
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng đến với Gia Tộc Số'**
  String get welcome;

  /// Nhãn mục chọn ngôn ngữ trong cài đặt
  ///
  /// In vi, this message translates to:
  /// **'Ngôn ngữ'**
  String get language;

  /// Số thành viên trong dòng họ
  ///
  /// In vi, this message translates to:
  /// **'{count, plural, =0{Chưa có thành viên} other{{count} thành viên}}'**
  String memberCount(int count);

  /// No description provided for @splashTagline.
  ///
  /// In vi, this message translates to:
  /// **'Gìn giữ nguồn cội – Kết nối thế hệ'**
  String get splashTagline;

  /// No description provided for @splashLoading.
  ///
  /// In vi, this message translates to:
  /// **'Đang khởi tạo không gian gia phả…'**
  String get splashLoading;

  /// No description provided for @skip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In vi, this message translates to:
  /// **'Tiếp tục'**
  String get next;

  /// No description provided for @start.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu'**
  String get start;

  /// No description provided for @back.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại'**
  String get back;

  /// No description provided for @onboardingTitle1.
  ///
  /// In vi, this message translates to:
  /// **'Mỗi gia đình đều\ncó một cội nguồn'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In vi, this message translates to:
  /// **'Số hóa cây gia phả, lưu giữ trọn vẹn thông tin tổ tiên qua nhiều thế hệ một cách trang trọng và bền lâu.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In vi, this message translates to:
  /// **'Gắn kết những người\ncùng huyết thống'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In vi, this message translates to:
  /// **'Dễ dàng khám phá thành viên, tra cứu vai vế xưng hô chuẩn xác và kết nối tình thân giữa các chi họ.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In vi, this message translates to:
  /// **'Gìn giữ ký ức\ncho mai sau'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In vi, this message translates to:
  /// **'Lưu trữ hình ảnh quý giá, nhắc nhở ngày giỗ tổ tiên theo âm lịch và truyền lại những câu chuyện gia tộc.'**
  String get onboardingBody3;

  /// No description provided for @signInTitle.
  ///
  /// In vi, this message translates to:
  /// **'Chào mừng bạn trở lại'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập để tiếp tục quản lý và kết nối gia phả'**
  String get signInSubtitle;

  /// No description provided for @email.
  ///
  /// In vi, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In vi, this message translates to:
  /// **'duongminhan@gmail.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In vi, this message translates to:
  /// **'Quên mật khẩu?'**
  String get forgotPassword;

  /// No description provided for @showPassword.
  ///
  /// In vi, this message translates to:
  /// **'Hiện mật khẩu'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In vi, this message translates to:
  /// **'Ẩn mật khẩu'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In vi, this message translates to:
  /// **'Đăng nhập'**
  String get signIn;

  /// No description provided for @orSignInWith.
  ///
  /// In vi, this message translates to:
  /// **'Hoặc đăng nhập bằng'**
  String get orSignInWith;

  /// No description provided for @noAccount.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có tài khoản?'**
  String get noAccount;

  /// No description provided for @signUp.
  ///
  /// In vi, this message translates to:
  /// **'Đăng ký'**
  String get signUp;

  /// No description provided for @signUpTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bắt đầu hành trình tìm về nguồn cội'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản để tham gia hoặc khởi tạo gia phả dòng họ'**
  String get signUpSubtitle;

  /// No description provided for @fullName.
  ///
  /// In vi, this message translates to:
  /// **'Họ và tên'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Dương Minh An'**
  String get fullNameHint;

  /// No description provided for @passwordHint.
  ///
  /// In vi, this message translates to:
  /// **'Tối thiểu 8 ký tự'**
  String get passwordHint;

  /// No description provided for @confirmPassword.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận mật khẩu'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In vi, this message translates to:
  /// **'Nhập lại mật khẩu'**
  String get confirmPasswordHint;

  /// No description provided for @agreePrefix.
  ///
  /// In vi, this message translates to:
  /// **'Tôi đồng ý với '**
  String get agreePrefix;

  /// No description provided for @termsOfUse.
  ///
  /// In vi, this message translates to:
  /// **'Điều khoản sử dụng'**
  String get termsOfUse;

  /// No description provided for @agreeAnd.
  ///
  /// In vi, this message translates to:
  /// **' và '**
  String get agreeAnd;

  /// No description provided for @privacyPolicy.
  ///
  /// In vi, this message translates to:
  /// **'Chính sách quyền riêng tư'**
  String get privacyPolicy;

  /// No description provided for @agreeSuffix.
  ///
  /// In vi, this message translates to:
  /// **' của Gia Tộc Số.'**
  String get agreeSuffix;

  /// No description provided for @createAccount.
  ///
  /// In vi, this message translates to:
  /// **'Tạo tài khoản'**
  String get createAccount;

  /// No description provided for @orSignUpWith.
  ///
  /// In vi, this message translates to:
  /// **'Hoặc đăng ký bằng'**
  String get orSignUpWith;

  /// No description provided for @haveAccount.
  ///
  /// In vi, this message translates to:
  /// **'Đã có tài khoản?'**
  String get haveAccount;

  /// No description provided for @recoverTitle.
  ///
  /// In vi, this message translates to:
  /// **'Khôi phục mật khẩu'**
  String get recoverTitle;

  /// No description provided for @recoverSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Nhập địa chỉ email đã đăng ký. Chúng tôi sẽ gửi liên kết đặt lại mật khẩu để bạn tiếp tục truy cập gia phả.'**
  String get recoverSubtitle;

  /// No description provided for @accountEmail.
  ///
  /// In vi, this message translates to:
  /// **'Email tài khoản'**
  String get accountEmail;

  /// No description provided for @sendResetLink.
  ///
  /// In vi, this message translates to:
  /// **'Gửi liên kết khôi phục'**
  String get sendResetLink;

  /// No description provided for @resetSentTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đã gửi liên kết khôi phục'**
  String get resetSentTitle;

  /// No description provided for @resetSentBody.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng kiểm tra hộp thư {email} (bao gồm mục Thư rác) trong vòng 15 phút.'**
  String resetSentBody(String email);

  /// No description provided for @backToSignIn.
  ///
  /// In vi, this message translates to:
  /// **'Quay lại đăng nhập'**
  String get backToSignIn;

  /// No description provided for @errorRequired.
  ///
  /// In vi, this message translates to:
  /// **'Vui lòng không để trống'**
  String get errorRequired;

  /// No description provided for @errorEmail.
  ///
  /// In vi, this message translates to:
  /// **'Email chưa hợp lệ'**
  String get errorEmail;

  /// No description provided for @errorPasswordLength.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu tối thiểu 8 ký tự'**
  String get errorPasswordLength;

  /// No description provided for @errorPasswordMismatch.
  ///
  /// In vi, this message translates to:
  /// **'Mật khẩu xác nhận chưa khớp'**
  String get errorPasswordMismatch;

  /// No description provided for @errorTerms.
  ///
  /// In vi, this message translates to:
  /// **'Bạn cần đồng ý điều khoản để tiếp tục'**
  String get errorTerms;

  /// No description provided for @errorYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm chưa hợp lệ'**
  String get errorYear;

  /// No description provided for @comingSoon.
  ///
  /// In vi, this message translates to:
  /// **'Tính năng này sẽ có ở bước sau.'**
  String get comingSoon;

  /// No description provided for @ok.
  ///
  /// In vi, this message translates to:
  /// **'Đồng ý'**
  String get ok;

  /// No description provided for @greeting.
  ///
  /// In vi, this message translates to:
  /// **'Xin chào, {name}'**
  String greeting(String name);

  /// No description provided for @yourClans.
  ///
  /// In vi, this message translates to:
  /// **'Gia tộc của bạn'**
  String get yourClans;

  /// No description provided for @joinedClans.
  ///
  /// In vi, this message translates to:
  /// **'Đã tham gia ({count})'**
  String joinedClans(int count);

  /// No description provided for @clanStats.
  ///
  /// In vi, this message translates to:
  /// **'{members} thành viên · {generations} thế hệ'**
  String clanStats(int members, int generations);

  /// No description provided for @roleAdmin.
  ///
  /// In vi, this message translates to:
  /// **'Quản trị viên'**
  String get roleAdmin;

  /// No description provided for @roleMember.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên'**
  String get roleMember;

  /// No description provided for @clanActive.
  ///
  /// In vi, this message translates to:
  /// **'Đang sử dụng'**
  String get clanActive;

  /// No description provided for @clanSwitch.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển sang'**
  String get clanSwitch;

  /// No description provided for @noClanTitle.
  ///
  /// In vi, this message translates to:
  /// **'Bạn chưa tham gia gia tộc nào'**
  String get noClanTitle;

  /// No description provided for @noClanBody.
  ///
  /// In vi, this message translates to:
  /// **'Hãy khởi tạo gia phả mới cho dòng họ của mình hoặc nhập mã mời để kết nối với gia đình.'**
  String get noClanBody;

  /// No description provided for @createNewClan.
  ///
  /// In vi, this message translates to:
  /// **'Tạo gia tộc mới'**
  String get createNewClan;

  /// No description provided for @joinClan.
  ///
  /// In vi, this message translates to:
  /// **'Tham gia gia tộc'**
  String get joinClan;

  /// No description provided for @createClanTitle.
  ///
  /// In vi, this message translates to:
  /// **'Khởi tạo gia tộc'**
  String get createClanTitle;

  /// No description provided for @crestTitle.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh gia huy hoặc đại diện'**
  String get crestTitle;

  /// No description provided for @crestHint.
  ///
  /// In vi, this message translates to:
  /// **'Định dạng JPG, PNG · Tối đa 5MB'**
  String get crestHint;

  /// No description provided for @uploadPhoto.
  ///
  /// In vi, this message translates to:
  /// **'Tải ảnh lên'**
  String get uploadPhoto;

  /// No description provided for @clanName.
  ///
  /// In vi, this message translates to:
  /// **'Tên gia tộc *'**
  String get clanName;

  /// No description provided for @clanNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Dương Tộc'**
  String get clanNameHint;

  /// No description provided for @clanSurname.
  ///
  /// In vi, this message translates to:
  /// **'Họ của gia tộc *'**
  String get clanSurname;

  /// No description provided for @clanSurnameHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Dương'**
  String get clanSurnameHint;

  /// No description provided for @clanYear.
  ///
  /// In vi, this message translates to:
  /// **'Năm hình thành'**
  String get clanYear;

  /// No description provided for @optional.
  ///
  /// In vi, this message translates to:
  /// **'Không bắt buộc'**
  String get optional;

  /// No description provided for @hometown.
  ///
  /// In vi, this message translates to:
  /// **'Quê quán, địa phương *'**
  String get hometown;

  /// No description provided for @hometownHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Tiền Giang, Việt Nam'**
  String get hometownHint;

  /// No description provided for @rootPerson.
  ///
  /// In vi, this message translates to:
  /// **'Người làm gốc cây gia phả'**
  String get rootPerson;

  /// No description provided for @rootPersonHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Cụ Dương Văn Minh'**
  String get rootPersonHint;

  /// No description provided for @clanAbout.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu gia tộc'**
  String get clanAbout;

  /// No description provided for @clanAboutHint.
  ///
  /// In vi, this message translates to:
  /// **'Đôi nét về nguồn gốc, truyền thống của dòng họ'**
  String get clanAboutHint;

  /// No description provided for @privacy.
  ///
  /// In vi, this message translates to:
  /// **'Quyền riêng tư'**
  String get privacy;

  /// No description provided for @privacyRequest.
  ///
  /// In vi, this message translates to:
  /// **'Cho phép gửi yêu cầu tham gia'**
  String get privacyRequest;

  /// No description provided for @privacyRequestBody.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên có mã mời hoặc liên kết có thể gửi yêu cầu chờ bạn phê duyệt.'**
  String get privacyRequestBody;

  /// No description provided for @privacyPrivate.
  ///
  /// In vi, this message translates to:
  /// **'Riêng tư hoàn toàn'**
  String get privacyPrivate;

  /// No description provided for @privacyPrivateBody.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ những người được quản trị viên mời trực tiếp mới có thể tham gia.'**
  String get privacyPrivateBody;

  /// No description provided for @adminHint.
  ///
  /// In vi, this message translates to:
  /// **'Khi khởi tạo thành công, tài khoản của bạn sẽ mặc định trở thành Quản trị viên của gia tộc này.'**
  String get adminHint;

  /// No description provided for @createClan.
  ///
  /// In vi, this message translates to:
  /// **'Tạo gia tộc'**
  String get createClan;

  /// No description provided for @joinClanTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tìm về gia tộc của bạn'**
  String get joinClanTitle;

  /// No description provided for @inviteCode.
  ///
  /// In vi, this message translates to:
  /// **'Mã mời gia tộc'**
  String get inviteCode;

  /// No description provided for @findClan.
  ///
  /// In vi, this message translates to:
  /// **'Tìm gia tộc'**
  String get findClan;

  /// No description provided for @scanQr.
  ///
  /// In vi, this message translates to:
  /// **'Quét mã QR'**
  String get scanQr;

  /// No description provided for @openLink.
  ///
  /// In vi, this message translates to:
  /// **'Mở liên kết'**
  String get openLink;

  /// No description provided for @clanNotFound.
  ///
  /// In vi, this message translates to:
  /// **'Không tìm thấy gia tộc với mã này'**
  String get clanNotFound;

  /// No description provided for @searchResult.
  ///
  /// In vi, this message translates to:
  /// **'Kết quả tìm thấy'**
  String get searchResult;

  /// No description provided for @hometownValue.
  ///
  /// In vi, this message translates to:
  /// **'Quê quán: {place}'**
  String hometownValue(String place);

  /// No description provided for @messageToAdmin.
  ///
  /// In vi, this message translates to:
  /// **'Lời nhắn gửi quản trị viên'**
  String get messageToAdmin;

  /// No description provided for @messageToAdminHint.
  ///
  /// In vi, this message translates to:
  /// **'Con là Dương Minh An, cháu nội ông Dương Quốc Hùng (Chi 1).'**
  String get messageToAdminHint;

  /// No description provided for @sendJoinRequest.
  ///
  /// In vi, this message translates to:
  /// **'Gửi yêu cầu tham gia'**
  String get sendJoinRequest;

  /// No description provided for @requestPending.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu đang chờ phê duyệt'**
  String get requestPending;

  /// No description provided for @requestPendingBody.
  ///
  /// In vi, this message translates to:
  /// **'Quản trị viên {clan} đã nhận được yêu cầu của bạn và sẽ phản hồi sớm nhất.'**
  String requestPendingBody(String clan);

  /// No description provided for @tabHome.
  ///
  /// In vi, this message translates to:
  /// **'Trang chủ'**
  String get tabHome;

  /// No description provided for @tabTree.
  ///
  /// In vi, this message translates to:
  /// **'Gia phả'**
  String get tabTree;

  /// No description provided for @tabCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Lịch'**
  String get tabCalendar;

  /// No description provided for @tabHeirlooms.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ vật'**
  String get tabHeirlooms;

  /// No description provided for @tabProfile.
  ///
  /// In vi, this message translates to:
  /// **'Cá nhân'**
  String get tabProfile;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
