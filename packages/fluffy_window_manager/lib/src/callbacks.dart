import 'package:flutter/foundation.dart';

/// Host observers can fail independently. Report the error through Flutter
/// and finish updating the stack or releasing the other surfaces.
void notifyHost(String operation, VoidCallback callback) {
  try {
    callback();
  } catch (error, stack) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stack,
        library: 'fluffy_window_manager',
        context: ErrorDescription('while $operation'),
      ),
    );
  }
}
