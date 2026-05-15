import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/security_service.dart';

class SecurityScreen extends StatefulWidget {
  final Widget child;
  const SecurityScreen({super.key, required this.child});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _checking = true;
  bool _passed = false;
  String _status = 'جاري التحقق من سلامة التطبيق...';

  @override
  void initState() {
    super.initState();
    _runCheck();
  }

  Future<void> _runCheck() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final result = await SecurityService.fullCheck();

    if (!mounted) return;

    if (result.passed) {
      setState(() {
        _checking = false;
        _passed = true;
      });
    } else {
      setState(() {
        _checking = false;
        _passed = false;
        _status = result.signatureValid
            ? '❌ Package name غير صحيح'
            : '❌ التوقيع غير صحيح — تم اكتشاف تعديل';
      });
      // إغلاق بعد 3 ثواني
      Future.delayed(const Duration(seconds: 3), () {
        SystemNavigator.pop();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.green),
              SizedBox(height: 20),
              Text('جاري التحقق...', style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      );
    }

    if (!_passed) {
      return Scaffold(
        backgroundColor: Colors.red.shade900,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.security, color: Colors.white, size: 80),
              const SizedBox(height: 20),
              Text(_status,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  textAlign: TextAlign.center),
              const SizedBox(height: 10),
              const Text('سيتم إغلاق التطبيق...',
                  style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      );
    }

    return widget.child;
  }
}
