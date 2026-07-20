import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../firebase_options.dart';
import 'app.dart';

class ProovItBootstrap extends StatelessWidget {
  const ProovItBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProovItApp();
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  await dotenv.load(fileName: 'assets/env/.env');
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(await builder());
}
