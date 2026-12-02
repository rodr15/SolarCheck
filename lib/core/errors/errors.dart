enum AppErrorCode {
  userNameRequired,
  userEmailRequired,
  userNotFound,
  projectNameRequired,
  projectNotFound,
  inspectionNotFound,
  inspectionNotCreated,
  invalidCatalogJson,
  storageFailure,
  unkown,
}

class AppException implements Exception {
  const AppException(this.code, {this.detail});

  final AppErrorCode code;
  final String? detail;

  @override
  String toString() =>
      'AppException($code${detail != null ? ': $detail' : ''})';
}
