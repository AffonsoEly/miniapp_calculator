import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '0';             // Texto que o usuário está digitando
  double? _acc;                    // Acumulador (operando anterior)
  String? _op;                     // Operador atual: +, -, *, /
  bool _resetOnNextDigit = false;  // Se true, próximo dígito reinicia a entrada

  // ---- Helpers -------------------------------------------------------------

  String _format(double value) {
    // Remove .0 desnecessário: 5.0 -> 5
    final str = value.toString();
    return str.endsWith('.0') ? str.substring(0, str.length - 2) : str;
  }

  double _parse(String s) {
    // Garante que estamos usando ponto como separador decimal
    return double.tryParse(s.replaceAll(',', '.')) ?? 0.0;
  }

  void _setInput(String text) {
    setState(() => _input = text);
  }

  void _appendDigit(String d) {
    setState(() {
      if (_resetOnNextDigit || _input == '0') {
        _input = d == '.' ? '0.' : d;
        _resetOnNextDigit = false;
      } else {
        // Evitar dois pontos decimais
        if (d == '.' && _input.contains('.')) return;
        _input += d;
      }
    });
  }

  void _clearAll() {
    setState(() {
      _input = '0';
      _acc = null;
      _op = null;
      _resetOnNextDigit = false;
    });
  }

  void _backspace() {
    setState(() {
      if (_resetOnNextDigit) {
        _input = '0';
        _resetOnNextDigit = false;
        return;
      }
      if (_input.length <= 1) {
        _input = '0';
      } else {
        _input = _input.substring(0, _input.length - 1);
      }
    });
  }

  double _apply(double a, String op, double b) {
    switch (op) {
      case '+': return a + b;
      case '-': return a - b;
      case '*': return a * b;
      case '/':
        if (b == 0) throw const FormatException('Divisão por zero');
        return a / b;
    }
    throw const FormatException('Operador inválido');
  }

  void _pressOperator(String newOp) {
    final current = _parse(_input);

    setState(() {
      if (_acc == null) {
        // Primeira operação: guarda o número e o operador
        _acc = current;
        _op = newOp;
        _resetOnNextDigit = true;
      } else {
        // Já havia uma operação pendente: resolve-a antes
        try {
          final result = _apply(_acc!, _op!, current);
          _acc = result;
          _op = newOp; // atualiza para o novo operador
          _input = _format(result);
          _resetOnNextDigit = true;
        } catch (e) {
          _input = 'Erro';
          _acc = null;
          _op = null;
          _resetOnNextDigit = true;
        }
      }
    });
  }

  void _pressEqual() {
    final current = _parse(_input);

    setState(() {
      if (_acc != null && _op != null) {
        try {
          final result = _apply(_acc!, _op!, current);
          _input = _format(result);
          _acc = result; // mantém resultado para seguir calculando
          _op = null;    // zera operador (fim da expressão)
          _resetOnNextDigit = true;
        } catch (e) {
          _input = 'Erro';
          _acc = null;
          _op = null;
          _resetOnNextDigit = true;
        }
      }
    });
  }

  // ---- UI -----------------------------------------------------------------

  Widget _buildButton(String label,
      {VoidCallback? onTap, bool isOp = false, bool isDanger = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: isDanger
              ? Colors.redAccent
              : (isOp ? Colors.orangeAccent : null),
          foregroundColor: isDanger || isOp ? Colors.black : null,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Teclado: 4 colunas, botões responsivos
    final keys = <Widget>[
      _buildButton('C', onTap: _clearAll, isDanger: true),
      _buildButton('⌫', onTap: _backspace),
      _buildButton('.', onTap: () => _appendDigit('.')),
      _buildButton('/', onTap: () => _pressOperator('/'), isOp: true),

      _buildButton('7', onTap: () => _appendDigit('7')),
      _buildButton('8', onTap: () => _appendDigit('8')),
      _buildButton('9', onTap: () => _appendDigit('9')),
      _buildButton('*', onTap: () => _pressOperator('*'), isOp: true),

      _buildButton('4', onTap: () => _appendDigit('4')),
      _buildButton('5', onTap: () => _appendDigit('5')),
      _buildButton('6', onTap: () => _appendDigit('6')),
      _buildButton('-', onTap: () => _pressOperator('-'), isOp: true),

      _buildButton('1', onTap: () => _appendDigit('1')),
      _buildButton('2', onTap: () => _appendDigit('2')),
      _buildButton('3', onTap: () => _appendDigit('3')),
      _buildButton('+', onTap: () => _pressOperator('+'), isOp: true),

      // Linha final
      _buildButton('0', onTap: () => _appendDigit('0')),
      _buildButton('00', onTap: () => _appendDigit('00')),
      _buildButton('=', onTap: _pressEqual, isOp: true),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora')),
      body: Column(
        children: [
          // Display
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              alignment: Alignment.centerRight,
              color: Colors.black12,
              child: Text(
                _input,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          // Teclado
          Expanded(
            flex: 3,
            child: GridView.count(
              crossAxisCount: 4,
              childAspectRatio: 1.2, // ajuste fino do tamanho dos botões
              children: keys,
            ),
          ),
        ],
      ),
    );
  }
}
