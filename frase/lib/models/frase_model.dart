import 'dart:convert';
 
import 'package:http/http.dart' as http;
 
class FraseModel {
  final String frase;
  final String autor;
 
  FraseModel({required this.frase, required this.autor});
 
  factory FraseModel.fromJson(Map<String, dynamic> json) {
    return FraseModel(
      frase: json['frase'] as String,
      autor: json['autor'] as String,
    );
  }
 
  static Future<FraseModel> fetchFrase() async {
    final response = await http.get(Uri.parse('https://estevaorada.com/aulas/api/frases/'));
 
    if (response.statusCode == 200) {
      return FraseModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load frase');
    }
  }
}
 
 