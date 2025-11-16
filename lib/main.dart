import 'package:flutter/material.dart';

void main() => runApp(const AeePantallasApp());

class AeePantallasApp extends StatelessWidget {
  const AeePantallasApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AEE Pantallas - Perfil Interactivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const PantallaInicio(),
    );
  }
}

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio de AEE Pantallas'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 80, color: Colors.teal),
            const SizedBox(height: 25),
            const Text(
              'Proyecto AEE Pantallas',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_forward_ios_rounded),
              label: const Text('Ir al formulario'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaFormulario()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PantallaFormulario extends StatefulWidget {
  const PantallaFormulario({Key? key}) : super(key: key);

  @override
  State<PantallaFormulario> createState() => _PantallaFormularioState();
}

class _PantallaFormularioState extends State<PantallaFormulario> {
  final _claveForm = GlobalKey<FormState>();

  // Campos del formulario
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _correoCtrl = TextEditingController();
  String _colorFav = 'Verde';
  bool _recibeAvisos = false;
  double _edad = 25;
  bool _aceptaCondiciones = false;

  void _mostrarPerfil() {
    if (_claveForm.currentState!.validate() && _aceptaCondiciones) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PantallaPerfil(
            nombre: _nombreCtrl.text,
            correo: _correoCtrl.text,
            color: _colorFav,
            notificaciones: _recibeAvisos,
            edad: _edad.toInt(),
          ),
        ),
      ).then((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Perfil consultado correctamente '),
            duration: Duration(seconds: 2),
          ),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa todos los campos y acepta los términos '),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulario AEE')),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Form(
          key: _claveForm,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (valor) =>
                    valor == null || valor.isEmpty ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _correoCtrl,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.mail_outline),
                ),
                validator: (valor) => valor != null && valor.contains('@')
                    ? null
                    : 'Correo no válido',
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField<String>(
                value: _colorFav,
                decoration: const InputDecoration(
                  labelText: 'Color favorito',
                  prefixIcon: Icon(Icons.color_lens_outlined),
                ),
                items: ['Rojo', 'Verde', 'Azul', 'Naranja']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (nuevo) => setState(() => _colorFav = nuevo!),
              ),
              const SizedBox(height: 15),
              SwitchListTile(
                title: const Text('¿Recibir notificaciones?'),
                value: _recibeAvisos,
                onChanged: (valor) => setState(() => _recibeAvisos = valor),
              ),
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Selecciona tu edad'),
                  Slider(
                    value: _edad,
                    min: 10,
                    max: 70,
                    divisions: 60,
                    label: '${_edad.round()} años',
                    onChanged: (val) => setState(() => _edad = val),
                  ),
                  Text('Edad: ${_edad.round()} años'),
                ],
              ),
              CheckboxListTile(
                title: const Text('Acepto los términos y condiciones'),
                value: _aceptaCondiciones,
                onChanged: (v) => setState(() => _aceptaCondiciones = v!),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: _mostrarPerfil,
                child: const Text('Ver mi perfil'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PantallaPerfil extends StatelessWidget {
  final String nombre;
  final String correo;
  final String color;
  final bool notificaciones;
  final int edad;

  const PantallaPerfil({
    Key? key,
    required this.nombre,
    required this.correo,
    required this.color,
    required this.notificaciones,
    required this.edad,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil del Usuario')),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Card(
          elevation: 5,
          color: Colors.teal[50],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nombre: $nombre', style: _estiloTexto()),
                Text(' Correo: $correo', style: _estiloTexto()),
                Text(' Color favorito: $color', style: _estiloTexto()),
                Text(' Notificaciones: ${notificaciones ? "Sí" : "No"}',
                    style: _estiloTexto()),
                Text(' Edad: $edad años', style: _estiloTexto()),
                const Spacer(),
                Center(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_back_ios_new),
                    label: const Text('Volver'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _estiloTexto() =>
      const TextStyle(fontSize: 18, fontWeight: FontWeight.w500);
}
