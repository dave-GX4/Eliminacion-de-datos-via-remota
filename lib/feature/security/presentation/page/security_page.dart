import 'package:flutter/material.dart';
import '../provider/security_provider.dart';
import 'package:provider/provider.dart';

class SecurityPage extends StatelessWidget {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _cvcController = TextEditingController();

  SecurityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registrar Datos Seguros')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Nombre'),
            ),
            SizedBox(height: 10),

            TextField(
              controller: _emailController,
              decoration: InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 10),

            TextField(
              controller: _phoneController,
              decoration: InputDecoration(labelText: 'Phone'),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 10),

            TextField(
              controller: _cardNumberController,
              decoration: InputDecoration(labelText: 'Number Card'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),

            TextField(
              controller: _cvcController,
              decoration: InputDecoration(labelText: 'CVC'),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            Consumer<SecurityProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return CircularProgressIndicator();
                }

                return ElevatedButton(
                  onPressed: () async {
                    final name = _nameController.text;
                    final email = _emailController.text;
                    final phone = _phoneController.text;
                    final cardNumber = _cardNumberController.text;
                    final cvc = _cvcController.text;
                    if (name.isNotEmpty && email.isNotEmpty) {
                      final success = await provider.saveData(name, email, phone, cardNumber, cvc);
                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('¡Datos guardados con éxito!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error: ${provider.errorMessage}')),
                        );
                      }
                    }
                  },
                  child: Text('Guardar Datos'),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}