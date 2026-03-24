import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppFragancias());
}

class MiAppFragancias extends StatelessWidget {
  const MiAppFragancias({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nuestras Fragancias',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PantallaCatalogo(),
    );
  }
}

// Clase para definir la estructura de cada perfume
class Perfume {
  final String nombre;
  final String categoria;
  final String imagen;
  final int estrellas;

  Perfume({
    required this.nombre,
    required this.categoria,
    required this.imagen,
    required this.estrellas,
  });
}

class PantallaCatalogo extends StatelessWidget {
  const PantallaCatalogo({super.key});

  @override
  Widget build(BuildContext context) {
    // AQUÍ ESTÁN TUS 14 PERFUMES INVENTADOS
    final List<Perfume> misFragancias = [
      Perfume(nombre: "Brisa de Java", categoria: "Cítrico Refrescante", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/9%20pm.webp"),
      Perfume(nombre: "Ámbar Nocturno", categoria: "Madera Intensa", estrellas: 4, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/ariana.webp"),
      Perfume(nombre: "Seda Rosa", categoria: "Floral Delicado", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/calorina.webp"),
      Perfume(nombre: "Océano Azul", categoria: "Acuático Fresco", estrellas: 4, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/inivitus.webp"),
      Perfume(nombre: "Vainilla Real", categoria: "Dulce Gourmet", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/juan%20pablo.webp"),
      Perfume(nombre: "Cuero Salvaje", categoria: "Cuero y Tabaco", estrellas: 3, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/prada.webp"),
      Perfume(nombre: "Misterio Negro", categoria: "Especias Orientales", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/valentin%20mu.webp"),
      Perfume(nombre: "Lavanda Zen", categoria: "Relajante Herbal", estrellas: 4, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/valentin.webp"),
      Perfume(nombre: "Oro Líquido", categoria: "Exótico Oud", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/versace%20muj.webp"),
      Perfume(nombre: "Jazmín de Luna", categoria: "Floral Blanco", estrellas: 4, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/versace.webp"),
      Perfume(nombre: "Sport Energy", categoria: "Cítrico Deportivo", estrellas: 3, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/vestia%20negra.webp"),
      Perfume(nombre: "Dicha Frutal", categoria: "Frutas Tropicales", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/yara.webp"),
      Perfume(nombre: "Elegancia Pura", categoria: "Polvoso Elegante", estrellas: 5, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/yves.webp"),
      Perfume(nombre: "Bruma Suave", categoria: "Unisex Ligero", estrellas: 4, imagen: "https://raw.githubusercontent.com/damian56667/imagenes-perfumes/refs/heads/main/odisey.webp"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("NUESTRAS FRAGANCIAS", 
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        // Definimos 2 columnas
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,           // 2 Columnas
          childAspectRatio: 0.68,      // Relación ancho/alto para que quepan las filas de abajo
          crossAxisSpacing: 12,        // Espacio horizontal
          mainAxisSpacing: 12,         // Espacio vertical
        ),
        itemCount: misFragancias.length, // Los 14 perfumes
        itemBuilder: (context, index) {
          final perfume = misFragancias[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen superior
                Expanded(
                  child: Image.network(
                    perfume.imagen,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Contenedor inferior con los 3 textos/filas
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fila 1: Título
                      Text(
                        perfume.nombre,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Fila 2: Subtítulo
                      Text(
                        perfume.categoria,
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 5),
                      // Fila 3: Estrellitas
                      Row(
                        children: List.generate(5, (i) {
                          return Icon(
                            i < perfume.estrellas ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}