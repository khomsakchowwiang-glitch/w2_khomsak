import 'package:flutter/material.dart';

class Rectangle extends StatefulWidget {
  const Rectangle({super.key});
  @override
  State<Rectangle> createState() => RectangleState();
}

class RectangleState extends State<Rectangle> {

  //พื้นที่สี่เหลี่ยม = กว้าง * ยาว
  //Output = Inout * Input
  //

  int _width = 0;
  int _lenght = 0;
  int _area = 0;

  TextEditingController _widthCtrl = TextEditingController();
  TextEditingController _lenghtCtrl = TextEditingController();

  void _calReg(){

    _width = int.tryParse(_widthCtrl.text) ?? 0;
    _lenght = int.tryParse(_lenghtCtrl.text) ?? 0;

    setState(() {
      _area = _width * _lenght;
    });

  }

  final InputDecoration _textFieldStyle = InputDecoration(
    filled: true,
    fillColor: Colors.black,
      border:  OutlineInputBorder(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("คำนวณพื้นที่สี่เหลี่ยม"), centerTitle: true,),
      body: Column(children: [
        SizedBox(height: 30),
        Text("กว้าง $_width  ม. ยาว $_lenght ม. พื้นที่คือ $_area ตร.ม."),
        SizedBox(height: 20,),
        TextField(
          controller: _widthCtrl,
          keyboardType: TextInputType.number,
          decoration: _textFieldStyle.copyWith(label: Text("ความกว้าง")),
          ),
        SizedBox(height: 20,),
        TextField(
          controller: _lenghtCtrl,
          keyboardType: TextInputType.number,
          decoration: _textFieldStyle.copyWith(label: Text("ความยาว")),
        ),
        SizedBox(height: 15,),
        ElevatedButton(onPressed: ()=> _calReg(), child: Text('คำนวณ'))
      ],),
    );
  }
}
