import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class CilindroView extends StatefulWidget {
  const CilindroView({super.key});

  @override
  State<CilindroView> createState() => _CilindroViewState();
}

class _CilindroViewState extends State<CilindroView> {
  final _formKey = GlobalKey<FormState>(); // Llave para el formulario
  final _rController = TextEditingController();
  final _hController = TextEditingController();
  String _resultado = "";

  void _calcular() {
    // Validar todos los campos del formulario
    if (_formKey.currentState!.validate()) {
        final f = NumberFormat('#,###', 'es_CO');
        double r = double.tryParse(_rController.text) ?? 0;
        double h = double.tryParse(_hController.text) ?? 0;

        if (r > 0 && h > 0) {
            double aLat = 2 * pi * r * h;
            double aTot = 2 * pi * r * (r + h);
            double vol = pi * pow(r, 2) * h;

            setState(() {
                _resultado =
                    "Área Lateral: ${f.format(aLat.round())}\n"
                    "Área Total: ${f.format(aTot.round())}\n"
                    "Volumen: ${f.format(vol.round())}";
            });
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cálculo del Cilindro')),
      body: Form(
        // Envolvemos todo en un Form
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(
                  vertical: 15,
                ), 
                width: 150,
                height: 150,
                child: SvgPicture.asset(
                  'assets/cylinder-area-r3.svg',
                  fit: BoxFit
                      .contain,
                ),
              ),
              const SizedBox(height: 20),

              // TextFormField para el Radio
              TextFormField(
                controller: _rController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d*)')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Radio (r)',
                  suffixText: 'cm',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el valor del radio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // TextFormField para la Altura
              TextFormField(
                controller: _hController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d*)')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Altura (h)',
                  suffixText: 'cm',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el valor de la altura';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _calcular,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('CALCULAR RESULTADOS'),
                ),
              ),

              const SizedBox(height: 30),

              if (_resultado.isNotEmpty)
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.blueGrey.withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.blueGrey.withOpacity(0.05),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                                Icons.analytics_outlined,
                                color: Colors.blueGrey,
                            ),
                            SizedBox(width: 10),
                            Text(
                                'Resultados',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                ),
                            ),
                          ],
                        ),
                        const Divider(height: 30),
                        Text(
                          _resultado,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.8,
                            letterSpacing: 0.5,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
