import 'package:frase/models/frase_model.dart';

class FraseController {
  String labelFrase = '';
  String labelAutor = '';

  void buscarFrase() async {
    // Chamar o método fetchFrase do modelo FraseModel para obter os dados da frase

    FraseModel frase = await FraseModel.fetchFrase();
    labelFrase = frase.frase;
    labelAutor = frase.autor;

  }
}
