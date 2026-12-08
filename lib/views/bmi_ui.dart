// ignore_for_file: sort_child_properties_last

import 'package:material_ui/material_ui.dart';

class BmiUi extends StatefulWidget {
  const BmiUi({super.key});

  @override
  State<BmiUi> createState() => _BmiUiState();
}

class _BmiUiState extends State<BmiUi> {
  // สร้างตัวควบคุม TextField สำหรับน้ำหนักและส่วนสูง
  TextEditingController weightCtrl = TextEditingController();
  TextEditingController heightCtrl = TextEditingController();

  // สร้างตัวแปรสำหรับเก็บค่า BMI ที่จะแสดงผลบนหน้าจอ
  String bmiShowValue = '0.00';

  // สร้างตัวแปรสำหรับเก็บข้อความการแปรผลจากค่า BMI
  String bmiShowResult = 'การแปรผล';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(55),
          child: Center(
            child: Column(
              children: [
                Text(
                  'คำนวณหาค่าดัชนีมวลกาย (BMI)',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                Image.asset(
                  'assets/images/bmi.png',
                  width: MediaQuery.of(context).size.width * 0.35,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'น้ำหนัก (kg.)',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.045,
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.01,
                ),
                TextField(
                  controller: weightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'กรอกน้ำหนักของคุณ',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ส่วนสูง (cm.)',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.045,
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.01,
                ),
                TextField(
                  controller: heightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'กรอกส่วนสูงของคุณ',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.028,
                ),
                ElevatedButton(
                  onPressed: () {
                    // Validate UI ผู้ใช้ป้อนข้อมูลครบหรือยัง ถ้ายังก็จะแสดงข้อความแจ้งเตือน ใช้ SnackBar
                    if (weightCtrl.text.isEmpty || heightCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                          duration: Duration(seconds: 2),
                          backgroundColor: Colors.red,
                        ),
                      );

                      return; //ให้ออกจากการทำงาน โดยที่ไม่ต้องทำอะไรต่อ
                    }

                    // คำนวณ BMI
                    // เริ่มจากแปลงจากสิ่งที่ผู้ใช้ป้อนให้เป็นตัวเลข
                    double weight = double.parse(weightCtrl.text);
                    double height = double.parse(heightCtrl.text) /
                        100; // แปลงเป็นตัวเลขเสร็จก็หาร100 เพื่อแปลง cm เป็น m
                    
                    // คำนวณ
                    double bmi = weight / (height * height);
                    
                    // แสดงผลที่ได้จากการคำนวณที่หน้าจอ
                    setState(() {
                      bmiShowValue = bmi.toStringAsFixed(2);
                    });
                    
                    // แสดงผลการแปรผลจากค่า BMI ที่คำนวณได้
                    setState(() {
                      if (bmi < 18.5) {
                        bmiShowResult = 'น้ำหนักต่ำกว่าเกณฑ์';
                      } else if (bmi <= 22.9) {
                        bmiShowResult = 'น้ำหนักสมส่วน';
                      } else if (bmi <= 24.9) {
                        bmiShowResult = 'น้ำหนักเกิน';
                      } else if (bmi <= 29.9) {
                        bmiShowResult = 'โรคอ้วนระดับ 1';
                      } else {
                        bmiShowResult = 'โรคอ้วนระดับ 2';
                      }
                    });
                  },
                  child: Text(
                    'คำนวณ BMI',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.045,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      MediaQuery.of(context).size.height * 0.07,
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.015,
                ),
                ElevatedButton(
                  onPressed: () {
                    // ล้างข้อมูล เคลียหน้าจอให้เหมือนกับตอนเริ่มต้น
                    setState(() {
                      weightCtrl.clear();
                      heightCtrl.clear();
                      bmiShowValue = '0.00';
                      bmiShowResult = 'การแปรผล';
                    });
                  },
                  child: Text(
                    'ล้างข้อมูล',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.045,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      MediaQuery.of(context).size.height * 0.07,
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.025,
                ),
                // แสดงผล BMI
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * 0.18,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.green[100],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'BMI',
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        bmiShowValue,
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.1,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      Text(
                        bmiShowResult,
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
