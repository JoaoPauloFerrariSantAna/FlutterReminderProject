import 'package:client/core/constants/buttons.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/default/default_app_bar.dart';
import 'package:flutter/material.dart';

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({ super.key });

  Column buildContent()
  {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        new Container(
          padding: EdgeInsets.all(defaultPaddingAmount),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Você sempre foi chamado de 'esquecido'?"
              ),
              const Text(
                "Ou já se esqueceu de algum compromisso?"
              ),
              const Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                "Eu lhe aviso que estes dias acabaram, problemas em se esquecer de compromissos: não mais!"
              )
            ],
          ),
        ),
        new Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buttoms[0],
              SizedBox(width: defaultHeightAmount * 2),
              buttoms[1]
            ]
          )
        )
      ]
    );
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBarDefault(title: "Index"),
      body: buildContent()
    );
  }
}