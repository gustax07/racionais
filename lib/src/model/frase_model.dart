import 'package:http/http.dart' as http;

import 'dart:convert';

class FraseModel {
  String? frase;
  String? autor;

  FraseModel({this.frase, this.autor});

  FraseModel.fromJson(Map<String, dynamic> json) {
    frase = json['frase'];
    autor = json['autor'];
  }

  Future<FraseModel> getFrase() async {
    final response = await http.get(
      Uri.parse('https://estevaorada.com/aulas/api/frases/'),
    );
    if (response.statusCode == 200) {
      return FraseModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Falha ao carregar a frase');
    }
  }
}
