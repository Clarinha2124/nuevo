import 'package:flutter/material.dart';

void main() => runApp (const app());


class app extends StatelessWidget {
  const app ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const initialScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class initialScreen extends StatefulWidget{
  const initialScreen({super.key});

  @override
  State<StatefulWidget> createState() =>  _InitialScreenState();
  }


class _InitialScreenState extends State {

  String _textField = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Color(0000000),
        title: Text('Bhaskara Calculator')
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[

          Text(_textField),
        
          Padding(padding : const EdgeInsets.symmetric(
            vertical:10,),
          ),
          TextField(
            onChanged: (value){
             setState(() {
               _textField = value;
             });
          },
          decoration:InputDecoration(
            label:Text('Entre com o nome'), border:OutlineInputBorder()),
          ),

          ElevatedButton(
            onPressed: () {

            },
            child: Icon(Icons.home)
          ),
        ],

      ),
    );
  }

}