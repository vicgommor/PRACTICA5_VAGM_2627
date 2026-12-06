import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class PaisesScreen extends StatefulWidget {
  const PaisesScreen({super.key, required this.nombreContinente});

  final String nombreContinente;

  @override
  State<PaisesScreen> createState() => _PaisesScreenState();
}

class _PaisesScreenState extends State<PaisesScreen> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  late Future<List<Pais>> _paises;

  @override
  void initState() {
    super.initState();
    _paises = _repository.getPaises(widget.nombreContinente);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Paises de ${widget.nombreContinente}"),
      ),
      body: FutureBuilder<List<Pais>>(
        future: _paises,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MyCircularProgressIndicator();
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Error al obtener los paises"),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("No hay paises disponibles"),
            );
          }

          return Center(
            child: _creaListaPaises(snapshot.data!),
          );
        },
      ),
    );
  }

  Widget _creaListaPaises(List<Pais> paises) {
    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (BuildContext context, int index) {
        return PaisCard(
          imagen: paises[index].imagen ?? '',
          nombre: paises[index].nombre,
        );
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  const PaisCard({
    super.key,
    required this.imagen,
    required this.nombre,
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
                InfoPaisGeneral(nombrePais: nombre),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Image(
              image: NetworkImage(imagen),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              bottom: 30,
              left: 20,
              child: Text(
                nombre,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
