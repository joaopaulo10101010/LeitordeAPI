import 'class/tb_usuario.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

void main(){
  runApp(const MaterialApp(home: ListaHome(),debugShowCheckedModeBanner: false,));
}

class ListaHome extends StatefulWidget {
  const ListaHome({super.key});

  @override
  State<ListaHome> createState() => _ListaHomeState();
}

class _ListaHomeState extends State<ListaHome> {

  List<dynamic> usuarios = [];
  List<Tb_usuario> tb_usuario = [];
  List<Widget> cards = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BuscaUsuario();
  }

  void BuscaUsuario() async{
    final url = Uri.parse("http://localhost:8080/usuarios");
    http.Response response = await http.get(url);
    if(response.statusCode == 200){
      setState(() {
        usuarios = json.decode(response.body);
        usuarios.forEach((user){
            tb_usuario.add(new Tb_usuario(user['id_usuario'],user['cpf_cli'],user['usuario_cli'],user['senha_cli'],user['img_caminho'],user['cargo_cli'],));
        });

        tb_usuario.forEach((a){cards.add(a.Mostrar());});

      });

    }else{
       throw Exception("Erro ao carregar os dados");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Usuarios no Banco"),backgroundColor: Colors.blue,),
      body: Column(children: cards),
      );
  }
}


