import 'package:domain/src/features/document/model/document.dart';
import 'package:domain/src/features/store/model/store.dart';
import 'package:domain/src/features/visit/model/visit.dart';

/// Контракт доменного уровня для жизненного цикла документа.
/// Только бизнес-операции, без инфраструктурных деталей.
abstract interface class DocumentProcessor<T extends Document> {
  /// Создает новый документ в статусе draft.
  Future<T> createDraft(StoreID storeId, VisitID visitId);

  /// Сохраняет документ как draft.
  Future<void> saveDraft(T document);

  /// Переводит документ в approved.
  Future<void> approve(DocumentID documentId);

  /// Удаляет документ (каскад зависимостей решается внутри реализации).
  Future<void> delete(DocumentID documentId);
}

/// Контракт доменного уровня для контента документа.
abstract interface class DocumentContentProcessor<T extends DocumentContent> {
  /// Добавляет новую позицию контента в документ.
  Future<void> addContent(DocumentID documentId, T content);

  /// Обновляет существующую позицию контента.
  Future<void> updateContent(DocumentID documentId, T content);

  /// Удаляет одну позицию контента (твой кейс "удалить позицию из заказа").
  Future<void> removeContent(DocumentID documentId, DocumentContentID contentId);

  /// Удаляет весь контент документа (например, очистка корзины).
  Future<void> removeAllContents(DocumentID documentId);
}
