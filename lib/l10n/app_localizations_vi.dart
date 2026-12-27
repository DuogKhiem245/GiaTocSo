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

  @override
  String get cancel => 'Huỷ';

  @override
  String get choose => 'Chọn';

  @override
  String get close => 'Đóng';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get share => 'Chia sẻ';

  @override
  String get more => 'Thêm tuỳ chọn';

  @override
  String get search => 'Tìm kiếm';

  @override
  String get download => 'Tải xuống';

  @override
  String get all => 'Tất cả';

  @override
  String get notifications => 'Thông báo';

  @override
  String get traditionalTree => 'GIA PHẢ TRUYỀN THỐNG';

  @override
  String get statGenerations => 'Thế hệ';

  @override
  String get statBranches => 'Chi họ';

  @override
  String get nextAnniversary => 'Ngày giỗ sắp tới';

  @override
  String get viewCalendar => 'Xem lịch';

  @override
  String get quickAccess => 'Truy cập nhanh';

  @override
  String get shortcutTree => 'Cây gia phả';

  @override
  String get shortcutKinship => 'Tra cứu vai vế';

  @override
  String get shortcutHistory => 'Lịch sử gia tộc';

  @override
  String get shortcutTemple => 'Nhà thờ tổ';

  @override
  String get shortcutGraves => 'Mộ phần';

  @override
  String get shortcutMemorial => 'Tưởng niệm';

  @override
  String get exportTree => 'Xuất gia phả';

  @override
  String get upcomingEvents => 'Sự kiện sắp diễn ra';

  @override
  String get recentHeirlooms => 'Kỷ vật gần đây';

  @override
  String get heirloomStore => 'Kho kỷ vật';

  @override
  String monthShort(int month) {
    return 'T$month';
  }

  @override
  String lunarDate(String date) {
    return '$date Âm lịch';
  }

  @override
  String lunarShort(String date) {
    return '$date ÂL';
  }

  @override
  String lunarMonth(int month) {
    return 'Tháng $month Âm lịch';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $count ngày',
      zero: 'Hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get eventPast => 'Đã diễn ra';

  @override
  String get allDay => 'Cả ngày';

  @override
  String get eventAnniversary => 'Ngày giỗ';

  @override
  String get eventBirthday => 'Sinh nhật';

  @override
  String get eventGathering => 'Họp mặt';

  @override
  String get eventHoliday => 'Lễ Tết';

  @override
  String get eventOther => 'Khác';

  @override
  String get clanCalendar => 'Lịch gia tộc';

  @override
  String get clanCalendarSubtitle => 'Hỗ trợ song song Dương lịch & Âm lịch';

  @override
  String monthYear(int month, String year) {
    return 'Tháng $month, $year';
  }

  @override
  String monthYearShort(int month, String year) {
    return 'Tháng $month/$year';
  }

  @override
  String get previousMonth => 'Tháng trước';

  @override
  String get nextMonth => 'Tháng sau';

  @override
  String get today => 'Hôm nay';

  @override
  String get viewByMonth => 'Xem theo tháng';

  @override
  String get viewAsList => 'Danh sách';

  @override
  String get weekdaysShort => 'T2,T3,T4,T5,T6,T7,CN';

  @override
  String selectedDay(String date) {
    return 'Ngày đang chọn: $date';
  }

  @override
  String get noEvents => 'Không có sự kiện gia tộc nào.';

  @override
  String get eventDetail => 'Chi tiết sự kiện';

  @override
  String get place => 'Địa điểm';

  @override
  String get placeHint => 'Ví dụ: Nhà thờ tổ Dương Tộc';

  @override
  String get map => 'Bản đồ';

  @override
  String get eventHonoree => 'Thành viên được tưởng nhớ';

  @override
  String get eventOrganizer => 'Người tổ chức';

  @override
  String get eventNotes => 'Ghi chú & Hướng dẫn tham dự';

  @override
  String get attendanceTitle => 'Xác nhận tham dự';

  @override
  String get attendGoing => 'Tham dự';

  @override
  String get attendMaybe => 'Chưa rõ';

  @override
  String get attendDeclined => 'Vắng mặt';

  @override
  String remindBefore(int days) {
    return 'Nhắc nhở trước $days ngày';
  }

  @override
  String get addToDeviceCalendar => 'Thêm vào lịch thiết bị';

  @override
  String get createEvent => 'Tạo sự kiện';

  @override
  String get editEvent => 'Sửa sự kiện';

  @override
  String get eventName => 'Tên sự kiện *';

  @override
  String get eventNameHint => 'Ví dụ: Giỗ Cụ Tổ Dương Văn Minh';

  @override
  String get eventType => 'Loại sự kiện';

  @override
  String get relatedMember => 'Thành viên liên quan';

  @override
  String get relatedMemberHint => 'Ví dụ: Cụ Dương Văn Minh (Đời 4)';

  @override
  String get timeAndLunar => 'Thời gian & Lịch âm';

  @override
  String get lunarCalendar => 'Âm lịch';

  @override
  String get solarCalendar => 'Dương lịch';

  @override
  String get date => 'Ngày';

  @override
  String get startTime => 'Giờ bắt đầu';

  @override
  String get allDayEvent => 'Sự kiện cả ngày';

  @override
  String get repeatYearly => 'Lặp lại hàng năm';

  @override
  String get repeatLunar => 'Hàng năm theo âm lịch';

  @override
  String get repeatSolar => 'Hàng năm theo dương lịch';

  @override
  String get repeatNone => 'Không lặp';

  @override
  String get shortMonth => 'Nếu năm không có ngày âm này (vd: 30 tháng thiếu)';

  @override
  String get shortMonthMove => 'Chuyển sang ngày cuối tháng âm (29)';

  @override
  String get shortMonthSkip => 'Bỏ qua năm đó';

  @override
  String get remindLabel => 'Nhắc trước';

  @override
  String days(int count) {
    return '$count ngày';
  }

  @override
  String get custom => 'Tùy chỉnh';

  @override
  String get note => 'Ghi chú';

  @override
  String get eventNoteHint =>
      'Hướng dẫn tham dự, lễ vật hoặc lưu ý cho con cháu…';

  @override
  String get audience => 'Đối tượng nhận thông báo';

  @override
  String audienceClan(int count) {
    return 'Toàn bộ gia tộc ($count thành viên)';
  }

  @override
  String get audienceBranch => 'Chỉ Chi 1';

  @override
  String get audienceAdmins => 'Chỉ quản trị viên';

  @override
  String get saveEvent => 'Lưu sự kiện';

  @override
  String get heirlooms => 'Kỷ vật';

  @override
  String get heirloomStoreSubtitle => 'Lưu giữ ký ức & tài liệu gia tộc';

  @override
  String heirloomCount(int count) {
    return '$count kỷ vật';
  }

  @override
  String get featuredAlbum => 'Album nổi bật';

  @override
  String get familyCollections => 'Bộ sưu tập gia đình';

  @override
  String get createAlbum => 'Tạo album';

  @override
  String get newAlbum => 'Tạo album mới';

  @override
  String get albumName => 'Tên album';

  @override
  String get newAlbumHint => 'Ví dụ: Lễ Vu Lan 2026';

  @override
  String get typePhoto => 'Hình ảnh';

  @override
  String get typeVideo => 'Video';

  @override
  String get typeDocument => 'Tài liệu';

  @override
  String get typeStory => 'Câu chuyện';

  @override
  String get generation => 'Thế hệ';

  @override
  String generationValue(int number) {
    return 'Đời $number';
  }

  @override
  String get time => 'Thời gian';

  @override
  String get noHeirlooms => 'Chưa có kỷ vật nào.';

  @override
  String get albumDetail => 'Chi tiết album';

  @override
  String createdOn(String date) {
    return 'Tạo ngày $date';
  }

  @override
  String createdBy(String name) {
    return 'Người tạo: $name';
  }

  @override
  String get photosAndVideos => 'Hình ảnh & Video';

  @override
  String get attachments => 'Tài liệu đính kèm';

  @override
  String photoIndex(int index, int total) {
    return 'Ảnh $index / $total';
  }

  @override
  String get addHeirloom => 'Thêm kỷ vật';

  @override
  String get heirloomType => 'Loại kỷ vật';

  @override
  String get uploading => 'Đang tải lên ảnh kỷ niệm…';

  @override
  String get takePhoto => 'Chụp ảnh';

  @override
  String get photoLibrary => 'Thư viện';

  @override
  String get heirloomTitle => 'Tiêu đề kỷ vật *';

  @override
  String get heirloomTitleHint => 'Gói bánh tét ngày 29 Tết tại Tiền Giang';

  @override
  String get heirloomStory => 'Mô tả / Câu chuyện phía sau';

  @override
  String get heirloomStoryHint =>
      'Cả nhà cùng quây quần gói bánh tét bên bếp củi trước sân nhà thờ tổ.';

  @override
  String get dateOrPeriod => 'Ngày / Khoảng thời gian';

  @override
  String get chooseAlbum => 'Chọn album';

  @override
  String get tagMembers => 'Gắn thẻ thành viên & thế hệ';

  @override
  String get tagMembersHint => 'Ví dụ: Dương Thị Lan, Đời 6';

  @override
  String get visibility => 'Phạm vi hiển thị';

  @override
  String get visibilityTagged => 'Chỉ thành viên được gắn thẻ';

  @override
  String get saveHeirloom => 'Lưu kỷ vật';

  @override
  String get settings => 'Cài đặt';

  @override
  String get editProfile => 'Chỉnh sửa hồ sơ';

  @override
  String get phoneNumber => 'Số điện thoại';

  @override
  String get saveProfile => 'Lưu hồ sơ';

  @override
  String get linkedMember => 'Hồ sơ gia phả đã liên kết';

  @override
  String get myClan => 'Gia tộc của tôi';

  @override
  String get clanInUse => 'Gia tộc đang sử dụng';

  @override
  String get switchClan => 'Chuyển đổi gia tộc';

  @override
  String get management => 'Quản lý';

  @override
  String get manageClan => 'Quản lý gia tộc';

  @override
  String get application => 'Ứng dụng';

  @override
  String get securityAndPrivacy => 'Bảo mật và quyền riêng tư';

  @override
  String get helpSupport => 'Trợ giúp và hỗ trợ';

  @override
  String get aboutApp => 'Giới thiệu ứng dụng';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get signOutTitle => 'Đăng xuất tài khoản?';

  @override
  String signOutBody(String clan) {
    return 'Bạn sẽ cần đăng nhập lại để tiếp tục truy cập cây gia phả và kỷ vật của $clan.';
  }

  @override
  String get appearance => 'Giao diện';

  @override
  String get displayMode => 'Chế độ hiển thị';

  @override
  String get followSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get textSize => 'Cỡ chữ';

  @override
  String get textSizeNormal => 'Mặc định';

  @override
  String get textSizeLarge => 'Lớn';

  @override
  String get textSizeExtraLarge => 'Rất lớn';

  @override
  String get calendarAndNotices => 'Lịch và thông báo';

  @override
  String get showLunar => 'Hiển thị âm lịch';

  @override
  String get remindAnniversary => 'Nhắc ngày giỗ';

  @override
  String get remindBirthday => 'Nhắc sinh nhật';

  @override
  String get remindEvent => 'Nhắc sự kiện gia tộc';

  @override
  String get activityNotice => 'Thông báo hoạt động';

  @override
  String get data => 'Dữ liệu';

  @override
  String get syncData => 'Đồng bộ dữ liệu';

  @override
  String get syncNow => 'Đồng bộ ngay';

  @override
  String get lastSync => 'Đồng bộ gần nhất';

  @override
  String get neverSynced => 'Chưa đồng bộ';

  @override
  String get manageCache => 'Quản lý bộ nhớ đệm';

  @override
  String get information => 'Thông tin';

  @override
  String get appVersion => 'Phiên bản ứng dụng';

  @override
  String get sendFeedback => 'Gửi phản hồi';

  @override
  String get feedbackLabel => 'Góp ý của bạn';

  @override
  String get feedbackHint => 'Điều bạn thích hoặc muốn cải thiện';

  @override
  String get feedbackSubmit => 'Gửi góp ý';

  @override
  String get accountSecurity => 'Bảo mật tài khoản';

  @override
  String get changePassword => 'Thay đổi mật khẩu';

  @override
  String get changePasswordBody =>
      'Cập nhật định kỳ để bảo vệ tài khoản cá nhân';

  @override
  String get twoStep => 'Xác thực hai bước';

  @override
  String get twoStepBody => 'Yêu cầu mã OTP khi đăng nhập trên thiết bị mới';

  @override
  String get biometric => 'Khóa bằng sinh trắc học';

  @override
  String get biometricBody => 'Dùng Face ID hoặc vân tay khi mở ứng dụng';

  @override
  String get signedInDevices => 'Thiết bị đăng nhập';

  @override
  String signedInDevicesBody(int count) {
    return '$count thiết bị đang hoạt động';
  }

  @override
  String get showBirthday => 'Hiển thị ngày sinh';

  @override
  String get showBirthdayBody => 'Cho phép thành viên trong họ xem ngày sinh';

  @override
  String get showContact => 'Hiển thị thông tin liên hệ';

  @override
  String get showContactBody => 'Hiển thị số điện thoại và email trên hồ sơ';

  @override
  String get showAddress => 'Hiển thị địa chỉ';

  @override
  String get showAddressBody => 'Hiển thị nơi ở hiện tại với người cùng chi họ';

  @override
  String get profileVisibility => 'Phạm vi hiển thị hồ sơ';

  @override
  String get profileVisibilityBody => 'Kiểm soát ai có thể xem trang cá nhân';

  @override
  String get withinClan => 'Trong gia tộc';

  @override
  String get personalData => 'Dữ liệu cá nhân';

  @override
  String get downloadMyData => 'Tải xuống dữ liệu của tôi';

  @override
  String get manageDataAccess => 'Quản lý quyền truy cập dữ liệu';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountBody =>
      'Xóa tài khoản sẽ gỡ bỏ thông tin đăng nhập và quyền truy cập cá nhân của bạn. Hồ sơ gia phả lịch sử được gia tộc lưu giữ hợp pháp vẫn được bảo toàn trong cây gia phả dòng họ.';

  @override
  String get requestDeleteAccount => 'Yêu cầu xóa tài khoản';

  @override
  String get securityChangeTitle => 'Xác nhận thay đổi bảo mật';

  @override
  String get securityChangeBody =>
      'Thay đổi này ảnh hưởng đến cách bạn đăng nhập và mở ứng dụng.';

  @override
  String get pickSolarDate => 'Chọn ngày dương lịch';
}
