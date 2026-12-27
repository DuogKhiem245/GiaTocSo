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

  /// No description provided for @cancel.
  ///
  /// In vi, this message translates to:
  /// **'Huỷ'**
  String get cancel;

  /// No description provided for @choose.
  ///
  /// In vi, this message translates to:
  /// **'Chọn'**
  String get choose;

  /// No description provided for @close.
  ///
  /// In vi, this message translates to:
  /// **'Đóng'**
  String get close;

  /// No description provided for @edit.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa'**
  String get edit;

  /// No description provided for @share.
  ///
  /// In vi, this message translates to:
  /// **'Chia sẻ'**
  String get share;

  /// No description provided for @more.
  ///
  /// In vi, this message translates to:
  /// **'Thêm tuỳ chọn'**
  String get more;

  /// No description provided for @search.
  ///
  /// In vi, this message translates to:
  /// **'Tìm kiếm'**
  String get search;

  /// No description provided for @download.
  ///
  /// In vi, this message translates to:
  /// **'Tải xuống'**
  String get download;

  /// No description provided for @all.
  ///
  /// In vi, this message translates to:
  /// **'Tất cả'**
  String get all;

  /// No description provided for @notifications.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo'**
  String get notifications;

  /// No description provided for @traditionalTree.
  ///
  /// In vi, this message translates to:
  /// **'GIA PHẢ TRUYỀN THỐNG'**
  String get traditionalTree;

  /// No description provided for @statGenerations.
  ///
  /// In vi, this message translates to:
  /// **'Thế hệ'**
  String get statGenerations;

  /// No description provided for @statBranches.
  ///
  /// In vi, this message translates to:
  /// **'Chi họ'**
  String get statBranches;

  /// No description provided for @nextAnniversary.
  ///
  /// In vi, this message translates to:
  /// **'Ngày giỗ sắp tới'**
  String get nextAnniversary;

  /// No description provided for @viewCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Xem lịch'**
  String get viewCalendar;

  /// No description provided for @quickAccess.
  ///
  /// In vi, this message translates to:
  /// **'Truy cập nhanh'**
  String get quickAccess;

  /// No description provided for @shortcutTree.
  ///
  /// In vi, this message translates to:
  /// **'Cây gia phả'**
  String get shortcutTree;

  /// No description provided for @shortcutKinship.
  ///
  /// In vi, this message translates to:
  /// **'Tra cứu vai vế'**
  String get shortcutKinship;

  /// No description provided for @shortcutHistory.
  ///
  /// In vi, this message translates to:
  /// **'Lịch sử gia tộc'**
  String get shortcutHistory;

  /// No description provided for @shortcutTemple.
  ///
  /// In vi, this message translates to:
  /// **'Nhà thờ tổ'**
  String get shortcutTemple;

  /// No description provided for @shortcutGraves.
  ///
  /// In vi, this message translates to:
  /// **'Mộ phần'**
  String get shortcutGraves;

  /// No description provided for @shortcutMemorial.
  ///
  /// In vi, this message translates to:
  /// **'Tưởng niệm'**
  String get shortcutMemorial;

  /// No description provided for @exportTree.
  ///
  /// In vi, this message translates to:
  /// **'Xuất gia phả'**
  String get exportTree;

  /// No description provided for @upcomingEvents.
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện sắp diễn ra'**
  String get upcomingEvents;

  /// No description provided for @recentHeirlooms.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ vật gần đây'**
  String get recentHeirlooms;

  /// No description provided for @heirloomStore.
  ///
  /// In vi, this message translates to:
  /// **'Kho kỷ vật'**
  String get heirloomStore;

  /// No description provided for @monthShort.
  ///
  /// In vi, this message translates to:
  /// **'T{month}'**
  String monthShort(int month);

  /// No description provided for @lunarDate.
  ///
  /// In vi, this message translates to:
  /// **'{date} Âm lịch'**
  String lunarDate(String date);

  /// No description provided for @lunarShort.
  ///
  /// In vi, this message translates to:
  /// **'{date} ÂL'**
  String lunarShort(String date);

  /// No description provided for @lunarMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month} Âm lịch'**
  String lunarMonth(int month);

  /// No description provided for @daysLeft.
  ///
  /// In vi, this message translates to:
  /// **'{count, plural, =0{Hôm nay} other{Còn {count} ngày}}'**
  String daysLeft(int count);

  /// No description provided for @eventPast.
  ///
  /// In vi, this message translates to:
  /// **'Đã diễn ra'**
  String get eventPast;

  /// No description provided for @allDay.
  ///
  /// In vi, this message translates to:
  /// **'Cả ngày'**
  String get allDay;

  /// No description provided for @eventAnniversary.
  ///
  /// In vi, this message translates to:
  /// **'Ngày giỗ'**
  String get eventAnniversary;

  /// No description provided for @eventBirthday.
  ///
  /// In vi, this message translates to:
  /// **'Sinh nhật'**
  String get eventBirthday;

  /// No description provided for @eventGathering.
  ///
  /// In vi, this message translates to:
  /// **'Họp mặt'**
  String get eventGathering;

  /// No description provided for @eventHoliday.
  ///
  /// In vi, this message translates to:
  /// **'Lễ Tết'**
  String get eventHoliday;

  /// No description provided for @eventOther.
  ///
  /// In vi, this message translates to:
  /// **'Khác'**
  String get eventOther;

  /// No description provided for @clanCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Lịch gia tộc'**
  String get clanCalendar;

  /// No description provided for @clanCalendarSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Hỗ trợ song song Dương lịch & Âm lịch'**
  String get clanCalendarSubtitle;

  /// No description provided for @monthYear.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month}, {year}'**
  String monthYear(int month, String year);

  /// No description provided for @monthYearShort.
  ///
  /// In vi, this message translates to:
  /// **'Tháng {month}/{year}'**
  String monthYearShort(int month, String year);

  /// No description provided for @previousMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng trước'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In vi, this message translates to:
  /// **'Tháng sau'**
  String get nextMonth;

  /// No description provided for @today.
  ///
  /// In vi, this message translates to:
  /// **'Hôm nay'**
  String get today;

  /// No description provided for @viewByMonth.
  ///
  /// In vi, this message translates to:
  /// **'Xem theo tháng'**
  String get viewByMonth;

  /// No description provided for @viewAsList.
  ///
  /// In vi, this message translates to:
  /// **'Danh sách'**
  String get viewAsList;

  /// No description provided for @weekdaysShort.
  ///
  /// In vi, this message translates to:
  /// **'T2,T3,T4,T5,T6,T7,CN'**
  String get weekdaysShort;

  /// No description provided for @selectedDay.
  ///
  /// In vi, this message translates to:
  /// **'Ngày đang chọn: {date}'**
  String selectedDay(String date);

  /// No description provided for @noEvents.
  ///
  /// In vi, this message translates to:
  /// **'Không có sự kiện gia tộc nào.'**
  String get noEvents;

  /// No description provided for @eventDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết sự kiện'**
  String get eventDetail;

  /// No description provided for @place.
  ///
  /// In vi, this message translates to:
  /// **'Địa điểm'**
  String get place;

  /// No description provided for @placeHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Nhà thờ tổ Dương Tộc'**
  String get placeHint;

  /// No description provided for @map.
  ///
  /// In vi, this message translates to:
  /// **'Bản đồ'**
  String get map;

  /// No description provided for @eventHonoree.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên được tưởng nhớ'**
  String get eventHonoree;

  /// No description provided for @eventOrganizer.
  ///
  /// In vi, this message translates to:
  /// **'Người tổ chức'**
  String get eventOrganizer;

  /// No description provided for @eventNotes.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú & Hướng dẫn tham dự'**
  String get eventNotes;

  /// No description provided for @attendanceTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận tham dự'**
  String get attendanceTitle;

  /// No description provided for @attendGoing.
  ///
  /// In vi, this message translates to:
  /// **'Tham dự'**
  String get attendGoing;

  /// No description provided for @attendMaybe.
  ///
  /// In vi, this message translates to:
  /// **'Chưa rõ'**
  String get attendMaybe;

  /// No description provided for @attendDeclined.
  ///
  /// In vi, this message translates to:
  /// **'Vắng mặt'**
  String get attendDeclined;

  /// No description provided for @remindBefore.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc nhở trước {days} ngày'**
  String remindBefore(int days);

  /// No description provided for @addToDeviceCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Thêm vào lịch thiết bị'**
  String get addToDeviceCalendar;

  /// No description provided for @createEvent.
  ///
  /// In vi, this message translates to:
  /// **'Tạo sự kiện'**
  String get createEvent;

  /// No description provided for @editEvent.
  ///
  /// In vi, this message translates to:
  /// **'Sửa sự kiện'**
  String get editEvent;

  /// No description provided for @eventName.
  ///
  /// In vi, this message translates to:
  /// **'Tên sự kiện *'**
  String get eventName;

  /// No description provided for @eventNameHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Giỗ Cụ Tổ Dương Văn Minh'**
  String get eventNameHint;

  /// No description provided for @eventType.
  ///
  /// In vi, this message translates to:
  /// **'Loại sự kiện'**
  String get eventType;

  /// No description provided for @relatedMember.
  ///
  /// In vi, this message translates to:
  /// **'Thành viên liên quan'**
  String get relatedMember;

  /// No description provided for @relatedMemberHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Cụ Dương Văn Minh (Đời 4)'**
  String get relatedMemberHint;

  /// No description provided for @timeAndLunar.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian & Lịch âm'**
  String get timeAndLunar;

  /// No description provided for @lunarCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Âm lịch'**
  String get lunarCalendar;

  /// No description provided for @solarCalendar.
  ///
  /// In vi, this message translates to:
  /// **'Dương lịch'**
  String get solarCalendar;

  /// No description provided for @date.
  ///
  /// In vi, this message translates to:
  /// **'Ngày'**
  String get date;

  /// No description provided for @startTime.
  ///
  /// In vi, this message translates to:
  /// **'Giờ bắt đầu'**
  String get startTime;

  /// No description provided for @allDayEvent.
  ///
  /// In vi, this message translates to:
  /// **'Sự kiện cả ngày'**
  String get allDayEvent;

  /// No description provided for @repeatYearly.
  ///
  /// In vi, this message translates to:
  /// **'Lặp lại hàng năm'**
  String get repeatYearly;

  /// No description provided for @repeatLunar.
  ///
  /// In vi, this message translates to:
  /// **'Hàng năm theo âm lịch'**
  String get repeatLunar;

  /// No description provided for @repeatSolar.
  ///
  /// In vi, this message translates to:
  /// **'Hàng năm theo dương lịch'**
  String get repeatSolar;

  /// No description provided for @repeatNone.
  ///
  /// In vi, this message translates to:
  /// **'Không lặp'**
  String get repeatNone;

  /// No description provided for @shortMonth.
  ///
  /// In vi, this message translates to:
  /// **'Nếu năm không có ngày âm này (vd: 30 tháng thiếu)'**
  String get shortMonth;

  /// No description provided for @shortMonthMove.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển sang ngày cuối tháng âm (29)'**
  String get shortMonthMove;

  /// No description provided for @shortMonthSkip.
  ///
  /// In vi, this message translates to:
  /// **'Bỏ qua năm đó'**
  String get shortMonthSkip;

  /// No description provided for @remindLabel.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc trước'**
  String get remindLabel;

  /// No description provided for @days.
  ///
  /// In vi, this message translates to:
  /// **'{count} ngày'**
  String days(int count);

  /// No description provided for @custom.
  ///
  /// In vi, this message translates to:
  /// **'Tùy chỉnh'**
  String get custom;

  /// No description provided for @note.
  ///
  /// In vi, this message translates to:
  /// **'Ghi chú'**
  String get note;

  /// No description provided for @eventNoteHint.
  ///
  /// In vi, this message translates to:
  /// **'Hướng dẫn tham dự, lễ vật hoặc lưu ý cho con cháu…'**
  String get eventNoteHint;

  /// No description provided for @audience.
  ///
  /// In vi, this message translates to:
  /// **'Đối tượng nhận thông báo'**
  String get audience;

  /// No description provided for @audienceClan.
  ///
  /// In vi, this message translates to:
  /// **'Toàn bộ gia tộc ({count} thành viên)'**
  String audienceClan(int count);

  /// No description provided for @audienceBranch.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ Chi 1'**
  String get audienceBranch;

  /// No description provided for @audienceAdmins.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ quản trị viên'**
  String get audienceAdmins;

  /// No description provided for @saveEvent.
  ///
  /// In vi, this message translates to:
  /// **'Lưu sự kiện'**
  String get saveEvent;

  /// No description provided for @heirlooms.
  ///
  /// In vi, this message translates to:
  /// **'Kỷ vật'**
  String get heirlooms;

  /// No description provided for @heirloomStoreSubtitle.
  ///
  /// In vi, this message translates to:
  /// **'Lưu giữ ký ức & tài liệu gia tộc'**
  String get heirloomStoreSubtitle;

  /// No description provided for @heirloomCount.
  ///
  /// In vi, this message translates to:
  /// **'{count} kỷ vật'**
  String heirloomCount(int count);

  /// No description provided for @featuredAlbum.
  ///
  /// In vi, this message translates to:
  /// **'Album nổi bật'**
  String get featuredAlbum;

  /// No description provided for @familyCollections.
  ///
  /// In vi, this message translates to:
  /// **'Bộ sưu tập gia đình'**
  String get familyCollections;

  /// No description provided for @createAlbum.
  ///
  /// In vi, this message translates to:
  /// **'Tạo album'**
  String get createAlbum;

  /// No description provided for @newAlbum.
  ///
  /// In vi, this message translates to:
  /// **'Tạo album mới'**
  String get newAlbum;

  /// No description provided for @albumName.
  ///
  /// In vi, this message translates to:
  /// **'Tên album'**
  String get albumName;

  /// No description provided for @newAlbumHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Lễ Vu Lan 2026'**
  String get newAlbumHint;

  /// No description provided for @typePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Hình ảnh'**
  String get typePhoto;

  /// No description provided for @typeVideo.
  ///
  /// In vi, this message translates to:
  /// **'Video'**
  String get typeVideo;

  /// No description provided for @typeDocument.
  ///
  /// In vi, this message translates to:
  /// **'Tài liệu'**
  String get typeDocument;

  /// No description provided for @typeStory.
  ///
  /// In vi, this message translates to:
  /// **'Câu chuyện'**
  String get typeStory;

  /// No description provided for @generation.
  ///
  /// In vi, this message translates to:
  /// **'Thế hệ'**
  String get generation;

  /// No description provided for @generationValue.
  ///
  /// In vi, this message translates to:
  /// **'Đời {number}'**
  String generationValue(int number);

  /// No description provided for @time.
  ///
  /// In vi, this message translates to:
  /// **'Thời gian'**
  String get time;

  /// No description provided for @noHeirlooms.
  ///
  /// In vi, this message translates to:
  /// **'Chưa có kỷ vật nào.'**
  String get noHeirlooms;

  /// No description provided for @albumDetail.
  ///
  /// In vi, this message translates to:
  /// **'Chi tiết album'**
  String get albumDetail;

  /// No description provided for @createdOn.
  ///
  /// In vi, this message translates to:
  /// **'Tạo ngày {date}'**
  String createdOn(String date);

  /// No description provided for @createdBy.
  ///
  /// In vi, this message translates to:
  /// **'Người tạo: {name}'**
  String createdBy(String name);

  /// No description provided for @photosAndVideos.
  ///
  /// In vi, this message translates to:
  /// **'Hình ảnh & Video'**
  String get photosAndVideos;

  /// No description provided for @attachments.
  ///
  /// In vi, this message translates to:
  /// **'Tài liệu đính kèm'**
  String get attachments;

  /// No description provided for @photoIndex.
  ///
  /// In vi, this message translates to:
  /// **'Ảnh {index} / {total}'**
  String photoIndex(int index, int total);

  /// No description provided for @addHeirloom.
  ///
  /// In vi, this message translates to:
  /// **'Thêm kỷ vật'**
  String get addHeirloom;

  /// No description provided for @heirloomType.
  ///
  /// In vi, this message translates to:
  /// **'Loại kỷ vật'**
  String get heirloomType;

  /// No description provided for @uploading.
  ///
  /// In vi, this message translates to:
  /// **'Đang tải lên ảnh kỷ niệm…'**
  String get uploading;

  /// No description provided for @takePhoto.
  ///
  /// In vi, this message translates to:
  /// **'Chụp ảnh'**
  String get takePhoto;

  /// No description provided for @photoLibrary.
  ///
  /// In vi, this message translates to:
  /// **'Thư viện'**
  String get photoLibrary;

  /// No description provided for @heirloomTitle.
  ///
  /// In vi, this message translates to:
  /// **'Tiêu đề kỷ vật *'**
  String get heirloomTitle;

  /// No description provided for @heirloomTitleHint.
  ///
  /// In vi, this message translates to:
  /// **'Gói bánh tét ngày 29 Tết tại Tiền Giang'**
  String get heirloomTitleHint;

  /// No description provided for @heirloomStory.
  ///
  /// In vi, this message translates to:
  /// **'Mô tả / Câu chuyện phía sau'**
  String get heirloomStory;

  /// No description provided for @heirloomStoryHint.
  ///
  /// In vi, this message translates to:
  /// **'Cả nhà cùng quây quần gói bánh tét bên bếp củi trước sân nhà thờ tổ.'**
  String get heirloomStoryHint;

  /// No description provided for @dateOrPeriod.
  ///
  /// In vi, this message translates to:
  /// **'Ngày / Khoảng thời gian'**
  String get dateOrPeriod;

  /// No description provided for @chooseAlbum.
  ///
  /// In vi, this message translates to:
  /// **'Chọn album'**
  String get chooseAlbum;

  /// No description provided for @tagMembers.
  ///
  /// In vi, this message translates to:
  /// **'Gắn thẻ thành viên & thế hệ'**
  String get tagMembers;

  /// No description provided for @tagMembersHint.
  ///
  /// In vi, this message translates to:
  /// **'Ví dụ: Dương Thị Lan, Đời 6'**
  String get tagMembersHint;

  /// No description provided for @visibility.
  ///
  /// In vi, this message translates to:
  /// **'Phạm vi hiển thị'**
  String get visibility;

  /// No description provided for @visibilityTagged.
  ///
  /// In vi, this message translates to:
  /// **'Chỉ thành viên được gắn thẻ'**
  String get visibilityTagged;

  /// No description provided for @saveHeirloom.
  ///
  /// In vi, this message translates to:
  /// **'Lưu kỷ vật'**
  String get saveHeirloom;

  /// No description provided for @settings.
  ///
  /// In vi, this message translates to:
  /// **'Cài đặt'**
  String get settings;

  /// No description provided for @editProfile.
  ///
  /// In vi, this message translates to:
  /// **'Chỉnh sửa hồ sơ'**
  String get editProfile;

  /// No description provided for @phoneNumber.
  ///
  /// In vi, this message translates to:
  /// **'Số điện thoại'**
  String get phoneNumber;

  /// No description provided for @saveProfile.
  ///
  /// In vi, this message translates to:
  /// **'Lưu hồ sơ'**
  String get saveProfile;

  /// No description provided for @linkedMember.
  ///
  /// In vi, this message translates to:
  /// **'Hồ sơ gia phả đã liên kết'**
  String get linkedMember;

  /// No description provided for @myClan.
  ///
  /// In vi, this message translates to:
  /// **'Gia tộc của tôi'**
  String get myClan;

  /// No description provided for @clanInUse.
  ///
  /// In vi, this message translates to:
  /// **'Gia tộc đang sử dụng'**
  String get clanInUse;

  /// No description provided for @switchClan.
  ///
  /// In vi, this message translates to:
  /// **'Chuyển đổi gia tộc'**
  String get switchClan;

  /// No description provided for @management.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý'**
  String get management;

  /// No description provided for @manageClan.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý gia tộc'**
  String get manageClan;

  /// No description provided for @application.
  ///
  /// In vi, this message translates to:
  /// **'Ứng dụng'**
  String get application;

  /// No description provided for @securityAndPrivacy.
  ///
  /// In vi, this message translates to:
  /// **'Bảo mật và quyền riêng tư'**
  String get securityAndPrivacy;

  /// No description provided for @helpSupport.
  ///
  /// In vi, this message translates to:
  /// **'Trợ giúp và hỗ trợ'**
  String get helpSupport;

  /// No description provided for @aboutApp.
  ///
  /// In vi, this message translates to:
  /// **'Giới thiệu ứng dụng'**
  String get aboutApp;

  /// No description provided for @signOut.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In vi, this message translates to:
  /// **'Đăng xuất tài khoản?'**
  String get signOutTitle;

  /// No description provided for @signOutBody.
  ///
  /// In vi, this message translates to:
  /// **'Bạn sẽ cần đăng nhập lại để tiếp tục truy cập cây gia phả và kỷ vật của {clan}.'**
  String signOutBody(String clan);

  /// No description provided for @appearance.
  ///
  /// In vi, this message translates to:
  /// **'Giao diện'**
  String get appearance;

  /// No description provided for @displayMode.
  ///
  /// In vi, this message translates to:
  /// **'Chế độ hiển thị'**
  String get displayMode;

  /// No description provided for @followSystem.
  ///
  /// In vi, this message translates to:
  /// **'Theo hệ thống'**
  String get followSystem;

  /// No description provided for @themeLight.
  ///
  /// In vi, this message translates to:
  /// **'Sáng'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In vi, this message translates to:
  /// **'Tối'**
  String get themeDark;

  /// No description provided for @textSize.
  ///
  /// In vi, this message translates to:
  /// **'Cỡ chữ'**
  String get textSize;

  /// No description provided for @textSizeNormal.
  ///
  /// In vi, this message translates to:
  /// **'Mặc định'**
  String get textSizeNormal;

  /// No description provided for @textSizeLarge.
  ///
  /// In vi, this message translates to:
  /// **'Lớn'**
  String get textSizeLarge;

  /// No description provided for @textSizeExtraLarge.
  ///
  /// In vi, this message translates to:
  /// **'Rất lớn'**
  String get textSizeExtraLarge;

  /// No description provided for @calendarAndNotices.
  ///
  /// In vi, this message translates to:
  /// **'Lịch và thông báo'**
  String get calendarAndNotices;

  /// No description provided for @showLunar.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị âm lịch'**
  String get showLunar;

  /// No description provided for @remindAnniversary.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc ngày giỗ'**
  String get remindAnniversary;

  /// No description provided for @remindBirthday.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc sinh nhật'**
  String get remindBirthday;

  /// No description provided for @remindEvent.
  ///
  /// In vi, this message translates to:
  /// **'Nhắc sự kiện gia tộc'**
  String get remindEvent;

  /// No description provided for @activityNotice.
  ///
  /// In vi, this message translates to:
  /// **'Thông báo hoạt động'**
  String get activityNotice;

  /// No description provided for @data.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu'**
  String get data;

  /// No description provided for @syncData.
  ///
  /// In vi, this message translates to:
  /// **'Đồng bộ dữ liệu'**
  String get syncData;

  /// No description provided for @syncNow.
  ///
  /// In vi, this message translates to:
  /// **'Đồng bộ ngay'**
  String get syncNow;

  /// No description provided for @lastSync.
  ///
  /// In vi, this message translates to:
  /// **'Đồng bộ gần nhất'**
  String get lastSync;

  /// No description provided for @neverSynced.
  ///
  /// In vi, this message translates to:
  /// **'Chưa đồng bộ'**
  String get neverSynced;

  /// No description provided for @manageCache.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý bộ nhớ đệm'**
  String get manageCache;

  /// No description provided for @information.
  ///
  /// In vi, this message translates to:
  /// **'Thông tin'**
  String get information;

  /// No description provided for @appVersion.
  ///
  /// In vi, this message translates to:
  /// **'Phiên bản ứng dụng'**
  String get appVersion;

  /// No description provided for @sendFeedback.
  ///
  /// In vi, this message translates to:
  /// **'Gửi phản hồi'**
  String get sendFeedback;

  /// No description provided for @feedbackLabel.
  ///
  /// In vi, this message translates to:
  /// **'Góp ý của bạn'**
  String get feedbackLabel;

  /// No description provided for @feedbackHint.
  ///
  /// In vi, this message translates to:
  /// **'Điều bạn thích hoặc muốn cải thiện'**
  String get feedbackHint;

  /// No description provided for @feedbackSubmit.
  ///
  /// In vi, this message translates to:
  /// **'Gửi góp ý'**
  String get feedbackSubmit;

  /// No description provided for @accountSecurity.
  ///
  /// In vi, this message translates to:
  /// **'Bảo mật tài khoản'**
  String get accountSecurity;

  /// No description provided for @changePassword.
  ///
  /// In vi, this message translates to:
  /// **'Thay đổi mật khẩu'**
  String get changePassword;

  /// No description provided for @changePasswordBody.
  ///
  /// In vi, this message translates to:
  /// **'Cập nhật định kỳ để bảo vệ tài khoản cá nhân'**
  String get changePasswordBody;

  /// No description provided for @twoStep.
  ///
  /// In vi, this message translates to:
  /// **'Xác thực hai bước'**
  String get twoStep;

  /// No description provided for @twoStepBody.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu mã OTP khi đăng nhập trên thiết bị mới'**
  String get twoStepBody;

  /// No description provided for @biometric.
  ///
  /// In vi, this message translates to:
  /// **'Khóa bằng sinh trắc học'**
  String get biometric;

  /// No description provided for @biometricBody.
  ///
  /// In vi, this message translates to:
  /// **'Dùng Face ID hoặc vân tay khi mở ứng dụng'**
  String get biometricBody;

  /// No description provided for @signedInDevices.
  ///
  /// In vi, this message translates to:
  /// **'Thiết bị đăng nhập'**
  String get signedInDevices;

  /// No description provided for @signedInDevicesBody.
  ///
  /// In vi, this message translates to:
  /// **'{count} thiết bị đang hoạt động'**
  String signedInDevicesBody(int count);

  /// No description provided for @showBirthday.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị ngày sinh'**
  String get showBirthday;

  /// No description provided for @showBirthdayBody.
  ///
  /// In vi, this message translates to:
  /// **'Cho phép thành viên trong họ xem ngày sinh'**
  String get showBirthdayBody;

  /// No description provided for @showContact.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị thông tin liên hệ'**
  String get showContact;

  /// No description provided for @showContactBody.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị số điện thoại và email trên hồ sơ'**
  String get showContactBody;

  /// No description provided for @showAddress.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị địa chỉ'**
  String get showAddress;

  /// No description provided for @showAddressBody.
  ///
  /// In vi, this message translates to:
  /// **'Hiển thị nơi ở hiện tại với người cùng chi họ'**
  String get showAddressBody;

  /// No description provided for @profileVisibility.
  ///
  /// In vi, this message translates to:
  /// **'Phạm vi hiển thị hồ sơ'**
  String get profileVisibility;

  /// No description provided for @profileVisibilityBody.
  ///
  /// In vi, this message translates to:
  /// **'Kiểm soát ai có thể xem trang cá nhân'**
  String get profileVisibilityBody;

  /// No description provided for @withinClan.
  ///
  /// In vi, this message translates to:
  /// **'Trong gia tộc'**
  String get withinClan;

  /// No description provided for @personalData.
  ///
  /// In vi, this message translates to:
  /// **'Dữ liệu cá nhân'**
  String get personalData;

  /// No description provided for @downloadMyData.
  ///
  /// In vi, this message translates to:
  /// **'Tải xuống dữ liệu của tôi'**
  String get downloadMyData;

  /// No description provided for @manageDataAccess.
  ///
  /// In vi, this message translates to:
  /// **'Quản lý quyền truy cập dữ liệu'**
  String get manageDataAccess;

  /// No description provided for @deleteAccount.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In vi, this message translates to:
  /// **'Xóa tài khoản sẽ gỡ bỏ thông tin đăng nhập và quyền truy cập cá nhân của bạn. Hồ sơ gia phả lịch sử được gia tộc lưu giữ hợp pháp vẫn được bảo toàn trong cây gia phả dòng họ.'**
  String get deleteAccountBody;

  /// No description provided for @requestDeleteAccount.
  ///
  /// In vi, this message translates to:
  /// **'Yêu cầu xóa tài khoản'**
  String get requestDeleteAccount;

  /// No description provided for @securityChangeTitle.
  ///
  /// In vi, this message translates to:
  /// **'Xác nhận thay đổi bảo mật'**
  String get securityChangeTitle;

  /// No description provided for @securityChangeBody.
  ///
  /// In vi, this message translates to:
  /// **'Thay đổi này ảnh hưởng đến cách bạn đăng nhập và mở ứng dụng.'**
  String get securityChangeBody;

  /// No description provided for @pickSolarDate.
  ///
  /// In vi, this message translates to:
  /// **'Chọn ngày dương lịch'**
  String get pickSolarDate;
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
