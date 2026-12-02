import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/data/models/section.model.dart';

abstract interface class CatalogLocalDataSource {
  Future<List<SectionModel>> getCatalogSections();
}

@LazySingleton(as: CatalogLocalDataSource)
class CatalogLocalDataSourceImpl implements CatalogLocalDataSource {
  const CatalogLocalDataSourceImpl(this._assetBundle);

  final AssetBundle _assetBundle;

  static const _catalogAssetPath = 'assets/catalog.json';

  @override
  Future<List<SectionModel>> getCatalogSections() async {
    final jsonString = await _assetBundle.loadString(_catalogAssetPath);
    final decoded = json.decode(jsonString) as List<dynamic>;

    return decoded
        .map((item) => SectionModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
