import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';

class InfoPaisDetalle extends StatefulWidget {
  const InfoPaisDetalle({
    super.key,
    required this.nombrePais,
  });

  final String nombrePais;

  @override
  State<InfoPaisDetalle> createState() => _InfoPaisDetalleState();
}

class _InfoPaisDetalleState extends State<InfoPaisDetalle> {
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
      appBar: AppBar(title: const Text("Población y tiempo")),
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
              children: [
                MyWeatherInfo(
                  longitud: pais.longitud,
                  latitud: pais.latitud,
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Población")),
                    Expanded(child: Text("${pais.poblacion}")),
                  ],
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Latitud")),
                    Expanded(child: Text("${pais.latitud}")),
                  ],
                ),
                Row(
                  children: [
                    const Expanded(child: Text("Longitud")),
                    Expanded(child: Text("${pais.longitud}")),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
