import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
 
class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState() => _CounterScreenState();
}
 
class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
 
  // Load saved counter when the screen opens
  @override
  void initState() {
    super.initState();
    _loadCounter();
  }
 
  // Read counter from SharedPreferences
  void _loadCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
    });
  }
 
  // Save counter to SharedPreferences
  void _saveCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('counter', _counter);
  }
 
  void _increase() {
    setState(() {
      _counter++;
    });
    _saveCounter();
  }
 
  void _decrease() {
    setState(() {
      _counter--;
    });
    _saveCounter();
  }
 
  void _reset() {
    setState(() {
      _counter = 0;
    });
    _saveCounter();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Counter Value',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(
              '$_counter',
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrease,
                  child: Icon(Icons.remove),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.all(16),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _increase,
                  child: Icon(Icons.add),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.all(16),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: _reset,
              child: Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
 