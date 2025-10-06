import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier{

  List<Message> messageList = [
    Message(text: 'Hola amor!', fromWho: FromWho.me),
    Message(text: 'Ya regresaste del trabajo?', fromWho: FromWho.me)
  ];

  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  void sendMessage(String text){

    if(text.isEmpty) return;

    final Message message = Message(text: text, fromWho: FromWho.me);
    messageList.add(message);

    if(text.endsWith('?')) {
      hisReplay();
    }
    
    //es como decirle a flutter que algo cambio y que notifique a todos los que estan escuchando
    notifyListeners();

    //hacemos scroll
    moveScrollToBottom();
  }

  Future<void> moveScrollToBottom() async{

      await Future.delayed(Duration(milliseconds: 100));//le damos un tiempo de espera

      chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent, //hasta donde debe bajar
      duration: Duration(milliseconds: 300), 
      curve: Curves.easeOut);//animación del scroll
  }

  Future<void> hisReplay() async{
    final hisMessage = await getYesNoAnswer.getAnswer();
    messageList.add(hisMessage);
    //es como decirle a flutter que algo cambio y que notifique a todos los que estan escuchando
    notifyListeners();

       //hacemos scroll
    moveScrollToBottom();
  }
}