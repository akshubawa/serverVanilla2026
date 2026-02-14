import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/constants/constant.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/appHome/home_page.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/appHome/section_home_page.dart';

class CheckAuthentication extends ConsumerStatefulWidget {
  const CheckAuthentication({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CheckAuthenticationState();
}

class _CheckAuthenticationState extends ConsumerState<CheckAuthentication> {
  bool showSections = true;
  @override
  void initState() {
    checkAuthentication();
    super.initState();
  }

  Future<void> checkAuthentication() async {
    // if (FirebaseAuth.instance.currentUser == null) {
    //   ref.read(signUpAnonymouslyProvider);
    //   showSections = await FirebaseSettings.checkSectionShow();

    // } else if (FirebaseAuth.instance.currentUser != null) {
    //   bool isAdmin = await ref.read(
    //       checkAdminUserProvider(userId: FirebaseAuth.instance.currentUser!.uid)
    //           .future);

    //   await ref.read(setIsAdminProvider(isAdmin: isAdmin).future);
    //   isHome = await ref.read(
    //     checkHomeUserProvider(userId: FirebaseAuth.instance.currentUser!.uid)
    //         .future,
    //   );
    // }
    if (FirebaseAuth.instance.currentUser == null) {
      await ref.read(signUpAnonymouslyProvider.future);
      showSections = await FirebaseSettings.checkSectionShow();
    } else if (FirebaseAuth.instance.currentUser!.isAnonymous) {
      showSections = await FirebaseSettings.checkSectionShow();
    } else if (FirebaseAuth.instance.currentUser != null) {
      bool isAdmin = await ref.read(
        checkAdminUserProvider(
          userId: FirebaseAuth.instance.currentUser!.uid,
        ).future,
      );

      await ref.read(setIsAdminProvider(isAdmin: isAdmin).future);

      showSections = await FirebaseSettings.checkSectionShow();

      // isHome = await ref.read(
      //   checkHomeUserProvider(userId: FirebaseAuth.instance.currentUser!.uid)
      //       .future,
      // );
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser == null && !showSections) {
      ref.read(clearUserProvider);
      ref.read(signUpAnonymouslyProvider);
      return const HomePage();
    } else if (FirebaseAuth.instance.currentUser == null && showSections) {
      ref.read(clearUserProvider);
      ref.read(signUpAnonymouslyProvider);
      return const SectionHomePage();
    } else if (FirebaseAuth.instance.currentUser!.isAnonymous &&
        !showSections) {
      return const HomePage();
    } else if (FirebaseAuth.instance.currentUser!.isAnonymous && showSections) {
      return const SectionHomePage();
    } else if (FirebaseAuth.instance.currentUser != null && showSections) {
      return const SectionHomePage();
    } else if (FirebaseAuth.instance.currentUser != null && !showSections) {
      return const HomePage();
    } else {
      return const SectionHomePage();
    }
  }
}
