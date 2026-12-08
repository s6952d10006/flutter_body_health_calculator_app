// สวัสดี
// ลาก่อน
// ม.เอเชีย
// DTI-SAU
import 'package:flutter_body_health_calculator_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

//--------------------------------------------------------------------
void main() {
  runApp(
    FlutterBodyHealthCalculator(),
  );
}

//---------------------------------------------------------------------
class FlutterBodyHealthCalculator extends StatefulWidget {
  const FlutterBodyHealthCalculator({super.key});

  @override
  State<FlutterBodyHealthCalculator> createState() =>
      _FlutterBodyHealthCalculatorState();
}

class _FlutterBodyHealthCalculatorState
    extends State<FlutterBodyHealthCalculator> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreenUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
