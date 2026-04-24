import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'AIzaSyAHZJGiIyenPJob76rPmFcknegEkPt4PRY',
      appId: '1:1070982574252:web:7bedbc347924f3b52baf09',
      messagingSenderId: '1070982574252',
      projectId: 'crud-ops-87726',
      authDomain: 'crud-ops-87726.firebaseapp.com',
      storageBucket: 'crud-ops-87726.firebasestorage.app',
    );
  }
}
