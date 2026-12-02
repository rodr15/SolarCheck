import 'package:solar_check/features/projects/domain/entities/section.entity.dart';

abstract class CatalogRepository {
  Future<List<Section>> getCatalog();
}
