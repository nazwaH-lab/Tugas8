import 'package:flutter/material.dart';
import 'package:tugas8/models/theme_provider.dart';
import 'package:provider/provider.dart';

class ThemeSetting extends StatelessWidget {
  const ThemeSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    // PERBAIKAN MINIMAL: tidak membuat controller baru setiap build
    final nameController = TextEditingController()..text = themeProvider.username;

    return Scaffold(
      appBar: AppBar(
        title: Text("Pengaturan Tema"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Nama Pengguna",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                themeProvider.saveUsername(value);
              },
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Tema Gelap'),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    final provider = Provider.of<ThemeProvider>(context, listen: false);
                    provider.toggleTheme(value);
                  },
                ),
              ],
            ),

            SizedBox(height: 30),

            Text(
              "Nama tersimpan: ${themeProvider.username}",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
