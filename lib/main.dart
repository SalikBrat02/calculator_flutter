import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  void resetCalculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          'Мини-калькулятор',
          style: TextStyle(color: Color(0xFFE5E5E5)),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF665a5a),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              style: TextStyle(color: Color(0xFFE5E5E5)),
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Первое число',
                labelStyle: TextStyle(color: Color(0xFFE5E5E5)),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            TextField(
              style: TextStyle(color: Color(0xFFE5E5E5)),
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Второе число',
                labelStyle: TextStyle(color: Color(0xFFE5E5E5)),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3A3A3A),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue + secondValue;
                    });
                  },
                  child: Text(
                    '+',
                    style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 24),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3A3A3A),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue - secondValue;
                    });
                  },
                  child: Text(
                    '-',
                    style: TextStyle(fontSize: 24, color: Color(0xFF9E9E9E)),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF5C2E2E),
                  ),
                  onPressed: resetCalculator,
                  child: Text(
                    'Сброс',
                    style: TextStyle(fontSize: 16, color: Color(0xFFF5F5F5)),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3A3A3A),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue * secondValue;
                    });
                  },
                  child: Text(
                    '*',
                    style: TextStyle(fontSize: 24, color: Color(0xFF9E9E9E)),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3A3A3A),
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue / secondValue;
                      if (secondValue == 0) {
                        result = 0;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'На ноль делить нельзя!',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Color(0xFF5C2E2E),
                            behavior: SnackBarBehavior.floating,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    });
                  },
                  child: Text(
                    '÷',
                    style: TextStyle(fontSize: 24, color: Color(0xFF9E9E9E)),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Результат: $result',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE5E5E5),
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
