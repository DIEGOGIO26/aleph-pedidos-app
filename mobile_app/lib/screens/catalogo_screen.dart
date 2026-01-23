import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'pedido_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  List productos = [];

  @override
  void initState() {
    super.initState();
    cargarProductos();
  }

  void cargarProductos() async {
    productos = await ApiService.getProductos();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Catálogo")),
      body: ListView.builder(
        itemCount: productos.length,
        itemBuilder: (_, i) {
          return ListTile(
            title: Text(productos[i]["nombre"]),
            subtitle: Text("\$${productos[i]["precio"]}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PedidoScreen(producto: productos[i]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
