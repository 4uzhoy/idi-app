//ignore_for_file: constant_identifier_names
enum DocumentStatus {
  /// Локальный черновой статус для документов, которые еще не отправлялись.
  draft,

  /// Локальный статус подтвержденного документа до фактической отправки.
  approved,

  /// Локальный статус, означающий ошибку предыдущей отправки.
  errorOnSend,

  /// Локальный статус документа, ожидающего отправку в очереди.
  inQueueForUpload,

  /// Серверный статус: документ принят и находится в обработке.
  PENDING,

  /// Серверный статус: документ успешно синхронизирован.
  SYNCED,

  /// Серверный статус: при серверной обработке произошла ошибка.
  ERROR;

  /// Преобразует строковый серверный код в enum-значение.
  static DocumentStatus fromServer(String value) {
    switch (value) {
      case 'PENDING':
        return DocumentStatus.PENDING;
      case 'SYNCED':
        return DocumentStatus.SYNCED;
      case 'ERROR':
        return DocumentStatus.ERROR;
      default:
        throw ArgumentError.value(value, 'value', 'Unknown server document status');
    }
  }

  /// Временный совместимый алиас для уже существующих вызовов.
  static DocumentStatus fromJson(String json) => fromServer(json);

  /// Возвращает `true`, если статус используется только локально.
  bool get isLocal =>
      this == DocumentStatus.draft ||
      this == DocumentStatus.approved ||
      this == DocumentStatus.errorOnSend ||
      this == DocumentStatus.inQueueForUpload;

  /// Возвращает код статуса для API; для локальных статусов вернет `null`.
  String? get serverValue {
    switch (this) {
      case DocumentStatus.PENDING:
        return 'PENDING';
      case DocumentStatus.SYNCED:
        return 'SYNCED';
      case DocumentStatus.ERROR:
        return 'ERROR';
      case DocumentStatus.draft:
      case DocumentStatus.approved:
      case DocumentStatus.errorOnSend:
      case DocumentStatus.inQueueForUpload:
        return null;
    }
  }
}
