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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for android - '
          'run flutterfire configure to add Android support.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDBDFdXzEMky8IcQohLrZRwj9C1q9jE0Wc',
    appId: '1:655383595542:web:c795ecb3c812fbd518c337',
    messagingSenderId: '655383595542',
    projectId: 'mobile-project-733a4',
    authDomain: 'mobile-project-733a4.firebaseapp.com',
    databaseURL: 'https://mobile-project-733a4-default-rtdb.firebaseio.com',
    storageBucket: 'mobile-project-733a4.firebasestorage.app',
  );
}
