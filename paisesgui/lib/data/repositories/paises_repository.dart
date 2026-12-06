import 'package:paisesgui/data/services/paises_api.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class PaisesRepository {
  late final String urlBase;
  late PaisesApi api;

  PaisesRepository(this.urlBase) {
    api = PaisesApi(urlBase);
  }

  Future<List<Continente>> getContinentes() async {
    return (await api.getContinentes()).map((continente) {
      return Continente.fromJSON(continente);
    }).toList();
  }

  Future<List<Pais>> getPaises(String continente) async {
    List<dynamic> paisesJSON;
    paisesJSON = await api.getPaises(continente);

    List<Pais> lista_pais = [];

    for (Map<String, dynamic> paisJSON in paisesJSON) {
      lista_pais.add(Pais.fromJSON(paisJSON));
    }

    return lista_pais;
  }

  Future<Pais?> infoPais(String nombrePais) async {
    var paisJSON = await api.infoPais(nombrePais);

    if (paisJSON == null) {
      return null;
    }

    Pais p = Pais.fromJSON(paisJSON);

    return p;
  }
}
