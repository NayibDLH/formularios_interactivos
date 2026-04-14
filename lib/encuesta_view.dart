import 'package:flutter/material.dart';

class EncuestaView extends StatefulWidget {
    const EncuestaView({super.key});

    @override
    State<EncuestaView> createState() => _EncuestaViewState();
}

class _EncuestaViewState extends State<EncuestaView> {
    final _formKey = GlobalKey<FormState>();
    int? _rating;
    final List<String> _features = [];
    final _commentController = TextEditingController();

    void _submit() {
        // Limpiamos los espacios sobrantes antes de validar
        _commentController.text = _commentController.text.trim();

        if (_formKey.currentState!.validate() && _rating != null) {
            ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Encuesta enviada con éxito')),
        );
        } else if (_rating == null) {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Por favor selecciona una calificación')),
            );
        }
    }

    @override
    Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Satisfacción')),
        body: Form(
            key: _formKey,
            child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
                const Text(
                    'Califica el servicio:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                ),
            for (int i = 1; i <= 5; i++)
                RadioListTile<int>(
                    title: Text('$i'),
                    value: i,
                    groupValue: _rating,
                    onChanged: (val) => setState(() => _rating = val),
                ),
            const Divider(),
            const Text(
                '¿Qué te gustó?:',
                style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...['Rapidez', 'Calidad', 'Atención'].map(
                (f) => CheckboxListTile(
                    title: Text(f),
                    value: _features.contains(f),
                    onChanged: (val) {
                        setState(() => val! ? _features.add(f) : _features.remove(f));
                    },
                ),
            ),
            TextFormField(
                controller: _commentController,
                decoration: const InputDecoration(
                    labelText: 'Comentario',
                    hintText: 'Escribe tú comentario...',
                    ),
                    validator: (v) {
                        // .trim() quita espacios, saltos de línea y tabulaciones
                        if (v == null || v.trim().isEmpty) {
                            return 'El comentario no puede estar vacío o contener solo espacios';
                        }
                    return null;
                },
            ),
            const SizedBox(height: 30),
                SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                    ),
                    child: const Text('ENVIAR'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
