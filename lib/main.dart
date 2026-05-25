

import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuScreen(),
    );
  }
}

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicios StatefulWidget'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          ElevatedButton(
            child: const Text('Ejercicio 1 - Contador'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const ContadorScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            child: const Text('Ejercicio 2 - Mensajes'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const MensajesScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            child: const Text('Ejercicio 3 - Colores'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const ColorScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            child: const Text('Ejercicio 4 - Mostrar/Ocultar'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const InformacionScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            child: const Text('Ejercicio 5 - Formulario'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const FormularioScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 15),

          ElevatedButton(
            child: const Text('Ejercicio 6 - Asistencia'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const AsistenciaScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}



class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});

  @override
  State<ContadorScreen> createState() =>
      _ContadorScreenState();
}

class _ContadorScreenState
    extends State<ContadorScreen> {

  int puntos = 0;

  void sumar() {
    setState(() {
      puntos++;
    });
  }

  void restar() {
    setState(() {
      puntos--;
    });
  }

  void reiniciar() {
    setState(() {
      puntos = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Text(
              '$puntos',
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: restar,
                  child: const Text('-'),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: sumar,
                  child: const Text('+'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: reiniciar,
              child: const Text('Reiniciar'),
            ),
          ],
        ),
      ),
    );
  }
}


class MensajesScreen extends StatefulWidget {
  const MensajesScreen({super.key});

  @override
  State<MensajesScreen> createState() =>
      _MensajesScreenState();
}

class _MensajesScreenState
    extends State<MensajesScreen> {

  String mensaje = 'Presiona el botón';

  void cambiarMensaje() {

    List<String> mensajes = [
      'Sigue practicando',
      'Vas muy bien',
      'No te rindas',
      'Cada error también enseña',
    ];

    mensajes.shuffle();

    setState(() {
      mensaje = mensajes.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Mensajes'),
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(20),
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [

              Text(
                mensaje,
                textAlign:
                    TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed:
                    cambiarMensaje,
                child: const Text(
                    'Cambiar mensaje'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() =>
      _ColorScreenState();
}

class _ColorScreenState
    extends State<ColorScreen> {

  Color colorCaja = Colors.blue;

  void azul() {
    setState(() {
      colorCaja = Colors.blue;
    });
  }

  void verde() {
    setState(() {
      colorCaja = Colors.green;
    });
  }

  void rojo() {
    setState(() {
      colorCaja = Colors.red;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Cambiar Color'),
      ),
      body: Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [

            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: colorCaja,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: azul,
              child: const Text('Azul'),
            ),

            ElevatedButton(
              onPressed: verde,
              child: const Text('Verde'),
            ),

            ElevatedButton(
              onPressed: rojo,
              child: const Text('Rojo'),
            ),
          ],
        ),
      ),
    );
  }
}



class InformacionScreen
    extends StatefulWidget {
  const InformacionScreen(
      {super.key});

  @override
  State<InformacionScreen>
      createState() =>
          _InformacionScreenState();
}

class _InformacionScreenState
    extends State<InformacionScreen> {

  bool mostrar = false;

  void cambiar() {
    setState(() {
      mostrar = !mostrar;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Información'),
      ),
      body: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(20),
          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [

              const Text(
                '¿Qué es Flutter?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              if (mostrar)
                const Text(
                  'Flutter es un framework de Google para crear aplicaciones móviles.',
                  textAlign:
                      TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: cambiar,
                child: Text(
                  mostrar
                      ? 'Ocultar información'
                      : 'Mostrar información',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class FormularioScreen
    extends StatefulWidget {
  const FormularioScreen(
      {super.key});

  @override
  State<FormularioScreen>
      createState() =>
          _FormularioScreenState();
}

class _FormularioScreenState
    extends State<FormularioScreen> {

  final TextEditingController
      nombreController =
      TextEditingController();

  final TextEditingController
      programaController =
      TextEditingController();

  final TextEditingController
      ciudadController =
      TextEditingController();

  String resultado = '';

  void mostrarDatos() {
    setState(() {
      resultado =
          'Hola, ${nombreController.text}. '
          'Estudias ${programaController.text} '
          'y vives en ${ciudadController.text}.';
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    programaController.dispose();
    ciudadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Formulario'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller:
                  nombreController,
              decoration:
                  const InputDecoration(
                labelText: 'Nombre',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  programaController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Programa',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller:
                  ciudadController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Ciudad',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed:
                  mostrarDatos,
              child:
                  const Text('Mostrar'),
            ),

            const SizedBox(height: 20),

            Text(
              resultado,
              textAlign:
                  TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class AsistenciaScreen
    extends StatefulWidget {
  const AsistenciaScreen(
      {super.key});

  @override
  State<AsistenciaScreen>
      createState() =>
          _AsistenciaScreenState();
}

class _AsistenciaScreenState
    extends State<AsistenciaScreen> {

  bool asistencia = false;

  void cambiarEstado(
      bool? valor) {
    setState(() {
      asistencia = valor ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            'Asistencia'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [

            CheckboxListTile(
              title: const Text(
                  'Confirmar asistencia'),
              value: asistencia,
              onChanged:
                  cambiarEstado,
            ),

            const SizedBox(height: 20),

            Text(
              asistencia
                  ? 'Asistencia confirmada'
                  : 'Asistencia pendiente',
              style: TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
                color: asistencia
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}