import 'dart:convert';
import 'package:http/http.dart' as http;

class JokeService {
  // API 
  static const String _apiUrl = 'https://official-joke-api.appspot.com/jokes/random';

  Future<Map<String, dynamic>> getRandomJoke() async {
    try {
      final response = await http.get(Uri.parse(_apiUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Переводим английские шутки на русский
        return _translateJoke(data);
      } else {
        throw Exception('Ошибка загрузки шутки');
      }
    } catch (e) {
      // Если API не доступно, используем локальные анекдоты
      return _getLocalJoke();
    }
  }

  Map<String, dynamic> _translateJoke(Map<String, dynamic> englishJoke) {
    // Простой перевод популярных программистских шуток
    final jokeTranslations = {
      'Why do programmers prefer dark mode?': 'Почему программисты предпочитают темный режим?',
      'Because light attracts bugs!': 'Потому что свет привлекает баги!',
      'Why do Java developers wear glasses?': 'Почему Java-разработчики носят очки?',
      'Because they don\'t C#!': 'Потому что они не C#!',
      'How many programmers does it take to change a light bulb?': 'Сколько программистов нужно, чтобы поменять лампочку?',
      'None. It\'s a hardware problem!': 'Ни одного. Это проблема железа!',
      'Why did the programmer quit his job?': 'Почему программист уволился с работы?',
      'Because he didn\'t get arrays!': 'Потому что он не получал массивы!',
      'What do you call a programmer from Finland?': 'Как называют программиста из Финляндии?',
      'Nerdic!': 'Нердик!'
    };

    String setup = englishJoke['setup'] ?? '';
    String punchline = englishJoke['punchline'] ?? '';

    // Переводим если есть перевод, иначе оставляем как есть
    setup = jokeTranslations[setup] ?? setup;
    punchline = jokeTranslations[punchline] ?? punchline;

    return {
      'setup': setup,
      'punchline': punchline,
      'category': 'programming'
    };
  }

  Map<String, dynamic> _getLocalJoke() {
    final List<Map<String, String>> localJokes = [
      {
        'setup': 'Почему программисты путают Хэллоуин и Рождество?',
        'punchline': 'Потому что Oct 31 == Dec 25!'
      },
      {
        'setup': 'Как называется бассейн для двоичных чисел?',
        'punchline': 'Float!'
      },
      {
        'setup': 'Сколько программистов нужно, чтобы вкрутить лампочку?',
        'punchline': 'Ни одного, это hardware проблема!'
      },
      {
        'setup': 'Почему Python-разработчики живут дольше?',
        'punchline': 'Потому что они используют "self" care!'
      },
      {
        'setup': 'В чем разница между Java и JavaScript?',
        'punchline': 'Как между машиной и ковром!'
      },
      {
        'setup': 'Что сказал один бит другому?',
        'punchline': 'До встречи на шине!'
      },
      {
        'setup': 'Почему программисты такие худые?',
        'punchline': 'Потому что они постоянно сидят на кеше!'
      },
      {
        'setup': 'Как программист делает бутерброд?',
        'punchline': 'Хлеб.while(slices > 0) { положить(колбаса); }'
      }
    ];

    final random = DateTime.now().millisecondsSinceEpoch % localJokes.length;
    return {
      'setup': localJokes[random]['setup'],
      'punchline': localJokes[random]['punchline'],
      'category': 'local'
    };
  }
}
