import 'package:flutter/material.dart';

void main() {
  runApp(SzyfryApp());
}

class SzyfryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Szyfry Harcerskie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFE8F5E9),
      ),
      home: SzyfryHomePage(),
    );
  }
}

class SzyfryHomePage extends StatefulWidget {
  @override
  _SzyfryHomePageState createState() => _SzyfryHomePageState();
}

class _SzyfryHomePageState extends State<SzyfryHomePage> {
  final TextEditingController _inputController = TextEditingController();
  String _selectedCipher = 'GA-DE-RY-PO-LU-KI';
  String _result = '';

  final List<String> _ciphers = [
    'GA-DE-RY-PO-LU-KI',
    'Cezar',
    'Morse',
    'Malineczka',
    'Binarne',
  ];

  void _encrypt() {
    final input = _inputController.text;
    String output = '';

    switch (_selectedCipher) {
      case 'GA-DE-RY-PO-LU-KI':
        output = gaderypolukiEncrypt(input);
        break;
      case 'Cezar':
        output = caesarEncrypt(input, 3);
        break;
      case 'Morse':
        output = morseEncrypt(input);
        break;
      case 'Malineczka':
        output = malineczkaEncrypt(input);
        break;
      case 'Binarne':
        output = binaryEncrypt(input);
        break;
    }

    setState(() {
      _result = output;
    });
  }

  void _decrypt() {
    final input = _inputController.text;
    String output = '';

    switch (_selectedCipher) {
      case 'GA-DE-RY-PO-LU-KI':
        output = gaderypolukiEncrypt(input); // symetryczne
        break;
      case 'Cezar':
        output = caesarEncrypt(input, -3); // przesunięcie w drugą stronę
        break;
      case 'Morse':
        output = morseDecrypt(input);
        break;
      case 'Malineczka':
        output = malineczkaEncrypt(input); // symetryczne
        break;
      case 'Binarne':
        output = binaryDecrypt(input);
        break;
    }

    setState(() {
      _result = output;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green[700],
        title: const Text(
          'Szyfry Harcerskie',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Icon(Icons.vpn_key, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _selectedCipher,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                labelText: 'Wybierz szyfr',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: _ciphers.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedCipher = newValue!;
                });
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _inputController,
              maxLines: null,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.text_fields),
                labelText: 'Tekst',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _encrypt,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[800],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.lock),
                    label: const Text(
                      'Szyfruj',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _decrypt,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.lock_open),
                    label: const Text(
                      'Odszyfruj',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SelectableText(
              'Wynik:\n$_result',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Funkcje szyfrowania i odszyfrowywania

String gaderypolukiEncrypt(String text) {
  final Map<String, String> map = {
    'G': 'A', 'A': 'G',
    'D': 'E', 'E': 'D',
    'R': 'Y', 'Y': 'R',
    'P': 'O', 'O': 'P',
    'L': 'U', 'U': 'L',
    'K': 'I', 'I': 'K',
    'g': 'a', 'a': 'g',
    'd': 'e', 'e': 'd',
    'r': 'y', 'y': 'r',
    'p': 'o', 'o': 'p',
    'l': 'u', 'u': 'l',
    'k': 'i', 'i': 'k',
  };
  return text.split('').map((char) => map[char] ?? char).join();
}

String caesarEncrypt(String text, int shift) {
  return text.split('').map((char) {
    if (char.contains(RegExp(r'[A-Za-z]'))) {
      int base = char.codeUnitAt(0) >= 'a'.codeUnitAt(0) ? 'a'.codeUnitAt(0) : 'A'.codeUnitAt(0);
      return String.fromCharCode((char.codeUnitAt(0) - base + shift) % 26 + base);
    } else {
      return char;
    }
  }).join();
}

String morseEncrypt(String text) {
  final Map<String, String> morseCode = {
    'A': '.-',    'B': '-...',  'C': '-.-.',  'D': '-..',
    'E': '.',     'F': '..-.',  'G': '--.',   'H': '....',
    'I': '..',    'J': '.---',  'K': '-.-',   'L': '.-..',
    'M': '--',    'N': '-.',    'O': '---',   'P': '.--.',
    'Q': '--.-',  'R': '.-.',   'S': '...',   'T': '-',
    'U': '..-',   'V': '...-',  'W': '.--',   'X': '-..-',
    'Y': '-.--',  'Z': '--..',
    '0': '-----', '1': '.----', '2': '..---', '3': '...--',
    '4': '....-', '5': '.....', '6': '-....', '7': '--...',
    '8': '---..', '9': '----.',
    ' ': '/',
  };
  return text.toUpperCase().split('').map((char) => morseCode[char] ?? '').join(' ');
}

String morseDecrypt(String code) {
  final Map<String, String> morseCode = {
    '.-': 'A', '-...': 'B', '-.-.': 'C', '-..': 'D',
    '.': 'E', '..-.': 'F', '--.': 'G', '....': 'H',
    '..': 'I', '.---': 'J', '-.-': 'K', '.-..': 'L',
    '--': 'M', '-.': 'N', '---': 'O', '.--.': 'P',
    '--.-': 'Q', '.-.': 'R', '...': 'S', '-': 'T',
    '..-': 'U', '...-': 'V', '.--': 'W', '-..-': 'X',
    '-.--': 'Y', '--..': 'Z',
    '-----': '0', '.----': '1', '..---': '2', '...--': '3',
    '....-': '4', '.....': '5', '-....': '6', '--...': '7',
    '---..': '8', '----.': '9',
    '/': ' ',
  };
  return code.split(' ').map((symbol) => morseCode[symbol] ?? '').join('');
}

String malineczkaEncrypt(String text) {
  final Map<String, String> map = {
    'M': 'A', 'A': 'M',
    'L': 'I', 'I': 'L',
    'N': 'E', 'E': 'N',
    'C': 'Z', 'Z': 'C',
    'K': 'A', 'a': 'k',
    'm': 'a', 'a': 'm',
    'l': 'i', 'i': 'l',
    'n': 'e', 'e': 'n',
    'c': 'z', 'z': 'c',
    'k': 'a',
  };
  return text.split('').map((char) => map[char] ?? char).join();
}

String binaryEncrypt(String text) {
  return text.runes.map((int rune) {
    return rune.toRadixString(2).padLeft(8, '0');
  }).join(' ');
}

String binaryDecrypt(String binary) {
  return binary.split(' ').map((bin) {
    return String.fromCharCode(int.parse(bin, radix: 2));
  }).join();
}
