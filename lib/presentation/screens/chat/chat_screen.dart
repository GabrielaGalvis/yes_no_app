import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/his_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi amor ❤️'),
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSRv65bJ531MZxueuFld3iEhbcA7R5SdyK3fA&s',
            ),
          ),
        ),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatefulWidget {
  
  @override
  State<_ChatView> createState() => _ChatViewState();
}

/*WidgetsBindingObserver con Con esto le decimos a Flutter: "Este widget quiere escuchar eventos del sistema como cuando cambia 
el tamaño de la pantalla, aparece el teclado, etc." */
//es necesario cambiar de stateless a statefull porque WidgetsBindingObserver trabaja con los estados del ciclo de vida del widget
// y  stateless no tiene estados de ciclo de vida pero statefull si
class _ChatViewState extends State<_ChatView> with WidgetsBindingObserver {

//Nos registramos al iniciar y nos removemos al destruir el widget para evitar fugas de memoria.
    @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); //lo registra como observador
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); //quita el registro  como observador
    super.dispose();
  }

@override
  void didChangeMetrics() {//detecta cuándo se abre el teclado
    final bottomInset = View.of(context).viewInsets.bottom;
    
    // Si el teclado se abrió (hay un inset)
    if (bottomInset > 0.0) {
      final chatProvider = context.read<ChatProvider>();
      chatProvider.moveScrollToBottom();
   
    }
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              //Consumer se usa para escuchar cambios en un objeto de estado y reconstruir solo la parte de la interfaz 
              //que depende de ese estado. (puedes asegurarte de que solo el fragmento específico del árbol de widgets 
              //que necesita reconstruirse lo haga)
              child: Consumer<ChatProvider>(
                builder: (context,chatProvider,child) {
                  return ListView.builder(
                    controller: chatProvider.chatScrollController,
                    itemCount: chatProvider.messageList.length,
                    itemBuilder: _buildMessage  
                  );
                }
              ),
            ),
            MessageFieldBox(onValue: (value){
              final chatProvider = context.read<ChatProvider>();
              chatProvider.sendMessage(value);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildMessage(BuildContext context, int index) {

    //usamos read porque ya usamos el watch para que el index detecte los cambios por lo que aca solo los leemos
    final chatProvider = context.read<ChatProvider>();


    final message = chatProvider.messageList[index];
    return message.fromWho == FromWho.his ? HisMessageBubble(message: message,) : MyMessageBubble(message: message);
  }
}
