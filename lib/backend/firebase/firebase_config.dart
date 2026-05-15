import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAVNcpHYWb9UEofcnW0FXTu3184MFiv8ZQ",
            authDomain: "tallerlaunion-cc92a.firebaseapp.com",
            projectId: "tallerlaunion-cc92a",
            storageBucket: "tallerlaunion-cc92a.firebasestorage.app",
            messagingSenderId: "939263604705",
            appId: "1:939263604705:web:f2342539231614f4bc04a0",
            measurementId: "G-1F9R1S7G9S"));
  } else {
    await Firebase.initializeApp();
  }
}
