enum ExportFormat { pdf, png, jpg }

enum PaperSize { a4, a3, a2 }

/// Các lựa chọn khi xuất gia phả.
class ExportOptions {
  const ExportOptions({
    this.format = ExportFormat.pdf,
    this.branch = 0,
    this.paper = PaperSize.a4,
    this.landscape = false,
    this.traditional = true,
    this.showPhotos = true,
    this.showYears = true,
    this.hidePrivate = true,
  });

  final ExportFormat format;

  /// Chỉ xuất một chi, 0 là toàn bộ gia tộc.
  final int branch;
  final PaperSize paper;

  /// Giấy ngang.
  final bool landscape;

  /// Có khung viền vàng đồng, false là kiểu tối giản.
  final bool traditional;
  final bool showPhotos;
  final bool showYears;

  /// Không in năm sinh của người còn sống.
  final bool hidePrivate;

  ExportOptions copyWith({
    ExportFormat? format,
    int? branch,
    PaperSize? paper,
    bool? landscape,
    bool? traditional,
    bool? showPhotos,
    bool? showYears,
    bool? hidePrivate,
  }) => ExportOptions(
    format: format ?? this.format,
    branch: branch ?? this.branch,
    paper: paper ?? this.paper,
    landscape: landscape ?? this.landscape,
    traditional: traditional ?? this.traditional,
    showPhotos: showPhotos ?? this.showPhotos,
    showYears: showYears ?? this.showYears,
    hidePrivate: hidePrivate ?? this.hidePrivate,
  );
}
