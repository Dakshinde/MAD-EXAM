import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    throw UnsupportedError(
      'DefaultFirebaseOptions are only configured for web in this project.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC5JmooX8VQpF36pAaCkf5xwYTsdrzof74',
    appId: '1:902367519191:web:902367519191',
    messagingSenderId: '902367519191',
    projectId: 'mad-exam-9e34f',
    authDomain: 'mad-exam-9e34f.firebaseapp.com',
    storageBucket: 'mad-exam-9e34f.firebasestorage.app',
  );
}
