import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Pertemuan4Page extends StatelessWidget {
  const Pertemuan4Page({super.key});

  void showToast() {
    Fluttertoast.showToast(
      msg: "Ini adalah Toast!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  void showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Apakah kamu yakin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ya'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PTM 4 - Toast & Alert Dialog')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: showToast,
              child: const Text('Tampilkan Toast'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => showAlertDialog(context),
              child: const Text('Tampilkan Alert Dialog'),
            ),
          ],
        ),
      ),
    );
  }
}