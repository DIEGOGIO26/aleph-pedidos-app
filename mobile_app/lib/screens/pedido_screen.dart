import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/local_db.dart';

class PedidoScreen extends StatelessWidget {
  final Map producto;

  const PedidoScreen({super.key, required this.producto});

  void guardarPedido(BuildContext context) async {
    final pedido = {
      "producto": producto["nombre"],
      "precio": producto["precio"],
      "cantidad": 1
    };

    final enviado = await ApiService.enviarPedido(pedido);

    if (!enviado) {
      await LocalDB.guardarPedidoOffline(jsonEncode(pedido));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Sin conexión. Pedido guardado offline")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pedido enviado correctamente")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pedido")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => guardarPedido(context),
          child: const Text("Confirmar Pedido"),
        ),
      ),
    );
  }
}
