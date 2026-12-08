import 'package:flutter_body_health_calculator_app/views/about_ui.dart';
import 'package:flutter_body_health_calculator_app/views/bmi_ui.dart';
import 'package:flutter_body_health_calculator_app/views/bmr_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  // สร้างตัวแปรเก็บ index ของ item ที่เลือก
  int? selectedIndex = 1;

  // สร้างตัวแปรเก็บหน้าจอทั้ง 3 จอเพื่อใช้กับ body
  // ตัวแปรที่เป็น List จะมี index number กำกับ
  List<Widget> subPages = [
    BmiUi(),
    AboutUi(),
    BmrUi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // แสดง AppBar
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      // แสดง BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          // เอาค่า index ที่ส่งมาให้ value ไปกำหนดให้กับ selectedIndex
          // *** โค้ดที่มีผลต่อการแสดงผลบนหน้าจอ ต้องเขียนอยู่ใน setState() ***
          setState(() {
            selectedIndex = value;
          });
        },
        currentIndex: selectedIndex!,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: const Color.fromARGB(255, 188, 170, 146),
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.heartCircleCheck),
            label: 'BMR',
          ),
        ],
      ),
      // แสดงส่วนของ body ที่มี 3 หน้าจอย่อย
      body: subPages[selectedIndex!],
    );
  }
}
