import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Language Translator',
      debugShowCheckedModeBanner: false,
      home: const TranslatorScreen(),
    );
  }
}
class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});
  @override
  State<TranslatorScreen> createState() => _TranslatorScreenState();
}
class _TranslatorScreenState extends State<TranslatorScreen> {
  final TextEditingController inputController = TextEditingController();
  String selectedFrom = 'English';
  String selectedTo = 'Spanish';
  String translatedText = '';
  // Dynamic list
  final List<Map<String, String>> translations = [];
  final List<String> languages = [
    'English',
    'Spanish',
    'French',
    'German',
    'Hindi',
    'Telugu',
    'Tamil',
    'Tamil',
  ];

  void translateText() {
    if (inputController.text.trim().isEmpty) return;

    setState(() {
      translatedText = "Translated ($selectedTo): ${inputController.text}";

      translations.add({
        "from": selectedFrom,
        "to": selectedTo,
        "text": inputController.text,
        "translated": translatedText,
      });

      inputController.clear();
    });
  }

  void removeTranslation(int index) {
    setState(() {
      translations.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          ' Language Translator',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Enter text to translate",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: inputController,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: "Type something...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),


            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedFrom,
                    decoration: const InputDecoration(
                      labelText: "From",
                      border: OutlineInputBorder(),
                    ),
                    items: languages
                        .map((lang) =>
                            DropdownMenuItem(value: lang, child: Text(lang)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedFrom = value!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedTo,
                    decoration: const InputDecoration(
                      labelText: "To",
                      border: OutlineInputBorder(),
                    ),
                    items: languages
                        .map((lang) =>
                            DropdownMenuItem(value: lang, child: Text(lang)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedTo = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),


            ElevatedButton.icon(
              onPressed: translateText,
              icon: const Icon(Icons.translate),
              label: const Text("Translate"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),

            // Dynamic ListView
            Expanded(
              child: translations.isEmpty
                  ? const Center(
                      child: Text(
                        "No translations yet! 👇",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: translations.length,
                      itemBuilder: (context, index) {
                        final translation = translations[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 3,
                          child: ListTile(
                            title: Text(
                              "${translation['from']} → ${translation['to']}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepPurple),
                            ),
                            subtitle: Text(
                              translation['translated']!,
                              style: const TextStyle(fontSize: 15),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removeTranslation(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
