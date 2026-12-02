import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/i18n/strings.g.dart';

extension AppErrorCodeMessage on AppErrorCode {
  String localizedMessage() {
    return switch (this) {
      AppErrorCode.userNameRequired => t.errors.userNameRequired,
      AppErrorCode.userEmailRequired => t.errors.userEmailRequired,
      AppErrorCode.userNotFound => t.errors.userNotFound,
      AppErrorCode.projectNameRequired => t.errors.projectNameRequired,
      AppErrorCode.projectNotFound => t.errors.projectNotFound,
      AppErrorCode.inspectionNotFound => t.errors.inspectionNotFound,
      AppErrorCode.invalidCatalogJson => t.errors.invalidCatalogJson,
      AppErrorCode.storageFailure => t.errors.storageFailure,
      AppErrorCode.inspectionNotCreated => t.errors.inspectionNotCreated,
      AppErrorCode.unkown => t.errors.unknown,
    };
  }
}

String resolveErrorMessage(Object error) {
  if (error is AppException) {
    return error.code.localizedMessage();
  }
  return t.errors.unknown;
}
