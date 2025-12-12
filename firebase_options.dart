import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;


class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
            'you can reconfigure this by running the FlutterFire CLI again.',
      );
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

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCwq8Z3sZU0bZwgRc2uFFeTS50VczzR8_8',
    appId: '1:395606154250:android:96f3a236dfb873264f13f3',
    messagingSenderId: '395606154250',
    projectId: 'coffee-spark-ai-barista-d227f',
    storageBucket: 'coffee-spark-ai-barista-d227f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAtztxiLmaj39udYFHY5ZKEJT-f6wZeE7g',
    appId: '1:395606154250:ios:de26e946ed1455d84f13f3',
    messagingSenderId: '395606154250',
    projectId: 'coffee-spark-ai-barista-d227f',
    storageBucket: 'coffee-spark-ai-barista-d227f.firebasestorage.app',
    iosBundleId: 'com.example.personnalitytest',
  );

}