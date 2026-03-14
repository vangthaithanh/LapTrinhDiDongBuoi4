import 'package:flutter/material.dart';
class Bai1 extends StatelessWidget {
  const Bai1({super.key});

  Widget button(Widget child, {color}){
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(5),
        height: 70,
        child: ElevatedButton(
          onPressed:() {},
          style: ElevatedButton.styleFrom( backgroundColor: color ?? Colors.white,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child:  child is Text ? Text(child.data!, style: const TextStyle(fontSize: 24),) : child,
        ),
      ),
    );
    }
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
        backgroundColor: Colors.grey[100],
          title: const Text("Standard"),
          actions: const [
            Padding( padding:EdgeInsets.only(right: 10) ,child: Icon(Icons.history),)
          ],
        ),
      drawer: Drawer(
      child: ListView(
      children: const [
      ListTile(
      title: Text("Caculator"),
      ),
      ListTile(
      leading: Icon(Icons.calculate),
      title: Text("Standard"),
      ),

      ListTile(
      leading: Icon(Icons.science),
      title: Text("Scientific"),
      ),

      ListTile(
      leading: Icon(Icons.show_chart),
      title: Text("Graphing"),
      ),

      ListTile(
      leading: Icon(Icons.code),
      title: Text("Programmer"),
      ),

      Divider(),
      ListTile(
      leading: Icon(Icons.history),
      title: Text("History"),
      ),

      ListTile(
      leading: Icon(Icons.settings),
      title: Text("Settings"),
      ),
      ],
      ),
      ),
      body: Column(
      children: [
      Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.fromLTRB(0, 80, 40, 80),
      child: const Text(
      "0",
      style: TextStyle(
      fontSize: 50,
      fontWeight: FontWeight.bold,
      ),
      ),
      ),
      Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
      Text("MC"),
      Text("MR"),
      Text("M+"),
      Text("M-"),
      Text("MS"),
      ],
      ),
      const SizedBox(height: 15),
      Row(children: [button(Text("%")), button(Text("CE")), button(Text("C")), button(Icon(Icons.backspace))]),
      Row(children: [button(Text("1/x")), button(Text("x\u00B2")), button(Text("\u221Ax")), button(Text("\u00F7"))]),
      Row(children: [button(Text("7")), button(Text("8")), button(Text("9")), button(Text("x"))]),
      Row(children: [button(Text("4")), button(Text("5")), button(Text("6")), button(Text("_"))]),
      Row(children: [button(Text("1")), button(Text("2")), button(Text("3")), button(Text("+"))]),
      Row(children: [button(Text("+/_")), button(Text("0")), button(Text(".")), button(Text("="),color: Colors.blue)]),
      ],
      ),
      );
      throw UnimplementedError();
    }
}