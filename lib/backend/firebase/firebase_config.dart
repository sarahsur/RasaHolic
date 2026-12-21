import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBkGOzbE-Mq0HSfP0uQqyAcHgzLK0lPHKs",
            authDomain: "rasa-holic-jsc72f.firebaseapp.com",
            projectId: "rasa-holic-jsc72f",
            storageBucket: "rasa-holic-jsc72f.firebasestorage.app",
            messagingSenderId: "821303451334",
            appId: "1:821303451334:web:dabdb6cc66c94b83e1c1c7"));
  } else {
    await Firebase.initializeApp();
  }
}
