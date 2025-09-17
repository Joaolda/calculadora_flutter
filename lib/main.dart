import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: CalculadoraScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  @override
  _CalculadoraScreenState createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String input = '';
  String resultado = '';

  void calcular() {
    String exp = input.replaceAll(' ', '');
    try {
      if (exp.contains('/0')) {
        setState(() {
          resultado = 'Erro: divisão por zero';
        });
        return;
      }
      Parser p = Parser();
      Expression expParsed = p.parse(exp);
      ContextModel cm = ContextModel();
      double res = expParsed.evaluate(EvaluationType.REAL, cm);
      setState(() {
        resultado = res.toString();
      });
    } catch (e) {
      setState(() {
        resultado = 'Expressão inválida';
      });
    }
  }

  void onButtonPressed(String value) {
    setState(() {
      input += value;
    });
  }

  void onClearPressed() {
    setState(() {
      input = '';
      resultado = '';
    });
  }

  void onBackspacePressed() {
    setState(() {
      if (input.isNotEmpty) {
        input = input.substring(0, input.length - 1);
      }
    });
  }

  Widget buildButton(String text, {Color? color, VoidCallback? onPressed, Color? textColor}) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onPressed ?? () => onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.teal[50],
            foregroundColor: textColor ?? Colors.teal[900],
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.symmetric(vertical: 22, horizontal: 0),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      appBar: AppBar(
        title: Text('Calculadora Flutter', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 6,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Campo de entrada estilizado
              Container(
                margin: EdgeInsets.only(top: 18, bottom: 12),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        input.isEmpty ? 'Digite a expressão' : input,
                        style: TextStyle(fontSize: 22, color: input.isEmpty ? Colors.grey : Colors.teal[900]),
                      ),
                    ),
                    if (resultado.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text(
                          resultado,
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.teal[700]),
                        ),
                      ),
                  ],
                ),
              ),
              // Grid de botões
              SizedBox(
                height: 420,
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildButton('C', color: Colors.red[200], textColor: Colors.white, onPressed: onClearPressed),
                        buildButton('⌫', color: Colors.orange[200], textColor: Colors.white, onPressed: onBackspacePressed),
                        buildButton('/', color: Colors.teal[200]),
                        buildButton('*', color: Colors.teal[200]),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        buildButton('7'),
                        buildButton('8'),
                        buildButton('9'),
                        buildButton('-', color: Colors.teal[200]),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        buildButton('4'),
                        buildButton('5'),
                        buildButton('6'),
                        buildButton('+', color: Colors.teal[200]),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        buildButton('1'),
                        buildButton('2'),
                        buildButton('3'),
                        buildButton('=', color: Colors.green[400], textColor: Colors.white, onPressed: calcular),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        buildButton('0'),
                        buildButton('.'),
                        Spacer(),
                        Spacer(),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text('Desenvolvido com Flutter', style: TextStyle(color: Colors.teal[300], fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}
