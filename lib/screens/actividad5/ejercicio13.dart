import 'package:flutter/material.dart';

class Ejercicio13 extends StatefulWidget {
  const Ejercicio13({super.key});

  @override
  State<Ejercicio13> createState() => _Ejercicio13State();
}

class _Ejercicio13State extends State<Ejercicio13> {

  String opcion = 'Following';

  // Lista de historias
  final List<Map<String, String>> historias = [
    {'nombre': 'Antiguas', 'imagen': 'assets/images/escultura1.jpg'},
    {'nombre': 'Modernas', 'imagen': 'assets/images/escultura2.jpg'},
    {'nombre': 'Famosas', 'imagen': 'assets/images/escultura3.jpg'},
    {'nombre': 'Museos', 'imagen': 'assets/images/museos.jpg'},
    {'nombre': 'Arte', 'imagen': 'assets/images/arte.jpg'},
    {'nombre': 'Clásicas', 'imagen': 'assets/images/escultura4.jpg'},
    {'nombre': 'Galerías', 'imagen': 'assets/images/escultura5.jpg'},
  ];

  // Lista de publicaciones
  final List<String> publicaciones = [
    'assets/images/escultura1.jpg',
    'assets/images/escultura2.jpg',
    'assets/images/escultura3.jpg',
    'assets/images/escultura4.jpg',
    'assets/images/escultura5.jpg',
    'assets/images/escultura1.jpg',
    'assets/images/escultura2.jpg',
    'assets/images/escultura3.jpg',
    'assets/images/escultura4.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'esculturasdelmundo',
          style: TextStyle(fontSize: 16),
        ),
        centerTitle: true,
        leading: const Icon(Icons.arrow_back),
        actions: const [
          Icon(Icons.more_horiz),
          SizedBox(width: 15),
        ],
        toolbarHeight: 45,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              // Foto de perfil y estadísticas
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundImage: AssetImage(
                        'assets/images/escultura1.jpg',
                      ),
                      radius: 35,
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          Column(
                            children: [
                              Text('125',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              Text('Posts'),
                            ],
                          ),
                          Column(
                            children: [
                              Text('850',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              Text('Followers'),
                            ],
                          ),
                          Column(
                            children: [
                              Text('320',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold)),
                              Text('Following'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Nombre y descripción
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Esculturas del mundo',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('Arte y esculturas'),
                    Text('Colección de esculturas clásicas y modernas'),
                    Text('Descubre el arte en cada detalle'),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Botones
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: opcion,
                        isExpanded: true,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(
                              value: 'Following',
                              child: Text('Following',
                                  style: TextStyle(fontSize: 12))),
                          DropdownMenuItem(
                              value: 'Unfollow',
                              child: Text('Unfollow',
                                  style: TextStyle(fontSize: 12))),
                          DropdownMenuItem(
                              value: 'Add to favorites',
                              child: Text('Add to favorites',
                                  style: TextStyle(fontSize: 12))),
                        ],
                        onChanged: (valor) {
                          if (valor != null) {
                            setState(() {
                              opcion = valor;
                            });
                          }
                        },
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {},
                        child: const Text('Message',
                            style: TextStyle(fontSize: 12)),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {},
                        child: const Text('Email',
                            style: TextStyle(fontSize: 12)),
                      ),
                    ),

                    const SizedBox(width: 5),

                    SizedBox(
                      width: 35,
                      height: 48,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                        ),
                        onPressed: () {
                          showMenu<String>(
                            context: context,
                            position: const RelativeRect.fromLTRB(
                                300, 400, 10, 0),
                            items: const [
                              PopupMenuItem(
                                  value: 'Compartir',
                                  child: Text('Compartir')),
                              PopupMenuItem(
                                  value: 'Copiar perfil',
                                  child: Text('Copiar perfil')),
                            ],
                          );
                        },
                        child: const Icon(Icons.keyboard_arrow_down,
                            size: 20),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Lista horizontal de historias
              SizedBox(
                height: 95,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: historias.length,
                  itemBuilder: (context, index) {
                    return historia(
                      historias[index]['nombre']!,
                      historias[index]['imagen']!,
                    );
                  },
                ),
              ),

              const Divider(),

              // Iconos de navegación
              const Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.grid_on, size: 22),
                    Icon(Icons.video_library_outlined, size: 22),
                    Icon(Icons.person_pin_outlined, size: 22),
                  ],
                ),
              ),

              // GridView de publicaciones
              Expanded(
                child: GridView.builder(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 2,
                    mainAxisSpacing: 2,
                  ),
                  itemCount: publicaciones.length,
                  itemBuilder: (context, index) {
                    return imagen(publicaciones[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para las historias circulares
  Widget historia(String nombre, String rutaImagen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage(rutaImagen),
          ),
          const SizedBox(height: 5),
          Text(nombre, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  // Widget para las publicaciones
  Widget imagen(String ruta) {
    return Image.asset(
      ruta,
      fit: BoxFit.cover,
    );
  }
}
