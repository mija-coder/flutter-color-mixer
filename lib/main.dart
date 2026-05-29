import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Mixer',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ColorMixerHome(),
    );
  }
}

class ColorMixerHome extends StatefulWidget {
  const ColorMixerHome({super.key});

  @override
  State<ColorMixerHome> createState() => _ColorMixerHomeState();
}

class _ColorMixerHomeState extends State<ColorMixerHome> {
  double red = 100;
  double green = 100;
  double blue = 100;

  @override
  Widget build(BuildContext context) {
    Color currentColor = Color.fromRGBO(red.toInt(), green.toInt(), blue.toInt(), 1);

    return Scaffold(
      appBar: AppBar(title: const Text('Color Mixer')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ColorCircle(color: currentColor),
            const SizedBox(height: 20),
            ColorValueChanger(
              label: "Red",
              value: red,
              activeColor: Colors.red,
              onChanged: (val) => setState(() => red = val),
            ),
            ColorValueChanger(
              label: "Green",
              value: green,
              activeColor: Colors.green,
              onChanged: (val) => setState(() => green = val),
            ),
            ColorValueChanger(
              label: "Blue",
              value: blue,
              activeColor: Colors.blue,
              onChanged: (val) => setState(() => blue = val),
            ),
          ],
        ),
      ),
    );
  }
}
