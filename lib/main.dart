import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GitHub Perfil',
      theme: ThemeData.dark(
      ),
      home: Scaffold(
        drawer: Drawer(
          child: Center(
            child: Column(
              children: [
                UserAccountsDrawerHeader(currentAccountPicture: CircleAvatar(backgroundImage: NetworkImage('images/fotoPerfil.png',)) ,accountName: Text('Rafael Santos'), accountEmail: Text('Rafasantos@github.com')),
                ListTile(leading: Icon(Icons.people),title: Text('Perfil'),),
                ListTile(leading: Icon(Icons.book),title: Text('Repositories'),),
                ListTile(leading: Icon(Icons.star), title: Text('Favoritos'),)
              ],
            )
          )
        ),
        appBar: AppBar(title: Text('GitHub Perfil')),
        body: const SingleChildScrollView(
          child:Center( child: Column(
            children: [
              CircleAvatar(backgroundImage: NetworkImage('images/fotoPerfil.png',)),
              Text('Rafael Santos', style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),),
              Text('RafaSantos',),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map) ,
                Text('Brazil, São Paulo, SP'),
            ],),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mail),
                Text('Rafasantos@github.com')]),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Icon(Icons.people),
              Text('32 Seguidores 20 Seguindo')]),
          ],
          ),
        ),
        )
      ),
      
    );
  }
}

