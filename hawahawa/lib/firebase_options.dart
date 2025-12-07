import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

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
        return macos;
      case TargetPlatform.windows:
        return windows;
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
    apiKey: 'AIzaSyBwrzecVEJiNDJsVaVPPNTyBXg7HxnMXxA',
    appId: '1:491525592414:web:5f8f8f8f8f8f8f8f',
    messagingSenderId: '491525592414',
    projectId: 'hawa-hawa-final',
    authDomain: 'hawa-hawa-final.firebaseapp.com',
    storageBucket: 'hawa-hawa-final.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBwrzecVEJiNDJsVaVPPNTyBXg7HxnMXxA',
    appId: '1:491525592414:android:ab55f6b05f7c5a29bbabcf',
    messagingSenderId: '491525592414',
    projectId: 'hawa-hawa-final',
    storageBucket: 'hawa-hawa-final.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBwrzecVEJiNDJsVaVPPNTyBXg7HxnMXxA',
    appId: '1:491525592414:ios:5f8f8f8f8f8f8f8f',
    messagingSenderId: '491525592414',
    projectId: 'hawa-hawa-final',
    storageBucket: 'hawa-hawa-final.firebasestorage.app',
    iosBundleId: 'com.example.hawahawa',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBwrzecVEJiNDJsVaVPPNTyBXg7HxnMXxA',
    appId: '1:491525592414:ios:5f8f8f8f8f8f8f8f',
    messagingSenderId: '491525592414',
    projectId: 'hawa-hawa-final',
    storageBucket: 'hawa-hawa-final.firebasestorage.app',
    iosBundleId: 'com.example.hawahawa',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBwrzecVEJiNDJsVaVPPNTyBXg7HxnMXxA',
    appId: '1:491525592414:windows:5f8f8f8f8f8f8f8f',
    messagingSenderId: '491525592414',
    projectId: 'hawa-hawa-final',
    storageBucket: 'hawa-hawa-final.firebasestorage.app',
  );
}
