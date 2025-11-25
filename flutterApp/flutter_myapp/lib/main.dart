import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilApp());
}

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PerfilScreen(),
    );
  }
}

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  // Colores pastel nuevos
  final Color pastelPink = const Color(0xFFFFC1CC);
  final Color pastelBlue = const Color(0xFFA7DFF5);
  final Color pastelLavender = const Color(0xFFD7C7FF);
  final Color textColor = const Color(0xFF555555);
  final Color lightTextColor = const Color(0xFF777777);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // fondo suave

      appBar: AppBar(
        backgroundColor: pastelBlue,
        centerTitle: true,
        title: const Text(
          "Mi Portafolio Creativo",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: Colors.black,
          ),
        ),
        // Ícono de pincel en AppBar
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.brush, color: Colors.white, size: 28),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Foto de perfil
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: const DecorationImage(
                  image: AssetImage("assets/perfil.jpg"),
                  fit: BoxFit.cover,
                ),
                border: Border.all(color: pastelPink, width: 4),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Tarjeta de nombre y descripción
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Sofía Rojas",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Artista Creativa | Amante de la Naturaleza | Pensadora Estratégica",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: textColor),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Íconos juntos con menos espacio
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.push_pin, color: pastelPink, size: 32),         // Pinterest
              SizedBox(width: 18),

              Icon(Icons.alternate_email, color: pastelBlue, size: 32),  // X (Twitter)
              SizedBox(width: 18),

              Icon(Icons.play_circle_fill, color: pastelLavender, size: 32), // YouTube
            ],
          ),



          const SizedBox(height: 25),

          // Título sección
          Text(
            "Mis Pasiones",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 10),

          // Botones de habilidades
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10.0,
            runSpacing: 10.0,
            children: [
              _buildSkillButton("Pintura y Arte", pastelPink, Colors.black),
              _buildSkillButton("Jardinería", pastelBlue, Colors.black),
              _buildSkillButton("Artesanías", pastelLavender, Colors.black),
              _buildSkillButton("Ciclismo", pastelBlue, Colors.black),
              _buildSkillButton("Ajedrez", pastelPink, Colors.black),
            ],
          ),

          const SizedBox(height: 25),

          Text(
            "Galería de Inspiración",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const SizedBox(height: 10),

          // Grid de imágenes
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: const [
              ProyectoItem("assets/proyecto1.jpg"),
              ProyectoItem("assets/proyecto2.jpg"),
              ProyectoItem("assets/proyecto3.jpg"),
              ProyectoItem("assets/proyecto4.jpg"),
              ProyectoItem("assets/proyecto5.jpg"),
              ProyectoItem("assets/proyecto6.jpg"),
            ],
          ),

          const SizedBox(height: 30),

          // Banner inferior con imagen
          Stack(
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [pastelBlue, pastelPink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  image: const DecorationImage(
                    image: AssetImage("assets/proyecto1.jpg"),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Color.fromRGBO(0, 0, 0, 0.3),
                      BlendMode.darken,
                    ),
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              const Positioned(
                bottom: 10,
                left: 10,
                child: Text(
                  "Momento Creativo",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Pie de página
          SizedBox(
            height: 50,
            child: Align(
            alignment: Alignment.bottomCenter,
              child: Text(
              "Version 1.1",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Botón de habilidades
  Widget _buildSkillButton(String text, Color bgColor, Color textColor) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 150),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          minimumSize: const Size(double.infinity, 45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 3,
        ),
        onPressed: () {},
        child: Text(
          text,
          style: TextStyle(color: textColor, fontSize: 16),
        ),
      ),
    );
  }
}

// Imagen para la galería
class ProyectoItem extends StatelessWidget {
  final String img;

  const ProyectoItem(this.img, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
    );
  }
}
