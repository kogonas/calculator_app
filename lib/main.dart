import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String display = "0";
  double? firstOperand;
  String? operator;
  bool shouldReset = false;

  void onButtonPress(String value) {
    setState(() {
      // CLEAR BUTTON
      if (value == "C") {
        display = "0";
        firstOperand = null;
        operator = null;
        shouldReset = false;
        return;
      }

      // POSITIVE/NEGATIVE TOGGLE
      if (value == "±") {
        if (display != "0") {
          if (display.startsWith("-")) {
            display = display.substring(1);
          } else {
            display = "-$display";
          }
        }
        return;
      }

      // OPERATOR BUTTONS
      if (value == "+" || value == "-" || value == "*" || value == "/") {
        firstOperand = double.tryParse(display);
        operator = value;
        shouldReset = true;
        return;
      }

      // EQUALS BUTTON
      if (value == "=") {
        if (firstOperand == null || operator == null) {
          display = "Error";
          return;
        }

        double? secondOperand = double.tryParse(display);
        if (secondOperand == null) {
          display = "Error";
          return;
        }

        double result;

        try {
          switch (operator) {
            case "+":
              result = firstOperand! + secondOperand;
              break;
            case "-":
              result = firstOperand! - secondOperand;
              break;
            case "*":
              result = firstOperand! * secondOperand;
              break;
            case "/":
              if (secondOperand == 0) {
                display = "Cannot divide by 0";
                return;
              }
              result = firstOperand! / secondOperand;
              break;
            default:
              display = "Error";
              return;
          }

          display = result.toString();
        } catch (e) {
          display = "Error";
        }

        firstOperand = null;
        operator = null;
        return;
      }

      // NUMBER BUTTONS
      if (shouldReset) {
        display = value;
        shouldReset = false;
      } else {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      }
    });
  }

  Widget buildButton(String text, {Color color = Colors.grey}) {
    return GestureDetector(
      onTap: () => onButtonPress(text),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(fontSize: 28, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: Text(
                  display,
                  style: const TextStyle(
                      fontSize: 48, color: Colors.white),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: GridView.count(
                crossAxisCount: 4,
                children: [
                  buildButton("C", color: Colors.red),
                  buildButton("±", color: Colors.blueGrey),
                  buildButton("/", color: Colors.orange),
                  buildButton("*", color: Colors.orange),
                  buildButton("7"),
                  buildButton("8"),
                  buildButton("9"),
                  buildButton("-", color: Colors.orange),
                  buildButton("4"),
                  buildButton("5"),
                  buildButton("6"),
                  buildButton("+", color: Colors.orange),
                  buildButton("1"),
                  buildButton("2"),
                  buildButton("3"),
                  buildButton("=", color: Colors.green),
                  buildButton("0"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
