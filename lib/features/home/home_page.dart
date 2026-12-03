import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../data/senal_repository.dart';
import '../../data/senal_vial.dart';
import '../qr_scanner/qr_scanner_page.dart';
import '../senaleticas/create_senal_page.dart';
import '../senaleticas/senal_detail_page.dart';
import '../senaleticas/senal_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.user});
  final User user;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SenalRepository _repository = SenalRepository();

  Future<void> _openScanner() async {
    final signal = await Navigator.push<SenalVial>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            QrScannerPage(uid: widget.user.uid, repository: _repository),
      ),
    );
    if (!mounted || signal == null) return;
    await _openDetail(signal);
  }

  Future<void> _openDetail(SenalVial signal) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => SenalDetailPage(
          signal: signal,
          user: widget.user,
          repository: _repository,
        ),
      ),
    );
  }

  Future<void> _createSignal() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CreateSenalPage(uid: widget.user.uid, repository: _repository),
      ),
    );
  }

  Future<void> _signOut() => FirebaseAuth.instance.signOut();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Señal Vial'),
        actions: [
          IconButton(
            tooltip: 'Escanear QR',
            onPressed: _openScanner,
            icon: const Icon(Icons.qr_code_scanner),
          ),
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: _signOut,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SenalListPage(
        uid: widget.user.uid,
        repository: _repository,
        onOpen: _openDetail,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createSignal,
        icon: const Icon(Icons.add),
        label: const Text('Nueva señal'),
      ),
    );
  }
}
