import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TmbPage(),
    );
  }
}

class TmbPage extends StatefulWidget {
  @override
  _TmbPageState createState() => _TmbPageState();
}

class _TmbPageState extends State<TmbPage> {
  final idadeController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String genero = "masculino";
  double fatorAtividade = 1.2;
  double resultado = 0;

  void calcularTMB() {
    double idade = double.parse(idadeController.text);
    double peso = double.parse(pesoController.text);
    double altura = double.parse(alturaController.text);

    double tmb;

    if (genero == "masculino") {
      tmb = fatorAtividade *
          (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade));
    } else {
      tmb = fatorAtividade *
          (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    }

    setState(() {
      resultado = tmb;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora de TMB"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idadeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Idade"),
            ),
            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Peso (kg)"),
            ),
            TextField(
              controller: alturaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Altura (cm)"),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Text("Masculino"),
                Radio(
                  value: "masculino",
                  groupValue: genero,
                  onChanged: (value) {
                    setState(() {
                      genero = value!;
                    });
                  },
                ),
                Text("Feminino"),
                Radio(
                  value: "feminino",
                  groupValue: genero,
                  onChanged: (value) {
                    setState(() {
                      genero = value!;
                    });
                  },
                ),
              ],
            ),

            DropdownButton<double>(
              value: fatorAtividade,
              isExpanded: true,
              items: [
                DropdownMenuItem(value: 1.2, child: Text("Sedentário")),
                DropdownMenuItem(value: 1.375, child: Text("Leve")),
                DropdownMenuItem(value: 1.55, child: Text("Moderado")),
                DropdownMenuItem(value: 1.725, child: Text("Ativo")),
                DropdownMenuItem(value: 1.9, child: Text("Muito ativo")),
              ],
              onChanged: (value) {
                setState(() {
                  fatorAtividade = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularTMB,
              child: Text("Calcular"),
            ),

            SizedBox(height: 20),

            Text(
              "Resultado: ${resultado.toStringAsFixed(2)} kcal/dia",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}