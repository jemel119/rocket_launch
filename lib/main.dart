import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // set counter value
  int _counter = 0;

  // track liftoff popup
  bool _hasLaunched = false;

  Color _getColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter > 0 && _counter <= 50) {
      return Colors.orange;
    } else {
      return Colors.green;
    }
  }

  void _showLaunchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🚀 LIFTOFF!"),
        content: const Text("Launch Successful!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  void _increment() {
    if (_counter < 100) {
      setState(() {
        _counter++;
        if (_counter == 100 && !_hasLaunched) {
          _hasLaunched = true;
          _showLaunchDialog();
        }
      });
    }
  }

  void _decrement() {
    if (_counter > 0) {
      setState(() {
        _counter--;
      });
    }
  }

  void _reset() {
    setState(() {
      _counter = 0;
      _hasLaunched = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: Colors.blue,
              child: Text(
                _counter == 100 ? "LIFTOFF!" : '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  color: _getColor(),
                ),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
                if (_counter == 100 && !_hasLaunched) {
                  _hasLaunched = true;
                  _showLaunchDialog();
                }
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _increment,
            child: const Text("Ignite"),
          ),
          ElevatedButton(
            onPressed: _decrement,
            child: const Text("Decrement"),
          ),
          ElevatedButton(
            onPressed: _reset,
            child: const Text("Reset"),
          ),
        ],
      ),
    );
  }
}