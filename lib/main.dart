import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

// StatefulWidget нужен, чтобы управлять состоянием (вводом текста)
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _controller = TextEditingController(); // контроллер для TextField

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: Colors.purple[300],
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "My Profile Page",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Image.network(
                    'https://picsum.photos/200',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _controller, // сохраняем текст
                    decoration: const InputDecoration(
                      labelText: 'Введите имя',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // берём текст из поля
                      final name = _controller.text.trim();

                      // если поле пустое — показываем предупреждение
                      if (name.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Введите имя перед отправкой 😊'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }

                      // если всё ок — показываем приветствие
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(Icons.bolt, color: Colors.yellow),
                              const SizedBox(width: 8),
                              Text('Привет, $name! ✨'),
                            ],
                          ),
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    },
                    child: const Text('Показать приветствие'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
