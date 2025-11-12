import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCO4wGlUFNgjIWXZDfg1lcDnMsDWWHFeus",
            authDomain: "proyectosublivisiong07.firebaseapp.com",
            projectId: "proyectosublivisiong07",
            storageBucket: "proyectosublivisiong07.firebasestorage.app",
            messagingSenderId: "918111149483",
            appId: "1:918111149483:web:65909c0aa7eef0d64bc6ee",
            measurementId: "G-CMTLTBP448"));
  } else {
    await Firebase.initializeApp();
  }
}
