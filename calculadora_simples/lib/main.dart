import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatefulWidget {
  const CalculadoraApp({super.key});

  @override
  State<CalculadoraApp> createState() => _CalculadoraAppState();
}

class _CalculadoraAppState extends State<CalculadoraApp> {
  final TextEditingController _numero1Controller = TextEditingController();
  final TextEditingController _numero2Controller = TextEditingController();

  double _resultado = 0.0;
  String _erro = '';

  @override
  void dispose() {
    _numero1Controller.dispose();
    _numero2Controller.dispose();
    super.dispose();
  }

  List<double>? _lerNumeros() {
    final texto1 = _numero1Controller.text.trim().replaceAll(',', '.');
    final texto2 = _numero2Controller.text.trim().replaceAll(',', '.');

    final n1 = double.tryParse(texto1);
    final n2 = double.tryParse(texto2);

    if (n1 == null || n2 == null) {
      setState(() {
        _erro = 'Digite números válidos nos dois campos.';
        _resultado = 0.0;
      });
      return null;
    }

    return [n1, n2];
  }

  void _somar() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _erro = '';
      _resultado = numeros[0] + numeros[1];
    });
  }

  void _subtrair() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _erro = '';
      _resultado = numeros[0] - numeros[1];
    });
  }

  void _multiplicar() {
    final numeros = _lerNumeros();
    if (numeros == null) return;
    setState(() {
      _erro = '';
      _resultado = numeros[0] * numeros[1];
    });
  }

  void _dividir() {
    final numeros = _lerNumeros();
    if (numeros == null) return;

    if (numeros[1] == 0) {
      setState(() {
        _erro = 'Não é possível dividir por zero.';
        _resultado = 0.0;
      });
      return;
    }

    setState(() {
      _erro = '';
      _resultado = numeros[0] / numeros[1];
    });
  }

  String _formatarResultado() {
    if (_resultado == _resultado.roundToDouble()) {
      return _resultado.toInt().toString();
    }
    return _resultado.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Simples',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Calculadora Simples'),
          backgroundColor: Colors.blueGrey,
        ),
        body: Container(
          padding: const EdgeInsets.all(16.0),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _numero1Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Número 1',
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _numero2Controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Número 2',
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _somar,
                    child: const Text('+', style: TextStyle(fontSize: 20)),
                  ),
                  ElevatedButton(
                    onPressed: _subtrair,
                    child: const Text('-', style: TextStyle(fontSize: 20)),
                  ),
                  ElevatedButton(
                    onPressed: _multiplicar,
                    child: const Text('*', style: TextStyle(fontSize: 20)),
                  ),
                  ElevatedButton(
                    onPressed: _dividir,
                    child: const Text('/', style: TextStyle(fontSize: 20)),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                'Resultado: ${_formatarResultado()}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              if (_erro.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Text(
                    _erro,
                    style: const TextStyle(fontSize: 14, color: Colors.red),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
