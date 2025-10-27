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
      home: ListCyclePage(),
    );
  }
}


class ListCyclePage extends StatefulWidget {
  const ListCyclePage({super.key});

  @override
  State<ListCyclePage> createState() => _ListCyclePageState();
}

class _ListCyclePageState extends State<ListCyclePage> {
  final List<Color> colors = [Colors.red, Colors.green, Colors.blue, Colors.orange];
  int currentIndex = 0;

  void nextColor() {
    setState(() {
      currentIndex = (currentIndex + 1) % colors.length;
    });
  }

 
  void onColorChanged(Color newColor) {
    debugPrint('Color changed to: $newColor');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Cycle Passing Function ')),
      body: Center(
    
        child: ColorCycler(
          color: colors[currentIndex],
          onNext: nextColor,
          onColorChange: onColorChanged,
        ),
      ),
    );
  }
}


class ColorCycler extends StatelessWidget {
  final Color color;
  final VoidCallback onNext;
  final Function(Color) onColorChange;

  const ColorCycler({
    super.key,
    required this.color,
    required this.onNext,
    required this.onColorChange,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 150,
          width: 150,
          color: color,
          alignment: Alignment.center,
          child: const Text('Tap Next', style: TextStyle(color: Colors.white, fontSize: 18)),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            onNext(); 
            onColorChange(color); 
          },
          child: const Text('Next Color'),
        ),
      ],
    );
  }
}
