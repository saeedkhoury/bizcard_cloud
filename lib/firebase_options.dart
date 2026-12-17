// Firebase configuration for the BizCard Cloud app (same project as the notes lab).
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Firebase is not configured for $defaultTargetPlatform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyANJbCYxUEdjiTuPmLd1z3rKqqKPD7UAvQ',
    appId: '1:859125504137:web:93952edbbeff2930218e58',
    messagingSenderId: '859125504137',
    projectId: 'notes-cloud-saeed-3841',
    authDomain: 'notes-cloud-saeed-3841.firebaseapp.com',
    storageBucket: 'notes-cloud-saeed-3841.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDO3VpD7BhGhEgKoc7l6TX46G8Dus1whFY',
    appId: '1:859125504137:android:e2049bd6e13e4f2e218e58',
    messagingSenderId: '859125504137',
    projectId: 'notes-cloud-saeed-3841',
    storageBucket: 'notes-cloud-saeed-3841.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB_unv25iUfCwDTFtxSTtROiOdLLXQ26nM',
    appId: '1:859125504137:ios:128ec0ad8d80bb1e218e58',
    messagingSenderId: '859125504137',
    projectId: 'notes-cloud-saeed-3841',
    storageBucket: 'notes-cloud-saeed-3841.firebasestorage.app',
    iosBundleId: 'com.example.bizcardCloud',
  );
}
