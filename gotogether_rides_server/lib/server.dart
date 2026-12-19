import 'dart:io';

import 'package:serverpod/serverpod.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

Future<void> run(List<String> args) async {
  final pod = Serverpod(args, Protocol(), Endpoints());
  pod.webServer.addRoute(FlutterRoute(Directory('web/app')));
  await pod.start();
}
