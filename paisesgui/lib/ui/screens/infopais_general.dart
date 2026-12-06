import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisGeneral extends StatefulWidget {
  const InfoPaisGeneral({super.key, required this.nombrePais});

  final String nombrePais;

  @override
  State<InfoPaisGeneral> createState() => _InfoPaisGeneralState();
}

class _InfoPaisGeneralState extends State<InfoPaisGeneral> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  late Future<Pais?> _pais;

  @override
  void initState() {
    super.initState();
    _pais = _repository.infoPais(widget.nombrePais);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Informacion General")),
      body: FutureBuilder<Pais?>(
        future: _pais,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MyCircularProgressIndicator();
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Error al obtener el pais"),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text("No se ha encontrado el pais"),
            );
          }

          Pais pais = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              textDirection: TextDirection.ltr,
              children: [
                Image(
                  image: NetworkImage(pais.imagen ?? ""),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    pais.nombre,
                    style: const TextStyle(fontSize: 30),
                    textAlign: TextAlign.left,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: Text(
                    "Capital: ${pais.capital ?? ""}",
                    style: const TextStyle(fontSize: 15),
                    textAlign: TextAlign.left,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text(
                    pais.descripcion ?? "",
                    textAlign: TextAlign.justify,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => InfoPaisDetalle(
                            nombrePais: pais.nombre,
                          ),
                        ),
                      );
                    },
                    child: const Text("Población y tiempo"),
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
