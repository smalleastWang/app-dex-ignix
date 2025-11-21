/// 二维码状态枚举
enum QrStatus {
  waitingScan,      // 0 - 待扫码
  scannedWaiting,   // 1 - 已扫码待确认
  confirmed,        // 2 - 已确认
  rejected,         // 3 - 已拒绝
  expired,          // 4 - 过期
  unknown;          // 其他未知状态
  static QrStatus fromInt(int status) {
    switch (status) {
      case 0:
        return QrStatus.waitingScan;
      case 1:
        return QrStatus.scannedWaiting;
      case 2:
        return QrStatus.confirmed;
      case 3:
        return QrStatus.rejected;
      case 4:
        return QrStatus.expired;
      default:
        return QrStatus.unknown;
    }
  }
  /// 是否需要轮询
  bool get shouldPoll {
    return this == QrStatus.scannedWaiting;
  }
}