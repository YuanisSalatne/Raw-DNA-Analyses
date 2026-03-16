class DnaFileInfo {
  final String fileName;
  final int fileSize;
  final String detectedFormat;
  final int totalSnpsParsed;
  final int healthMarkersFound;
  final DateTime analysisDate;

  const DnaFileInfo({
    required this.fileName,
    required this.fileSize,
    required this.detectedFormat,
    required this.totalSnpsParsed,
    required this.healthMarkersFound,
    required this.analysisDate,
  });

  String get fileSizeFormatted {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
