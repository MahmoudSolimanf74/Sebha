import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0; // عداد كل مجموعة (0 - 33)
  int group = 0; // المجموعة الحالية (0: سبحان الله، 1: الحمد لله، 2: الله أكبر)
  int totalCount = 0; // العداد الكلي (1 - 100)

  List<String> phrases = [
    "سُبْحَانَ اللَّهِ",
    "الْحَمْدُ لِلَّهِ",
    "اللَّهُ أَكْبَرُ",
  ];
  String finalPhrase =
      "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ، وَعَلَى آلِ مُحَمَّدٍ، كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ، وَعَلَى آلِ إِبْرَاهِيمَ، إِنَّكَ حَمِيدٌ مَجِيدٌ. اللَّهُمَّ بَارِكْ عَلَى مُحَمَّدٍ، وَعَلَى آلِ مُحَمَّدٍ، كَمَا بَارَكْتَ عَلَى إِبْرَاهِيمَ، وَعَلَى آلِ إِبْرَاهِيمَ، فِي الْعَالَمِينَ إِنَّكَ حَمِيدٌ مَجِيدٌ.";

  void incrementCounter() {
    setState(() {
      totalCount++;

      if (totalCount == 100) {
        // وصل للصلاة
        return;
      }

      counter++;

      if (counter == 33) {
        counter = 0;
        group = (group + 1) % phrases.length;
      }
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
      group = 0;
      totalCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isFinal = totalCount == 99;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFF3E5F5),
        appBar: AppBar(
          title: Text(
            "المسبحة الإلكترونية",
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue[400],
          elevation: 4,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: resetCounter,
          backgroundColor: Colors.deepPurple,
          tooltip: 'تصفير العداد',
          child: Icon(Icons.refresh, color: Colors.white),
        ),
        body: Column(
          children: [
            SizedBox(height: 60),
            Center(
              child: Text(
                totalCount == 100
                    ? "انتهيت من 100 تسبيحة"
                    : isFinal
                    ? finalPhrase
                    : phrases[group],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            Spacer(),
            Text(
              totalCount < 100
                  ? "العدد الكلي: $totalCount / 100"
                  : "اضغط تصفير للبدء من جديد",
              style: TextStyle(fontSize: 20, color: Colors.black87),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: totalCount < 100 ? incrementCounter : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: totalCount < 100 ? Colors.blue : Colors.grey,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                elevation: 5,
              ),
              child: Text(
                totalCount < 99
                    ? "تسبيح"
                    : (totalCount == 99 ? "الصلاة" : "تم"),
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
