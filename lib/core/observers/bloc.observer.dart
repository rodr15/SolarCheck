import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

@lazySingleton
class AppBlocObserver extends BlocObserver {
  AppBlocObserver(this._logger);

  final Logger _logger;

  static const int _maxStateLength = 350;

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    if (!kDebugMode) return;
    _logger.t('🟢 Created: ${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    if (!kDebugMode) return;
    _logger.d('⚡ Event [${bloc.runtimeType}] ➡️ ${_format(event)}');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (!kDebugMode || bloc is Bloc) return;

    _logger.i(
      '🔄 Change [${bloc.runtimeType}]\n'
      '   🔸 Current: ${_format(change.currentState)}\n'
      '   🔹 Next:    ${_format(change.nextState)}',
    );
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    if (!kDebugMode) return;

    _logger.i(
      '⏭️ Transition [${bloc.runtimeType}]\n'
      '   💥 Event:   ${_format(transition.event)}\n'
      '   🔸 Current: ${_format(transition.currentState)}\n'
      '   🔹 Next:    ${_format(transition.nextState)}',
    );
  }

  @override
  void onError(
    BlocBase<dynamic> bloc,
    Object error,
    StackTrace stackTrace,
  ) {
    _logger.e(
      '🔴 Error [${bloc.runtimeType}]',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    super.onClose(bloc);
    if (!kDebugMode) return;
    _logger.t('🗑️ Closed: ${bloc.runtimeType}');
  }

  String _format(Object? value) {
    final text = value.toString();
    if (text.length <= _maxStateLength) return text;
    return '${text.substring(0, _maxStateLength)}… (${text.length} chars)';
  }
}
