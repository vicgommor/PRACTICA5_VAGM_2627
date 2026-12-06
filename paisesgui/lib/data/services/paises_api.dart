import 'dart:convert'; // Para utf8 i jsondecode
import 'dart:io'; // Para HttpStatus
import 'package:http/http.dart'
    as http; // Importamos la librería http con alias

/*

  Clase de Servicio para acceder a la API REST

*/

class PaisesApi {
  String urlBase;

  // Constructor
  PaisesApi(this.urlBase);

  // Método para obtener los continentes
  Future<List<dynamic>> getContinentes() async {
    String url = "$urlBase/continentes";

    try {
      // Devuelve la lista de continentes de forma genérica, a partir de la URL
      http.Response data = await http.get(Uri.parse(url));

      if (data.statusCode == 404) {
        print("\n\x1B[31mError 404: No se encuentra el recurso $url");
      } else if (data.statusCode == 500) {
        print("n\x1B[31mError 500: Error del servidor");
      } else if (data.statusCode == HttpStatus.ok) {
        String body = utf8.decode(data.bodyBytes);
        final bodyJSON = jsonDecode(body);
        return bodyJSON as List;
      } else {
        print(
          "n\x1B[31mEl servidor ha respondido, pero se ha producido un código de error ${data.statusCode}",
        );
      }
      return [];
    } on SocketException {
      print(
        "\n\x1B[31mNo se pude conectar con el servidor $url. Comprueba el estado de la red, los DNS o la connexión al servidor a través de un navegador",
      );
      return [];
    } on FormatException {
      print("El formato esperado es incorrecto (Excepción FormatException)");
      return [];
    } catch (e) {
      print("Se ha producido el error: $e");
      return [];
    }
  }

  Future<List<dynamic>> getPaises(String continente) async {
    String url = "$urlBase/paises/$continente";

    try {
      http.Response data = await http.get(Uri.parse(url));

      if (data.statusCode == 404) {
        print("\n\x1B[31mError 404: No se encuentra el recurso $url");
      } else if (data.statusCode == 500) {
        print("n\x1B[31mError 500: Error del servidor");
      } else if (data.statusCode == HttpStatus.ok) {
        String body = utf8.decode(data.bodyBytes);
        final bodyJSON = jsonDecode(body);
        return bodyJSON as List;
      } else {
        print(
          "n\x1B[31mEl servidor ha respondido, pero se ha producido un código de error ${data.statusCode}",
        );
      }
      return [];
    } on SocketException {
      print(
        "\n\x1B[31mNo se pude conectar con el servidor $url. Comprueba el estado de la red, los DNS o la connexión al servidor a través de un navegador",
      );
      return [];
    } on FormatException {
      print("El formato esperado es incorrecto (Excepción FormatException)");
      return [];
    } catch (e) {
      print("Se ha producido el error: $e");
      return [];
    }
  }

  Future<dynamic> infoPais(String pais) async {
    String url = "$urlBase/infoPais/$pais";

    try {
      http.Response data = await http.get(Uri.parse(url));

      if (data.statusCode == 404) {
        print("\n\x1B[31mError 404: No se encuentra el recurso $url");
      } else if (data.statusCode == 500) {
        print("\x1B[31mError 500: Error del servidor, No se ha obtenido respuesta");
      } else if (data.statusCode == HttpStatus.ok) {
        String body = utf8.decode(data.bodyBytes);
        final bodyJSON = jsonDecode(body);
        return bodyJSON;
      } else {
        print(
          "n\x1B[31mEl servidor ha respondido, pero se ha producido un código de error ${data.statusCode}",
        );
      }
      return null;
    } on SocketException {
      print(
        "\n\x1B[31mNo se pude conectar con el servidor $url. Comprueba el estado de la red, los DNS o la connexión al servidor a través de un navegador",
      );
      return null;
    } on FormatException {
      print("El formato esperado es incorrecto (Excepción FormatException)");
      return null;
    } catch (e) {
      print("Se ha producido el error: $e");
      return null;
    }
  }
}
