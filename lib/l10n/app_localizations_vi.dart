// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Gia Tộc Số';

  @override
  String get welcome => 'Chào mừng đến với Gia Tộc Số';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thành viên',
      zero: 'Chưa có thành viên',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Gìn giữ nguồn cội – Kết nối thế hệ';

  @override
  String get splashLoading => 'Đang khởi tạo không gian gia phả…';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get next => 'Tiếp tục';

  @override
  String get start => 'Bắt đầu';

  @override
  String get back => 'Quay lại';

  @override
  String get onboardingTitle1 => 'Mỗi gia đình đều\ncó một cội nguồn';

  @override
  String get onboardingBody1 =>
      'Số hóa cây gia phả, lưu giữ trọn vẹn thông tin tổ tiên qua nhiều thế hệ một cách trang trọng và bền lâu.';

  @override
  String get onboardingTitle2 => 'Gắn kết những người\ncùng huyết thống';

  @override
  String get onboardingBody2 =>
      'Dễ dàng khám phá thành viên, tra cứu vai vế xưng hô chuẩn xác và kết nối tình thân giữa các chi họ.';

  @override
  String get onboardingTitle3 => 'Gìn giữ ký ức\ncho mai sau';

  @override
  String get onboardingBody3 =>
      'Lưu trữ hình ảnh quý giá, nhắc nhở ngày giỗ tổ tiên theo âm lịch và truyền lại những câu chuyện gia tộc.';

  @override
  String get signInTitle => 'Chào mừng bạn trở lại';

  @override
  String get signInSubtitle =>
      'Đăng nhập để tiếp tục quản lý và kết nối gia phả';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'duongminhan@gmail.com';

  @override
  String get password => 'Mật khẩu';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get showPassword => 'Hiện mật khẩu';

  @override
  String get hidePassword => 'Ẩn mật khẩu';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get orSignInWith => 'Hoặc đăng nhập bằng';

  @override
  String get noAccount => 'Chưa có tài khoản?';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get signUpTitle => 'Bắt đầu hành trình tìm về nguồn cội';

  @override
  String get signUpSubtitle =>
      'Tạo tài khoản để tham gia hoặc khởi tạo gia phả dòng họ';

  @override
  String get fullName => 'Họ và tên';

  @override
  String get fullNameHint => 'Dương Minh An';

  @override
  String get passwordHint => 'Tối thiểu 8 ký tự';

  @override
  String get confirmPassword => 'Xác nhận mật khẩu';

  @override
  String get confirmPasswordHint => 'Nhập lại mật khẩu';

  @override
  String get agreePrefix => 'Tôi đồng ý với ';

  @override
  String get termsOfUse => 'Điều khoản sử dụng';

  @override
  String get agreeAnd => ' và ';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get agreeSuffix => ' của Gia Tộc Số.';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get orSignUpWith => 'Hoặc đăng ký bằng';

  @override
  String get haveAccount => 'Đã có tài khoản?';

  @override
  String get recoverTitle => 'Khôi phục mật khẩu';

  @override
  String get recoverSubtitle =>
      'Nhập địa chỉ email đã đăng ký. Chúng tôi sẽ gửi liên kết đặt lại mật khẩu để bạn tiếp tục truy cập gia phả.';

  @override
  String get accountEmail => 'Email tài khoản';

  @override
  String get sendResetLink => 'Gửi liên kết khôi phục';

  @override
  String get resetSentTitle => 'Đã gửi liên kết khôi phục';

  @override
  String resetSentBody(String email) {
    return 'Vui lòng kiểm tra hộp thư $email (bao gồm mục Thư rác) trong vòng 15 phút.';
  }

  @override
  String get backToSignIn => 'Quay lại đăng nhập';

  @override
  String get errorRequired => 'Vui lòng không để trống';

  @override
  String get errorEmail => 'Email chưa hợp lệ';

  @override
  String get errorPasswordLength => 'Mật khẩu tối thiểu 8 ký tự';

  @override
  String get errorPasswordMismatch => 'Mật khẩu xác nhận chưa khớp';

  @override
  String get errorTerms => 'Bạn cần đồng ý điều khoản để tiếp tục';

  @override
  String get errorYear => 'Năm chưa hợp lệ';

  @override
  String get comingSoon => 'Tính năng này sẽ có ở bước sau.';

  @override
  String get ok => 'Đồng ý';

  @override
  String greeting(String name) {
    return 'Xin chào, $name';
  }

  @override
  String get yourClans => 'Gia tộc của bạn';

  @override
  String joinedClans(int count) {
    return 'Đã tham gia ($count)';
  }

  @override
  String clanStats(int members, int generations) {
    return '$members thành viên · $generations thế hệ';
  }

  @override
  String get roleAdmin => 'Quản trị viên';

  @override
  String get roleMember => 'Thành viên';

  @override
  String get clanActive => 'Đang sử dụng';

  @override
  String get clanSwitch => 'Chuyển sang';

  @override
  String get noClanTitle => 'Bạn chưa tham gia gia tộc nào';

  @override
  String get noClanBody =>
      'Hãy khởi tạo gia phả mới cho dòng họ của mình hoặc nhập mã mời để kết nối với gia đình.';

  @override
  String get createNewClan => 'Tạo gia tộc mới';

  @override
  String get joinClan => 'Tham gia gia tộc';

  @override
  String get createClanTitle => 'Khởi tạo gia tộc';

  @override
  String get crestTitle => 'Ảnh gia huy hoặc đại diện';

  @override
  String get crestHint => 'Định dạng JPG, PNG · Tối đa 5MB';

  @override
  String get uploadPhoto => 'Tải ảnh lên';

  @override
  String get clanName => 'Tên gia tộc *';

  @override
  String get clanNameHint => 'Ví dụ: Dương Tộc';

  @override
  String get clanSurname => 'Họ của gia tộc *';

  @override
  String get clanSurnameHint => 'Ví dụ: Dương';

  @override
  String get clanYear => 'Năm hình thành';

  @override
  String get optional => 'Không bắt buộc';

  @override
  String get hometown => 'Quê quán, địa phương *';

  @override
  String get hometownHint => 'Ví dụ: Tiền Giang, Việt Nam';

  @override
  String get rootPerson => 'Người làm gốc cây gia phả';

  @override
  String get rootPersonHint => 'Ví dụ: Cụ Dương Văn Minh';

  @override
  String get clanAbout => 'Giới thiệu gia tộc';

  @override
  String get clanAboutHint => 'Đôi nét về nguồn gốc, truyền thống của dòng họ';

  @override
  String get privacy => 'Quyền riêng tư';

  @override
  String get privacyRequest => 'Cho phép gửi yêu cầu tham gia';

  @override
  String get privacyRequestBody =>
      'Thành viên có mã mời hoặc liên kết có thể gửi yêu cầu chờ bạn phê duyệt.';

  @override
  String get privacyPrivate => 'Riêng tư hoàn toàn';

  @override
  String get privacyPrivateBody =>
      'Chỉ những người được quản trị viên mời trực tiếp mới có thể tham gia.';

  @override
  String get adminHint =>
      'Khi khởi tạo thành công, tài khoản của bạn sẽ mặc định trở thành Quản trị viên của gia tộc này.';

  @override
  String get createClan => 'Tạo gia tộc';

  @override
  String get joinClanTitle => 'Tìm về gia tộc của bạn';

  @override
  String get inviteCode => 'Mã mời gia tộc';

  @override
  String get findClan => 'Tìm gia tộc';

  @override
  String get scanQr => 'Quét mã QR';

  @override
  String get openLink => 'Mở liên kết';

  @override
  String get clanNotFound => 'Không tìm thấy gia tộc với mã này';

  @override
  String get searchResult => 'Kết quả tìm thấy';

  @override
  String hometownValue(String place) {
    return 'Quê quán: $place';
  }

  @override
  String get messageToAdmin => 'Lời nhắn gửi quản trị viên';

  @override
  String get messageToAdminHint =>
      'Con là Dương Minh An, cháu nội ông Dương Quốc Hùng (Chi 1).';

  @override
  String get sendJoinRequest => 'Gửi yêu cầu tham gia';

  @override
  String get requestPending => 'Yêu cầu đang chờ phê duyệt';

  @override
  String requestPendingBody(String clan) {
    return 'Quản trị viên $clan đã nhận được yêu cầu của bạn và sẽ phản hồi sớm nhất.';
  }

  @override
  String get tabHome => 'Trang chủ';

  @override
  String get tabTree => 'Gia phả';

  @override
  String get tabCalendar => 'Lịch';

  @override
  String get tabHeirlooms => 'Kỷ vật';

  @override
  String get tabProfile => 'Cá nhân';
}
