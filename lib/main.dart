import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/dictionary.dart';
void main() {
  runApp(const BoliAIApp());
}

class BoliAIApp extends StatelessWidget {
  const BoliAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BoliAI',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  String output = "यहाँ छत्तीसगढ़ी अनुवाद दिखाई देगा";



  void translateText() {
    setState(() {
      String text = controller.text.trim();

      if (dictionary.containsKey(text)) {
        output = dictionary[text]!;
      } else {
        output = "इस शब्द का अनुवाद उपलब्ध नहीं है।";
      }
    });
  }
void clearText() {
  setState(() {
    controller.clear();
    output = "यहाँ छत्तीसगढ़ी अनुवाद दिखाई देगा";
  });
}
void copyText() {
  Clipboard.setData(ClipboardData(text: output));

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("अनुवाद कॉपी हो गया"),
      duration: Duration(seconds: 2),
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BoliAI"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "हिंदी में लिखें",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: translateText,
                    child: const Text("Translate"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: clearText,
                    child: const Text("Clear"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: copyText,
                    child: const Text("Copy"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              height: 150,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                output,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}