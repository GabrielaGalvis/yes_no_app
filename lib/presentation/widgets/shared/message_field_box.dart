import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {

// no es un método, sino una variable que representa una función. La notación ValueChanged<String> es un tipo especial de función
// en Flutter que toma un solo argumento de tipo String
  final ValueChanged<String> onValue;
  const MessageFieldBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {

    final textController = TextEditingController();
    final focusNode = FocusNode();
    
    final  outlineInputBorder = UnderlineInputBorder(
          borderSide: BorderSide(
            color:Colors.transparent
          ),
          borderRadius: BorderRadius.circular(40)
    );

    final InputDecoration inputDecoration = InputDecoration(
      hintText: 'End your message with a "?"',
        enabledBorder: outlineInputBorder,
        focusedBorder: outlineInputBorder,
        filled: true,
        suffixIcon: IconButton(
          onPressed: (){
            final textValue = textController.value.text; //obtiene el valor del input al presionar el icono de enviar
            onValue(textValue);
            textController.clear(); //limpia el input
          }, 
          icon: Icon(Icons.send_outlined)
      )
    );

    return TextFormField(
      controller: textController,
      focusNode: focusNode,
      decoration: inputDecoration,
      onTapOutside: (event) {
        focusNode.unfocus(); //al hacer tap a fuera del teclado quita el focus
      },
      /*onChanged: (value) {
        print('changed: $value');
      },*/
      onFieldSubmitted: (value) {
        onValue(value);
        textController.clear();
        focusNode.requestFocus();//permite que despues de presionar enter siga teniendo el foco en el input
      },
    );
  }
}