import 'package:flutter/material.dart';
import 'joke_service.dart';

class JokeWidget extends StatefulWidget {
  const JokeWidget({super.key});

  @override
  State<JokeWidget> createState() => _JokeWidgetState();
}

class _JokeWidgetState extends State<JokeWidget> {
  final JokeService _jokeService = JokeService();
  Map<String, dynamic>? _jokeData;
  bool _isLoading = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadJoke();
  }

  Future<void> _loadJoke() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final joke = await _jokeService.getRandomJoke();
      setState(() {
        _jokeData = joke;
      });
    } catch (e) {
      setState(() {
        _error = 'Не удалось загрузить анекдот';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.emoji_emotions, color: Colors.amber),
                SizedBox(width: 8),
                Text(
                  'Анекдот для настроения 😄',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            if (_isLoading)
              const Center(child: CircularProgressIndicator()),
            
            if (_error.isNotEmpty)
              Center(
                child: Column(
                  children: [
                    Text(
                      _error,
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: _loadJoke,
                      child: const Text('Попробовать снова'),
                    ),
                  ],
                ),
              ),
            
            if (_jokeData != null && !_isLoading) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  children: [
                    if (_jokeData!['setup'] != null && _jokeData!['setup'] != 'Случайный анекдот:')
                      Text(
                        _jokeData!['setup']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    if (_jokeData!['setup'] != null && _jokeData!['setup'] != 'Случайный анекдот:')
                      const SizedBox(height: 8),
                    Text(
                      _jokeData!['punchline'] ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              Center(
                child: ElevatedButton.icon(
                  onPressed: _loadJoke,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Новый анекдот'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
