import 'package:flutter/material.dart'; // <-- BARIS WAJIB TAMBAHAN
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_ai_toolkit/flutter_ai_toolkit.dart';

void main() {
  runApp(const MyApp()); // <-- Tambahkan ini untuk menjalankan aplikasi
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Chat App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ChatPage(),
    );
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        // 'Scaffold', 'AppBar', 'Text', 'Widget', 'BuildContext', 
        // dan 'StatelessWidget' semuanya berasal dari 'package:flutter/material.dart'.
        
        appBar: AppBar(title: const Text('AI Chat App')), // <-- Perbaikan untuk App.title
        body: LlmChatView(
          provider: GeminiProvider(
            model: GenerativeModel(
              model: 'gemini-2.0-flash-live',
              apiKey: 'AIzaSyAvpSxRmGZnRzuFpBIViru2y0oXeccVj5E',
            ),
          ),
        ),
      );
}