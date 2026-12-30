import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:heycrew_client/heycrew_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The line to the hub. A new one is made when you pick another hub.
Client get client => _client!;
Client? _client;

const _saved = 'hub';

/// Your own hub, if you picked one in the app. Without it the app uses the one it was built for: the address in
/// `--dart-define=SERVER_URL`, or the one in assets/config.json. In a browser it's always the hub that sent the page.
Future<String?> ownHub() async =>
    kIsWeb ? null : (await SharedPreferences.getInstance()).getString(_saved);

Future<void> connectToHub() async {
  final next =
      Client(
          await ownHub() ?? await getServerUrl(),
          disconnectStreamsOnLostInternetConnection: true,
        )
        ..connectivityMonitor = FlutterConnectivityMonitor()
        ..authSessionManager = FlutterAuthSessionManager();
  _client?.close();
  _client = next;
  try {
    await next.auth.initialize().timeout(const Duration(seconds: 6));
  } catch (_) {
    // No internet right now. What was saved still counts, and the app keeps trying.
  }
}

/// An empty address goes back to the hub the app was built for.
Future<void> useHub(String address) async {
  final prefs = await SharedPreferences.getInstance();
  final hub = hubAddress(address);
  if (hub == null) {
    await prefs.remove(_saved);
  } else {
    await prefs.setString(_saved, hub);
  }
  await connectToHub();
}

/// Turns what somebody types into an address, or null when it's empty. Your messages cross the internet, so
/// anything but this computer has to be https.
String? hubAddress(String typed) {
  var text = typed.trim();
  if (text.isEmpty) return null;
  if (!text.contains('://')) text = 'https://$text';
  final uri = Uri.tryParse(text);
  if (uri == null || uri.host.isEmpty) {
    throw const FormatException('That isn’t an address.');
  }
  final local = const {'localhost', '127.0.0.1', '10.0.2.2'}.contains(uri.host);
  if (uri.scheme != 'https' && !(uri.scheme == 'http' && local)) {
    throw const FormatException('The address has to start with https://');
  }
  return text.endsWith('/') ? text : '$text/';
}
