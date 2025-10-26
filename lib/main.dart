import 'package:flutter/material.dart';

void main() {
  // Inicia a aplicação Flutter
  runApp(const IMCCalculatorApp());
}

// Widget principal que define o tema e a tela inicial
class IMCCalculatorApp extends StatelessWidget {
  const IMCCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de IMC',
      theme: ThemeData(
        // Tema principal em azul
        primarySwatch: Colors.blue,
        // Configuração de estilo de input
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          labelStyle: const TextStyle(color: Colors.blueGrey),
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        ),
      ),
      home: const IMCScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// A tela principal é Stateful para gerenciar o estado do cálculo do IMC
class IMCScreen extends StatefulWidget {
  const IMCScreen({super.key});

  @override
  State<IMCScreen> createState() => _IMCScreenState();
}

class _IMCScreenState extends State<IMCScreen> {
  // Controladores para capturar o texto dos campos
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  // Variáveis de estado para o resultado
  String _imcResult = 'Informe seu peso e altura para calcular o IMC.';
  Color _resultColor = Colors.blueGrey.shade800;

  // Função que retorna a classificação do IMC e define a cor
  String _getClassification(double imc) {
    if (imc < 18.5) {
      _resultColor = Colors.orange.shade700;
      return 'Abaixo do peso';
    } else if (imc < 25.0) {
      _resultColor = Colors.green.shade600;
      return 'Peso ideal';
    } else if (imc < 30.0) {
      _resultColor = Colors.yellow.shade800;
      return 'Sobrepeso';
    } else if (imc < 35.0) {
      _resultColor = Colors.red.shade600;
      return 'Obesidade Grau I';
    } else if (imc < 40.0) {
      _resultColor = Colors.purple.shade700;
      return 'Obesidade Grau II (Severa)';
    } else {
      _resultColor = Colors.red.shade900;
      return 'Obesidade Grau III (Mórbida)';
    }
  }

  // Função principal de cálculo e atualização de estado
  void _calculateBMI() {
    setState(() {
      try {
        // Tenta converter os textos para double
        final double weight = double.parse(_weightController.text.replaceAll(',', '.'));
        final double height = double.parse(_heightController.text.replaceAll(',', '.'));

        // Validação básica para evitar divisão por zero ou valores negativos
        if (weight <= 0 || height <= 0) {
          _imcResult = 'Peso e Altura devem ser valores positivos.';
          _resultColor = Colors.red;
          return;
        }

        // Cálculo do IMC: peso / altura²
        final double imc = weight / (height * height);
        
        // Obtém a classificação e define a cor
        final String classification = _getClassification(imc);

        // Atualiza a string de resultado
        _imcResult = 'Seu IMC é ${imc.toStringAsFixed(2)}\n\nClassificação: $classification';

      } catch (e) {
        // Captura erro de formatação (se o usuário não digitar um número)
        _imcResult = 'Erro! Por favor, insira números válidos.';
        _resultColor = Colors.red;
      }
    });
  }

  // Função para limpar os campos e resetar o resultado
  void _resetFields() {
    setState(() {
      _weightController.clear();
      _heightController.clear();
      _imcResult = 'Informe seu peso e altura para calcular o IMC.';
      _resultColor = Colors.blueGrey.shade800;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura básica da tela
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Índice de Massa Corporal (IMC)'),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        actions: [
          // Botão opcional de reset na AppBar
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetFields,
            tooltip: 'Limpar Campos',
          ),
        ],
      ),
      // SingleChildScrollView permite que a tela seja rolada para evitar overflow em telas pequenas
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            // Alinhamento dos elementos
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              
              // Título/Ícone
              Icon(Icons.monitor_weight, size: 80.0, color: Colors.blue.shade700),
              const SizedBox(height: 24.0),

              // Campo de entrada para o Peso
              TextField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Peso (em kg)',
                  prefixIcon: Icon(Icons.line_weight),
                ),
                style: const TextStyle(fontSize: 18.0),
              ),
              const SizedBox(height: 20.0),

              // Campo de entrada para a Altura
              TextField(
                controller: _heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Altura (em metros)',
                  prefixIcon: Icon(Icons.height),
                  hintText: 'Exemplo: 1.75',
                ),
                style: const TextStyle(fontSize: 18.0),
              ),
              const SizedBox(height: 30.0),

              // Botões de Ação
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Botão para Calcular o IMC (ElevatedButton)
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _calculateBMI,
                      icon: const Icon(Icons.calculate),
                      label: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.0),
                        child: Text(
                          'CALCULAR IMC',
                          style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ),
                  
                  const SizedBox(width: 16.0),

                  // Botão para Limpar os Campos (Desejável)
                  Container(
                    width: 60,
                    height: 50,
                    child: IconButton(
                      onPressed: _resetFields,
                      icon: const Icon(Icons.delete_forever),
                      color: Colors.red.shade700,
                      iconSize: 30,
                      tooltip: 'Limpar Campos',
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 40.0),

              // Exibição do Resultado (Texto com estilo e cor dinâmicos)
              Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: _resultColor.withOpacity(0.1), // Fundo levemente colorido
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: _resultColor, width: 2),
                ),
                child: Text(
                  _imcResult,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold,
                    color: _resultColor,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 20.0),

              // Tabela de Referência de Classificação
              const Text(
                'Tabela de Classificação do IMC:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8.0),
              
              // Widget para a Tabela de Classificação
              _buildClassificationTable(),
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para criar a tabela de classificação (apenas visual)
  Widget _buildClassificationTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTableRow('Abaixo de 18.5', 'Abaixo do peso', Colors.orange.shade700),
        _buildTableRow('18.5 a 24.9', 'Peso ideal', Colors.green.shade600),
        _buildTableRow('25.0 a 29.9', 'Sobrepeso', Colors.yellow.shade800),
        _buildTableRow('30.0 a 34.9', 'Obesidade Grau I', Colors.red.shade600),
        _buildTableRow('35.0 a 39.9', 'Obesidade Grau II', Colors.purple.shade700),
        _buildTableRow('Acima de 40.0', 'Obesidade Grau III', Colors.red.shade900),
      ],
    );
  }

  // Linha da tabela de classificação
  Widget _buildTableRow(String range, String classification, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          // Indicador de cor
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          // Faixa de IMC
          Expanded(
            flex: 2,
            child: Text(range, style: const TextStyle(fontSize: 14)),
          ),
          // Classificação
          Expanded(
            flex: 3,
            child: Text(classification, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: color)),
          ),
        ],
      ),
    );
  }
}