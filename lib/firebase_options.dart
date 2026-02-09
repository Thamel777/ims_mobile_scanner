// File generated manually based on ims-web Firebase configuration
// Project: ims-cross-app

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
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBog9IXvOZUucLzEK2pIThOLbzbY1JjTwA',
    appId: '1:769332407701:web:f61e3f00d4098bc2dc9a9c',
    messagingSenderId: '769332407701',
    projectId: 'ims-cross-app',
    authDomain: 'ims-cross-app.firebaseapp.com',
    databaseURL: 'https://ims-cross-app-default-rtdb.firebaseio.com',
    storageBucket: 'ims-cross-app.firebasestorage.app',
    measurementId: 'G-GQET7LG642',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBog9IXvOZUucLzEK2pIThOLbzbY1JjTwA',
    appId: '1:769332407701:android:your_android_app_id_here',
    messagingSenderId: '769332407701',
    projectId: 'ims-cross-app',
    databaseURL: 'https://ims-cross-app-default-rtdb.firebaseio.com',
    storageBucket: 'ims-cross-app.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBog9IXvOZUucLzEK2pIThOLbzbY1JjTwA',
    appId: '1:769332407701:ios:your_ios_app_id_here',
    messagingSenderId: '769332407701',
    projectId: 'ims-cross-app',
    databaseURL: 'https://ims-cross-app-default-rtdb.firebaseio.com',
    storageBucket: 'ims-cross-app.firebasestorage.app',
    iosBundleId: 'com.example.imsMobileScanner',
  );
}
