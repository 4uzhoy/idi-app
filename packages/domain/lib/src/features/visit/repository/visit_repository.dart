import 'package:domain/domain.dart';
import 'package:domain/src/features/visit/model/visit.dart';

abstract interface class VisitRepository implements Restorable<Visit>, Creatable<VisitDraft, Visit> {}
