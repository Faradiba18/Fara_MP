import 'package:flutter/material.dart';

class Pertemuan5Page extends StatelessWidget {
  const Pertemuan5Page({super.key});

  final List<Map<String, String>> pertemuan = const [
    {'judul': 'Pertemuan 1', 'topik': 'Pengenalan Flutter'},
    {'judul': 'Pertemuan 2', 'topik': 'Widget Dasar'},
    {'judul': 'Pertemuan 3', 'topik': 'Stateful & Stateless'},
    {'judul': 'Pertemuan 4', 'topik': 'Toast & Alert Dialog'},
    {'judul': 'Pertemuan 5', 'topik': 'ListView'},
    {'judul': 'Pertemuan 6', 'topik': 'CheckBox'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PTM 5 - ListView')),
      body: ListView.separated(
        itemCount: pertemuan.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text(pertemuan[index]['judul']!),
            subtitle: Text(pertemuan[index]['topik']!),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${pertemuan[index]['judul']} dipilih')),
              );
            },
          );
        },
      ),
    );
  }
}