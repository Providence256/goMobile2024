import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_mobile/common/services/storage.dart';

class Global {
  static late StorageService storageService;
  static Future init() async {
    WidgetsFlutterBinding.ensureInitialized();
    Platform.isAndroid
        ? await Firebase.initializeApp(
            options: const FirebaseOptions(
              apiKey: 'AIzaSyChySVAEqY8jV83VzVv_97GLt3G2DliqDw',
              appId: '1:269094461499:android:ec3df911e8b1f29eebbc1e',
              messagingSenderId: '269094461499',
              projectId: 'go-mobile-23cac',
              storageBucket: 'gs://go-mobile-23cac.appspot.com',
            ),
          )
        : Firebase.initializeApp();
    storageService = await StorageService().init();
  }
}
