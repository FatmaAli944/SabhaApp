import 'package:flutter/material.dart';

void main() {
  runApp(SebhaApp());
}

class SebhaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SebhaScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SebhaScreen extends StatefulWidget {
  @override
  _SebhaScreenState createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  // العدادات الخاصة بكل ذكر
  int subhanAllahCount = 0;
  int alhamdulillahCount = 0;
  int allahuAkbarCount = 0;

  // النص الحالي وعدده
  String currentZikr = "الله أكبر";
  int currentCount = 0;

  void updateZikr(String zikr) {
    setState(() {
      // تغيير الذكر الحالي
      currentZikr = zikr;

      // تحديث العدّاد حسب الذكر المختار
      if (zikr == "سبحان الله") {
        subhanAllahCount++;
        currentCount = subhanAllahCount;
      } else if (zikr == "الحمد لله") {
        alhamdulillahCount++;
        currentCount = alhamdulillahCount;
      } else if (zikr == "الله أكبر") {
        allahuAkbarCount++;
        currentCount = allahuAkbarCount;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("سبحه الكترونيه", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.blue.shade50,
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentZikr,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              "$currentCount",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                zikrButton("سبحان الله"),
                zikrButton("الحمد لله"),
                zikrButton("الله أكبر"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // دالة لإنشاء الأزرار بشكل منسق
  Widget zikrButton(String text) {
    return ElevatedButton(
      onPressed: () => updateZikr(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.teal,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 3,
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }
}