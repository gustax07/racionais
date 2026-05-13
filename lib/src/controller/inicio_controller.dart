
import 'package:racionais/src/model/frase_model.dart';

class InicioController {

  Future<FraseModel> getFrase() async {
    FraseModel fraseModel = await FraseModel().getFrase();

    return fraseModel;
  }
  
}