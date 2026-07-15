// File generated manually from google-services.json
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'FirebaseOptions have not been configured for iOS/macOS.',
        );
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        throw UnsupportedError(
          'FirebaseOptions have not been configured for Windows/Linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBBkeXUi4AVQYenneexoryUx9ZDr8I4zjY',
    appId: '1:653799991162:android:91c85237b33f4df3ac18c3',
    messagingSenderId: '653799991162',
    projectId: 'ietsc-14d95',
    storageBucket: 'ietsc-14d95.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDYrjVq9OZUTx7rV9qYmdHWBkgjZ2Yrxro',
    appId: '1:653799991162:web:4116ef741ac1c90eac18c3',
    messagingSenderId: '653799991162',
    projectId: 'ietsc-14d95',
    authDomain: 'ietsc-14d95.firebaseapp.com',
    storageBucket: 'ietsc-14d95.firebasestorage.app',
    measurementId: 'G-ZN9PTNC5JX',
  );

}