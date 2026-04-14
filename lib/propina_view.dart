import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class PropinaView extends StatefulWidget {
  const PropinaView({super.key});

  @override
  State<PropinaView> createState() => _PropinaViewState();
}

class _PropinaViewState extends State<PropinaView> {
    final _formKey = GlobalKey<FormState>();
    final _cuentaController = TextEditingController();
    double _porcentaje = 10.0; // Valor por defecto
    String _resultado = "";

  void _calcularPropina() {
    // Validación puntual de los inputs
    if (_formKey.currentState!.validate()) {
        double cuenta = double.tryParse(_cuentaController.text) ?? 0;
        double valorPropina = cuenta * (_porcentaje / 100);
        double totalConPropina = cuenta + valorPropina;

        // Formateador: Punto de mil, sin decimales y configuración local
        final f = NumberFormat('#,###', 'es_CO');

        setState(() {
        _resultado = "Propina (${_porcentaje.toInt()}%): \$${f.format(valorPropina.round())}\n"
            "Total a Pagar: \$${f.format(totalConPropina.round())}";
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cálculo de Propina')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(Icons.restaurant_menu, size: 80, color: Colors.blueGrey),
              const SizedBox(height: 20),
              
              // Input del Total de la Cuenta con validación
              TextFormField(
                controller: _cuentaController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Total de la cuenta',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(),
                  helperText: 'Ingrese el valor total consumido',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, ingrese el total de la cuenta';
                  }
                  if (double.tryParse(value) == 0) {
                    return 'El valor debe ser mayor a cero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),

              // Selector de porcentaje (Slider o Buttons pueden ir aquí)
              const Text('Seleccione el % de propina:', 
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              Slider(
                value: _porcentaje,
                min: 0,
                max: 25,
                divisions: 5,
                label: "${_porcentaje.toInt()}%",
                activeColor: Colors.blueGrey,
                onChanged: (double value) {
                  setState(() {
                    _porcentaje = value;
                  });
                },
              ),
              
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _calcularPropina,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('CALCULAR TOTAL'),
                ),
              ),

              const SizedBox(height: 30),

              // Card de Resultados
              if (_resultado.isNotEmpty)
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.blueGrey.withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: Colors.blueGrey.withOpacity(0.05),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.receipt_long, color: Colors.blueGrey),
                            SizedBox(width: 10),
                            Text('Resumen de Cuenta', 
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                          ],
                        ),
                        const Divider(height: 30),
                        Text(
                          _resultado,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 2.0,
                            fontWeight: FontWeight.w500,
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