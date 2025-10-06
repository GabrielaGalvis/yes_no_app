import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/screens/chat/chat_screen.dart';
import 'package:yes_no_app/config/theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //con esto se crea el chat provider a nivel global de la ubicacion para que cualquier widget hijo pueda consultar
    //la informacion
    return MultiProvider(
      //usamos el guión bajo _ cuando no vamos a usar ese parámetro o argumento.
      providers: [ChangeNotifierProvider(create: (_) => ChatProvider())], //usamos guion bajo porque deberia ser (context) pero como no vamos a usar el 
      //context entonces por eso no lo colocamos
      child: MaterialApp(
        title: 'Yes no app',
        debugShowCheckedModeBanner: false,
        theme: AppTheme(colorSelected: 6).theme(),
        home: ChatScreen()
      ),
    );
  }
}