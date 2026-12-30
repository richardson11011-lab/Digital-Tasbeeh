
import 'package:flutter/material.dart';

void main() {
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TasbeehHome(),
    );
  }
}

class TasbeehHome extends StatefulWidget {
  const TasbeehHome({super.key});

  @override
  State<TasbeehHome> createState() => _TasbeehHomeState();
}

class _TasbeehHomeState extends State<TasbeehHome> {
  final List<Map<String, String>> azkar = [
    {'name': 'SubhanAllah', 'arabic': 'سُبْحَانَ اللّٰهِ'},
    {'name': 'Alhamdulillah', 'arabic': 'الْحَمْدُ لِلّٰهِ'},
    {'name': 'Allahu Akbar', 'arabic': 'اللّٰهُ أَكْبَرُ'},
    {'name': 'Astaghfirullah', 'arabic': 'أَسْتَغْفِرُ اللّٰهَ'},
    {'name': 'La ilaha illallah', 'arabic': 'لَا إِلٰهَ إِلَّا اللّٰهُ'},
    {'name': 'Durood Sharif', 'arabic': 'صَلَّى اللّٰهُ عَلَيْهِ وَسَلَّمَ'},
    {'name': 'SubhanAllahi wa bihamdihi', 'arabic': 'سُبْحَانَ اللّٰهِ وَبِحَمْدِهِ'},
  ];

  int count = 0;
  int total = 0;
  int target = 33;
  int selected = 0;

  void increment() {
    if (count < target) {
      setState(() {
        count++;
        total++;
      });
    }
  }

  void undo() {
    if (count > 0) {
      setState(() {
        count--;
        total--;
      });
    }
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF102820),
      appBar: AppBar(
        title: const Text('Digital Tasbeeh'),
        centerTitle: true,
        backgroundColor: const Color(0xFF204638),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Choose Your Zikr',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 15),

              DropdownButton<int>(
                value: selected,
                isExpanded: true,
                dropdownColor: const Color(0xFF204638),
                style: const TextStyle(color: Colors.white),
                items: List.generate(azkar.length, (i) {
                  return DropdownMenuItem(
                    value: i,
                    child: Text(azkar[i]['name']!),
                  );
                }),
                onChanged: (value) {
                  setState(() {
                    selected = value!;
                    count = 0;
                  });
                },
              ),

              const SizedBox(height: 30),

              Text(
                azkar[selected]['arabic']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  color: Colors.amber,
                ),
              ),

              const SizedBox(height: 45),

              Container(
                width: 160,
                height: 160,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.amber,
                    width: 5,
                  ),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 55,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              Text(
                'Target: $target',
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 10,
                children: [33, 100, 1000].map((n) {
                  return ElevatedButton(
                    onPressed: () {
                      setState(() {
                        target = n;
                      });
                    },
                    child: Text('$n'),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: 170,
                height: 170,
                child: ElevatedButton(
                  onPressed: count < target ? increment : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    shape: const CircleBorder(),
                  ),
                  child: const Text(
                    'TAP\n+1',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Wrap(
                spacing: 15,
                children: [
                  ElevatedButton.icon(
                    onPressed: undo,
                    icon: const Icon(Icons.undo),
                    label: const Text('Undo'),
                  ),
                  ElevatedButton.icon(
                    onPressed: reset,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                count >= target
                    ? 'Target Completed!'
                    : 'Keep Remembering Allah',
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Total Zikr: $total',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
