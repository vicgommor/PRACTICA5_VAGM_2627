import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class ContinentesScreen extends StatefulWidget {
  const ContinentesScreen({super.key});

  @override
  State<ContinentesScreen> createState() => _ContinentesScreenState();
}

class _ContinentesScreenState extends State<ContinentesScreen> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  late Future<List<Continente>> _continentes;

  @override
  void initState() {
    super.initState();
    _continentes = _repository.getContinentes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Continente>>(
        future: _continentes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MyCircularProgressIndicator();
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Error al obtener los continentes"),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No hay continentes disponibles"),
            );
          }

          return Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _creaListaContinentes(snapshot.data!),
              ),
            ),
          );
        },
      ),
    );
  }
}

List<Widget> _creaListaContinentes(List<Continente> listaContinentes) {
  List<Widget> listaWidgets = [];

  for (Continente continente in listaContinentes) {
    listaWidgets.add(
      ContinenteRoundButton(
        nombre: continente.nombre,
        imagen: continente.imagen ?? "",
      ),
    );

    listaWidgets.add(
      const SizedBox(height: 20),
    );
  }

  return listaWidgets;
}

class ContinenteRoundButton extends StatelessWidget {
  const ContinenteRoundButton({
    required this.imagen,
    required this.nombre,
    super.key,
  });

  final String imagen;
  final String nombre;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                PaisesScreen(nombreContinente: nombre),
          ),
        );
      },
      child: CircleAvatar(
        radius: 110,
        backgroundImage: NetworkImage(imagen),
        child: Text(
          nombre,
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
