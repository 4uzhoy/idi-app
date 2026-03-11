import 'package:domain/src/features/document/model/document_status.dart';

abstract class DocumentStatusHandler {
  const DocumentStatusHandler._();

  static const Set<DocumentStatus> _canApproveStatuses = {
    DocumentStatus.draft,
    DocumentStatus.errorOnSend,
    DocumentStatus.inQueueForUpload,
  };

  static const Set<DocumentStatus> _canDeleteStatuses = {
    DocumentStatus.draft,
    DocumentStatus.approved,
    DocumentStatus.ERROR,
    DocumentStatus.errorOnSend,
    DocumentStatus.inQueueForUpload,
  };

  static const Set<DocumentStatus> _canUploadStatuses = {
    DocumentStatus.approved,
    DocumentStatus.ERROR,
    DocumentStatus.errorOnSend,
    DocumentStatus.inQueueForUpload,
  };

  static const Set<DocumentStatus> _canEditStatuses = {
    DocumentStatus.draft,
    DocumentStatus.approved,
    DocumentStatus.ERROR,
    DocumentStatus.errorOnSend,
    DocumentStatus.inQueueForUpload,
  };

  /// Проверяет, доступно ли подтверждение для переданного статуса.
  static bool canApprove(DocumentStatus documentStatus) => _canApproveStatuses.contains(documentStatus);

  /// Проверяет, разрешено ли удаление документа в этом статусе.
  static bool canDelete(DocumentStatus documentStatus) => _canDeleteStatuses.contains(documentStatus);

  /// Проверяет, можно ли поставить документ на отправку.
  static bool canUpload(DocumentStatus documentStatus) => _canUploadStatuses.contains(documentStatus);

  /// Проверяет, допустимо ли редактирование в текущем статусе.
  static bool canEdit(DocumentStatus documentStatus) => _canEditStatuses.contains(documentStatus);
}
