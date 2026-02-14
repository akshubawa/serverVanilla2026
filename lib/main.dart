import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:servervanilla2026/config/constants/firebase_options.dart';
import 'package:servervanilla2026/l10n/app_localizations.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'dart:html' as html;

final localeProvider = StateProvider<Locale>((ref) => const Locale('en'));

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  final host = html.window.location.host;
  if (host.contains('localhost')) {
    await dotenv.load();
  }
  await SharedPrefs().init();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final router = await buildRouterConfig();

  runApp(ProviderScope(child: MyApp(routes: router)));
}

class MyApp extends ConsumerStatefulWidget {
  final GoRouter routes;

  const MyApp({super.key, required this.routes});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final locale = await ref.read(getLanguageProvider.future);
    ref.read(localeProvider.notifier).state = locale;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Server Vanilla 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      locale: ref.watch(localeProvider),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('hi')],
      routerConfig: widget.routes,
    );
  }
}

Future<void> copyCollectionDocument({
  required String sourceCollection,
  required String targetCollection,
  required String docId,
  String? newDocId,
}) async {
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    DocumentSnapshot sourceDoc = await firestore
        .collection(sourceCollection)
        .doc(docId)
        .get();

    if (!sourceDoc.exists) {
      print("Document does not exist in the source collection.");
      return;
    }

    Map<String, dynamic> data = sourceDoc.data() as Map<String, dynamic>;

    String targetDocId = newDocId ?? docId;
    await firestore.collection(targetCollection).doc(targetDocId).set(data);

    print("Document copied successfully!");
  } catch (e) {
    print("Error copying document: $e");
  }
}
