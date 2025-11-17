import 'dart:async'; 
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:notification_firebase/core/router/app_router.dart';
import 'package:notification_firebase/feature/notification/presentation/providers/notification_provider.dart';
import 'package:notification_firebase/feature/security/domain/entities/user_entity.dart';
import 'package:provider/provider.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  _NotificationPageState createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<NotificationProvider>(context, listen: false);
    
    _listener = AppLifecycleListener(
      onResume: () {
        print("App resumida, recargando datos...");
        provider.loadUserData();
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.initialize();
    });
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Información y Seguridad'),
        actions: [
          IconButton(
            onPressed: () {
              context.pushNamed(RouterConstants.security);
            },
            icon: Icon(Icons.person_add_alt_1_rounded) 
          ),
        ],
      ),
      body: Consumer<NotificationProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: () => provider.loadUserData(),
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                if (provider.user != null)
                  UserInfoCard(user: provider.user!)
                else
                  Text('No hay datos de usuario. Por favor, regístrelos.'),
                SizedBox(height: 20),
                if (provider.fcmToken != null)
                  TokenInfo(token: provider.fcmToken!),
              ],
            ),
          );
        },
      ),
    );
  }
}

class UserInfoCard extends StatelessWidget {
  final UserEntity user;

  const UserInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Datos del Usuario', style: Theme.of(context).textTheme.headlineSmall),
            Divider(),
            Text('Nombre: ${user.name}'),
            Text('Email: ${user.email}'),
            Text('Teléfono: ${user.phone}'),
            Text('Número de Tarjeta: ${user.cardNumber}'),
            Text('CVC: ${user.cvc}'),
          ],
        ),
      ),
    );
  }
}

class TokenInfo extends StatelessWidget {
  final String token;
  const TokenInfo({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[200],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tu Token para Pruebas:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            SelectableText(token),
          ],
        ),
      ),
    );
  }
}