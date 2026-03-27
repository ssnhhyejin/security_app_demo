import 'dart:io';
import 'package:flutter/material.dart';

void main() => runApp(const MacCleanerApp());

class MacCleanerApp extends StatelessWidget {
  const MacCleanerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Mac 구라제거기 v1.0')),
        body: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // 작성하신 스캔 로직들
  void scanSecurityFiles() {
    final directory = Directory('/Library/LaunchAgents');
    if (directory.existsSync()) {
      var files = directory.listSync();
      for (var file in files) {
        if (file.path.contains('nprotect') || file.path.contains('anyverify')) {
          print('발견: ${file.path}');
        }
      }
    } else {
      print('경로를 찾을 수 없음 (윈도우라서 당연합니다!)');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          print('스캔 시작...');
          scanSecurityFiles(); // 버튼 누르면 실행되게 연결
        },
        child: const Text('시스템 스캔 시작'),
      ),
    );
  }
}