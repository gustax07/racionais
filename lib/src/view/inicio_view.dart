import 'package:flutter/material.dart';
import 'package:racionais/src/controller/inicio_controller.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  var controller = InicioController();
  var frase = 'Pressione o botão para gerar uma frase aleatória';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gerador de Frases - Racionais')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                child: Image.asset('assets/images/logo.png', width: 200, height: 200, fit: BoxFit.cover, alignment: Alignment.center),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                child: Text(
                  'Gerar uma frase aleatória',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      controller.getFrase().then((value) => frase = value.frase!, onError: (erro) => frase = erro.toString());
                    });
                  },
                  label: Text('Gerar Frase', style: TextStyle(fontSize: 18)),
                  icon: Icon(Icons.refresh),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey, width: 1)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      frase, textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
