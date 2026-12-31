import 'dart:async';
import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/anonymous.dart';

import 'src/auth/smtp_email_config.dart';
import 'src/demo/demo_crew.dart';
import 'src/generated/serverpod.dart';
import 'src/hub/hub.dart';
import 'src/web/routes/app_config_route.dart';

/// The starting point of the HeyCrew hub.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      // In development the codes are printed in the console.
      emailSignIn(pod, appName: 'HeyCrew'),
      // Judges can try the demo crew without an account.
      const AnonymousIdpConfig(),
    ],
  );

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under /.
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        // If building the Flutter app with WASM, set the below parameter to
        // true and add the --wasm flag to the flutter build command.
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Start the server.
  await pod.start();

  await pod.withSession(Hub.everyoneOffline);

  // Forget the demo crews of visitors who left. A plain timer, because not every plan of Serverpod Cloud runs
  // future calls: there the hub would stop right here.
  Future<void> cleanUp() async {
    try {
      await pod.withSession(DemoCrew.cleanUp);
    } catch (e) {
      stderr.writeln('Could not remove old demo crews: $e');
    }
  }

  await cleanUp();
  Timer.periodic(const Duration(days: 1), (_) => cleanUp());
}
