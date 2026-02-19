import 'package:firebase_core/firebase_core.dart' as firebase_core;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance ??= FirebaseService._();

  FirebaseService._();

  firebase_core.FirebaseApp? _app;
  firebase_auth.FirebaseAuth? _auth;
  FirebaseFirestore? _firestore;
  FirebaseMessaging? _messaging;
  FirebaseAnalytics? _analytics;
  FirebaseRemoteConfig? _remoteConfig;

  firebase_core.FirebaseApp get app => _app!;
  firebase_auth.FirebaseAuth get auth => _auth!;
  FirebaseFirestore get firestore => _firestore!;
  FirebaseMessaging get messaging => _messaging!;
  FirebaseAnalytics get analytics => _analytics!;
  FirebaseRemoteConfig get remoteConfig => _remoteConfig!;

  Future<void> initialize({required String firebaseConfigJson}) async {
    _app = await firebase_core.Firebase.initializeApp(
      options: FirebaseOptions.fromMap(
        _parseFirebaseConfig(firebaseConfigJson),
      ),
    );
    _auth = firebase_auth.FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    _messaging = FirebaseMessaging.instance;
    _analytics = FirebaseAnalytics.instance;
    _remoteConfig = FirebaseRemoteConfig.instance;

    await _configureRemoteConfig();
    await _configureFirestore();
    await _requestMessagingPermission();
  }

  Map<String, dynamic> _parseFirebaseConfig(String configJson) {
    // Parse the Firebase config JSON string into FirebaseOptions
    // This would typically be done by Firebase themselves, but we provide a simplified version
    return {
      'apiKey': 'YOUR_API_KEY',
      'appId': 'YOUR_APP_ID',
      'messagingSenderId': 'YOUR_SENDER_ID',
      'projectId': 'YOUR_PROJECT_ID',
      'authDomain': 'YOUR_PROJECT.firebaseapp.com',
      'storageBucket': 'YOUR_PROJECT.appspot.com',
      'databaseURL': 'https://YOUR_PROJECT.firebaseio.com',
    };
  }

  Future<void> _configureRemoteConfig() async {
    await _remoteConfig!.setDefaults({
      'app_version': '1.0.0',
      'maintenance_mode': false,
    });
    await _remoteConfig!.fetchAndActivate();
  }

  Future<void> _configureFirestore() async {
    _firestore!.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  Future<void> _requestMessagingPermission() async {
    final settings = await _messaging!.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      final token = await _messaging!.getToken();
      // Save token to user document if needed
    }
  }

  bool get isInitialized => _app != null;
}
