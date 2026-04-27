import 'package:flutter/material.dart';

class Pertemuan6Page extends StatefulWidget {
  const Pertemuan6Page({super.key});

  @override
  State<Pertemuan6Page> createState() => _Pertemuan6PageState();
}

class _Pertemuan6PageState extends State<Pertemuan6Page> {
  bool checkboxDasar = false;
  bool setuju = false;
  bool notifikasi = true;
  bool? tristateValue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PTM 6 - CheckBox')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Checkbox Dasar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Row(
              children: [
                Checkbox(
                  value: checkboxDasar,
                  onChanged: (value) => setState(() => checkboxDasar = value!),
                ),
                Text(checkboxDasar ? 'Dicentang' : 'Tidak dicentang'),
              ],
            ),
            const Divider(),
            const Text('CheckboxListTile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            CheckboxListTile(
              title: const Text('Saya setuju dengan syarat & ketentuan'),
              value: setuju,
              onChanged: (value) => setState(() => setuju = value!),
            ),
            CheckboxListTile(
              title: const Text('Aktifkan notifikasi'),
              subtitle: const Text('Terima notifikasi dari aplikasi'),
              value: notifikasi,
              onChanged: (value) => setState(() => notifikasi = value!),
              secondary: const Icon(Icons.notifications),
            ),
            const Divider(),
            const Text('Tri-State Checkbox', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Row(
              children: [
                Checkbox(
                  tristate: true,
                  value: tristateValue,
                  onChanged: (value) => setState(() => tristateValue = value),
                ),
                Text('State: ${tristateValue == null ? "null (sebagian)" : tristateValue.toString()}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}