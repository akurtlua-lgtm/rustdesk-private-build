import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show KeyEventResult;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hbb/common.dart' show SessionID;
import 'package:flutter_hbb/models/input_model.dart';
import 'package:flutter_hbb/models/input_modifier_utils.dart';
import 'package:flutter_hbb/models/model.dart';
import 'package:uuid/uuid.dart';

class _Session extends Fake implements FFI {
  @override
  final SessionID sessionId = const Uuid().v4obj();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('native replay releases both held Alt keys', () {
    final session = _Session();
    final input = InputModel(WeakReference(session));
    for (final (physical, logical) in [
      (PhysicalKeyboardKey.altLeft, LogicalKeyboardKey.altLeft),
      (PhysicalKeyboardKey.altRight, LogicalKeyboardKey.altRight),
    ]) {
      input.handleKeyDownEventModifiers(KeyDownEvent(
          physicalKey: physical,
          logicalKey: logical,
          timeStamp: Duration.zero));
    }
    final released = <LogicalKeyboardKey>[];
    input.toReleaseKeys.release((event) {
      expect(event, isA<KeyUpEvent>());
      released.add(event.logicalKey);
      return KeyEventResult.handled;
    });
    expect(
      released,
      unorderedEquals(
          [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.altRight]),
    );
  });

  test('iOS requests a numeric keypad only for Windows peers', () {
    expect(iosLockModes(1, 2, capsLock: false, windowsPeer: true), 1 << 2);
    expect(iosLockModes(1, 2, capsLock: true, windowsPeer: true),
        (1 << 1) | (1 << 2));
    expect(iosLockModes(1, 2, capsLock: false, windowsPeer: false), 0);
    expect(iosLockModes(1, 2, capsLock: true, windowsPeer: false), 1 << 1);
  });
}
