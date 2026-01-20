// lib/firebase_options.dart
// This is a placeholder. You need to generate this file using flutterfire configure.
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
        return macos;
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

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDwrkIZ0_rZRANuVureTiS0EU90ZeYFMoY',
    appId: '1:653037413028:android:3a6065c1466927b2dffc31',
    messagingSenderId: '653037413028',
    projectId: 'anchor-20f9d',
    storageBucket: 'anchor-20f9d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyB36b3oAoSPb9DikzSbxV9ktI6GAD8VA5M',
    appId: '1:653037413028:ios:401d1809a575dd23dffc31',
    messagingSenderId: '653037413028',
    projectId: 'anchor-20f9d',
    storageBucket: 'anchor-20f9d.firebasestorage.app',
    androidClientId: '653037413028-1dst8eigs9qmr22e48pctiumil4tjpq4.apps.googleusercontent.com',
    iosClientId: '653037413028-a724gcrmbm5k9hvt296h4eurmmtm7gcr.apps.googleusercontent.com',
    iosBundleId: 'com.example.pod',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyB36b3oAoSPb9DikzSbxV9ktI6GAD8VA5M',
    appId: '1:653037413028:ios:401d1809a575dd23dffc31',
    messagingSenderId: '653037413028',
    projectId: 'anchor-20f9d',
    storageBucket: 'anchor-20f9d.firebasestorage.app',
    androidClientId: '653037413028-1dst8eigs9qmr22e48pctiumil4tjpq4.apps.googleusercontent.com',
    iosClientId: '653037413028-a724gcrmbm5k9hvt296h4eurmmtm7gcr.apps.googleusercontent.com',
    iosBundleId: 'com.example.pod',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDt44yJwL9GLjKYblkwTOHS1huogUt5f-o',
    appId: '1:653037413028:web:334c9eea67c9981cdffc31',
    messagingSenderId: '653037413028',
    projectId: 'anchor-20f9d',
    authDomain: 'anchor-20f9d.firebaseapp.com',
    storageBucket: 'anchor-20f9d.firebasestorage.app',
    measurementId: 'G-BTMWQ3Y2RN',
  );

}