import 'package:flutter/material.dart';
import 'game_state.dart';
import 'joke_widget.dart';
import 'category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Виселица'),
        centerTitle: true,
      ),
      body: SingleChildScrollView( // ← Главный скролл для всего экрана
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Раскрывающиеся правила игры (ПЕРВЫМИ - раскрываются ВВЕРХ)
            Card(
              child: ExpansionTile(
                leading: const Icon(Icons.help_outline, color: Colors.blue),
                title: const Text(
                  'Правила игры',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                initiallyExpanded: false, // Свернуто по умолчанию
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRuleItem('🎯 Угадайте слово по буквам'),
                        _buildRuleItem('❤️ У вас есть 6 попыток'),
                        _buildRuleItem('📚 Выбирайте категории для разнообразия'),
                        _buildRuleItem('⌨️ Используйте виртуальную клавиатуру'),
                        _buildRuleItem('🏆 Повышайте разряд с победами'),
                        _buildRuleItem('📊 Статистика сохраняется автоматически'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
            
            // Виджет с анекдотами
            const JokeWidget(),
            
            const SizedBox(height: 16),
            
            // Статистика
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Статистика',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              '${GameState.guessedWords}',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            const Text('Угаданных слов'),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              GameState.currentRank,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            const Text('Текущий разряд'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Кнопка начала игры
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CategoryScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'НАЧАТЬ ИГРУ',
                style: TextStyle(fontSize: 18),
              ),
            ),

            // Дополнительная информация (в самом низу)
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    const Text(
                      '💡 Совет',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Начинайте с частых букв: А, Е, И, О, К, Н, С, Т',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
