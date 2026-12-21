import 'dart:io' show Platform;

import 'package:flutter/services.dart';
import 'package:flutter_hbb/common.dart' show listenUniLinks, urlLinkToCmdArgs;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a malformed incoming link stays out of the error log', () async {
    const sample = 'rustdesk://demo:invalid/connect?label=sample-label';
    const channel = EventChannel('uni_links/events');
    final messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(onListen: (_, events) => events.success(sample)),
    );
    addTearDown(() => messenger.setMockStreamHandler(channel, null));

    await expectLater(
      () async {
        final subscription = listenUniLinks()!;
        await Future<void>.delayed(Duration.zero);
        await subscription.cancel();
      },
      prints(
        allOf(contains('FormatException'), isNot(contains('sample-label'))),
      ),
    );
  }, skip: Platform.isLinux);

  test('request-approval links preserve their connection type', () {
    for (final type in [
      'connect',
      'play',
      'file-transfer',
      'view-camera',
      'port-forward',
      'rdp',
      'terminal',
      'terminal-admin',
    ]) {
      expect(
        urlLinkToCmdArgs(
            Uri.parse('rustdesk://$type/123456789?request-approval=true')),
        ['--$type', '123456789', '--request-approval'],
      );
    }
    expect(
      urlLinkToCmdArgs(Uri.parse('rustdesk://123456789?request-approval=true')),
      ['--connect', '123456789', '--request-approval'],
    );
  });

  test('omitted and empty passwords retain automatic login', () {
    expect(urlLinkToCmdArgs(Uri.parse('rustdesk://123456789')),
        ['--connect', '123456789']);
    for (final query in ['password=', 'password=&request-approval=false']) {
      expect(urlLinkToCmdArgs(Uri.parse('rustdesk://123456789?$query')),
          ['--connect', '123456789', '--password', '']);
    }
  });

  test('request-approval ignores an explicit password in either order', () {
    for (final query in [
      'password=provided&request-approval=true',
      'request-approval=true&password=provided',
    ]) {
      expect(urlLinkToCmdArgs(Uri.parse('rustdesk://123456789?$query')),
          ['--connect', '123456789', '--request-approval']);
    }
  });
}
