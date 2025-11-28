import 'package:flutter/material.dart';
import 'package:pertemuan8/themeprovider.dart';
import 'package:pertemuan8/namaprovider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final nameProvider = Provider.of<NameProvider>(context);

    if (_nameController.text.isEmpty && nameProvider.name.isNotEmpty) {
      _nameController.text = nameProvider.name;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan Tema'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Masukkan Nama'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                nameProvider.setName(_nameController.text);
              },
              child: const Text('Simpan Nama'),
            ),
            const Spacer(),
            if (nameProvider.name.isNotEmpty)
              Text(
                'Halo, ${nameProvider.name}!',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mode Gelap'),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    final provider = Provider.of<ThemeProvider>(
                      context,
                      listen: false,
                    );
                    provider.toggleTheme(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
