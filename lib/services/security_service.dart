import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class SecurityService {
  // ✅ هتحط هنا الـ SHA1 الصح بتاع التوقيع بتاعك
  static const String EXPECTED_SIGNATURE = "YOUR_SIGNATURE_SHA1_HERE";
  static const String EXPECTED_PACKAGE = "com.alaa.securetest";

  static const _channel = MethodChannel('com.alaa.securetest/security');

  // التحقق من الـ signature
  static Future<bool> verifySignature() async {
    try {
      final String signature = await _channel.invokeMethod('getSignature');
      final hash = sha1.convert(base64.decode(signature)).toString();
      return hash == EXPECTED_SIGNATURE;
    } catch (e) {
      return false;
    }
  }

  // التحقق من الـ package name
  static Future<bool> verifyPackage() async {
    try {
      final String package = await _channel.invokeMethod('getPackageName');
      return package == EXPECTED_PACKAGE;
    } catch (e) {
      return false;
    }
  }

  // التحقق من الـ installer (مش unknown sources)
  static Future<bool> verifyInstaller() async {
    try {
      final String installer = await _channel.invokeMethod('getInstaller');
      // قبول: adb, Play Store, أو null (debug)
      return installer.isEmpty ||
          installer.contains('adb') ||
          installer.contains('com.android.packageinstaller');
    } catch (e) {
      return true; // debug mode
    }
  }

  // الفحص الكامل
  static Future<SecurityResult> fullCheck() async {
    final sigOk = await verifySignature();
    final pkgOk = await verifyPackage();
    return SecurityResult(
      signatureValid: sigOk,
      packageValid: pkgOk,
      passed: sigOk && pkgOk,
    );
  }
}

class SecurityResult {
  final bool signatureValid;
  final bool packageValid;
  final bool passed;

  SecurityResult({
    required this.signatureValid,
    required this.packageValid,
    required this.passed,
  });
}
