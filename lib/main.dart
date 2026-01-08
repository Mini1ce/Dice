import 'dart:math'; // ต้อง import เพื่อใช้ Random()
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Scaffold(
      body: DiceRoller(),
    ),
  ));
}

// สร้าง StatefulWidget เพื่อให้หน้าจอเปลี่ยนสถานะได้
class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  // สร้างตัวแปรเก็บชื่อรูปภาพเริ่มต้น
  var activeDice = 'assets/images/dice-1.png';

  // ฟังก์ชันสุ่มตัวเลขตามในรูปภาพของคุณ
  void rollDice() {
    setState(() {
      // สุ่มเลข 1-6
      var dice = Random().nextInt(6) + 1;
      // อัปเดตชื่อไฟล์รูปภาพ
      activeDice = 'assets/images/dice-$dice.png';
      print(activeDice); // แสดงชื่อไฟล์ใน console
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 251, 136, 255),
            Color.fromARGB(255, 255, 255, 255),
            Color.fromARGB(255, 64, 145, 252),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // จัดให้อยู่กึ่งกลางหน้าจอ
          children: [
            // แสดงรูปภาพลูกเต๋าตามตัวแปร activeDice
            Image.asset(
              activeDice,
              width: 200,
            ),
            const SizedBox(height: 20), // เพิ่มระยะห่างระหว่างรูปกับปุ่ม
            TextButton(
              onPressed: rollDice,
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
              child: const Text(
                'Roll the Dice',
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}