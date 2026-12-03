import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../data/senal_repository.dart';
import '../../data/senal_vial.dart';

class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key, required this.uid, required this.repository});

  final String uid;
  final SenalRepository repository;

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    detectionSpeed: DetectionSpeed.normal,
    detectionTimeoutMs: 700,
  );

  bool _handlingCode = false;
  String? _message;
  Timer? _messageTimer;

  @override
  void dispose() {
    _messageTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handlingCode) return;

    String? rawValue;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.trim().isNotEmpty) {
        rawValue = value.trim();
        break;
      }
    }
    if (rawValue == null) return;

    _handlingCode = true;
    try {
      final signal = await widget.repository.findByQr(widget.uid, rawValue);
      if (!mounted) return;
      if (signal != null) {
        Navigator.pop<SenalVial>(context, signal);
        return;
      }
      _showMessage(
        'No encontramos una señalética con ese QR. Intenta otra vez.',
      );
    } catch (_) {
      if (mounted) {
        _showMessage('No se pudo consultar Firestore. Revisa tu conexión.');
      }
    } finally {
      _handlingCode = false;
    }
  }

  void _showMessage(String message) {
    setState(() => _message = message);
    _messageTimer?.cancel();
    _messageTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _message = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear señalética')),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(controller: _controller, onDetect: _onDetect),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xFFF2A541), width: 4),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: Card(
              color: Colors.white.withValues(alpha: 0.94),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  _message ?? 'Centra el código QR dentro del recuadro.',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
