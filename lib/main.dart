import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              CustomPaint(
                size: Size(300, 200),
                painter: IndiaFlagPainter(),
              ),
              SizedBox(height: 20,),
              CustomPaint(
                size: Size(300, 200),
                painter: IndiaFlagPainter1(),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class IndiaFlagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Top Orange Stripe
    final orange = Paint()..color = Colors.orange;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height / 3),
      orange,
    );
    final orange1 = Paint()..color = Colors.red;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height / 3),
      orange1,
    );

    // Middle White Stripe
    final white = Paint()..color = Colors.white;
    canvas.drawRect(
      Rect.fromLTWH(0, size.height / 3, size.width, size.height / 3),
      white,
    );

    // Bottom Green Stripe
    final green = Paint()..color = Colors.green;
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 2 / 3, size.width, size.height / 3),
      green,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
// class IndiaFlagPainter1 extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     // Circle
//     final paint = Paint()
//       ..color = Colors.red
//       ..style = PaintingStyle.fill;
//
//     canvas.drawCircle(
//       Offset(size.width/2, size.height/2),
//       80,
//       paint,
//     );
//
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
class IndiaFlagPainter1 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Line
    final p = Paint()
      ..color = Colors.blue
      ..strokeWidth = 4;

    canvas.drawLine(
      Offset(0, 0),
      Offset(size.width, size.height),
      p,
    );


  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
