import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDbY1-ReyyyOsrx_dHJo4sfT8ZJ_YKY9g8",
            authDomain: "nanda-rental-free-p-w2237v.firebaseapp.com",
            projectId: "nanda-rental-free-p-w2237v",
            storageBucket: "nanda-rental-free-p-w2237v.firebasestorage.app",
            messagingSenderId: "130366327037",
            appId: "1:130366327037:web:349f69223af850a5041694"));
  } else {
    await Firebase.initializeApp();
  }
}
