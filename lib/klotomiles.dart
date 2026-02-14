import 'package:flutter/material.dart';

class KiloToMiles extends StatefulWidget {
  const KiloToMiles({super.key});

  @override
  State<KiloToMiles> createState() => _KiloToMilesState();
}

class _KiloToMilesState extends State<KiloToMiles> {

  int _kilometers = 0;

  int _miles = 0;

  final TextEditingController _kiloCtrl = TextEditingController();

  @override
  void dispose() {
    _kiloCtrl.dispose();
    super.dispose();
  }

  void _convert() {
  
    _kilometers = int.tryParse(_kiloCtrl.text) ?? 0;

    setState(() {
      
      double resultInMiles = _kilometers / 1.60934;
      _miles = resultInMiles.round();
    });

    // ซ่อนแป้นพิมพ์
    FocusScope.of(context).unfocus();
  }

  
  final InputDecoration _textFieldStyle = const InputDecoration(
    border: OutlineInputBorder(),
    contentPadding: EdgeInsets.all(15),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("แปลง กิโลเมตร เป็น ไมล์"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
          
            Text(
              "$_kilometers กิโลเมตร เท่ากับ $_miles ไมล์ (โดยประมาณ)",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

        
            TextField(
              controller: _kiloCtrl,
              keyboardType: TextInputType.number, // จำกัดให้เป็นตัวเลขเท่านั้น
              decoration: _textFieldStyle.copyWith(
                labelText: "จำนวนกิโลเมตร",
                hintText: "กรอกตัวเลขจำนวนเต็ม",
              ),
              onSubmitted: (value) => _convert(),
            ),

            const SizedBox(height: 20),

            
            ElevatedButton(
              onPressed: _convert,
              child: const Text('แปลงหน่วย'),
            ),

            const SizedBox(height: 20),

            const Text(
              'หมายเหตุ: การแปลงเป็นตัวเลขเต็ม (int) อาจทำให้ค่ามีความคลาดเคลื่อนเล็กน้อย',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}