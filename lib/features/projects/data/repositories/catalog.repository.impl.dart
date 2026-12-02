import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/data/datasources/local/catalog.local.datasource.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/domain/repositories/catalog.repository.dart';

@LazySingleton(as: CatalogRepository)
class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this._localDataSource);

  final CatalogLocalDataSource _localDataSource;

  @override
  Future<List<Section>> getCatalog() async {
    try {
      final models = await _localDataSource.getCatalogSections();
      return models.map((model) => model.toEntity()).toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(
        AppErrorCode.storageFailure,
        detail: e.toString(),
      );
    }
  }
}
