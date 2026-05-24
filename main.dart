import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'מילון חרוזים',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const RhymeGeneratorScreen(),
    );
  }
}

class RhymeGeneratorScreen extends StatefulWidget {
  const RhymeGeneratorScreen({super.key});

  @override
  State<RhymeGeneratorScreen> createState() => _RhymeGeneratorScreenState();
}

class _RhymeGeneratorScreenState extends State<RhymeGeneratorScreen> {
  List<String> rhymesList = [];
  bool isLoading = false;
  
  Future<void> fetchRhymes(String word) async {
    if (word.isEmpty) return;
    
    setState(() {
      isLoading = true;
      rhymesList = [];
    });

    final url = 'https://api.datamuse.com/words?rel_rhy=$word';
    
    try {
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        
        setState(() {
          rhymesList = data.map((item) => item['word'].toString()).toList();
        });
      }
    } catch (e) {
      print("שגיאה בחיבור לשרת");
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // כאן אנחנו יוצרים רקע של מעבר צבעים (גרדיאנט) ססגוני
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF8E2DE2), // סגול בהיר
              Color(0xFF4A00E0), // סגול עמוק
            ],
          ),
        ),
        child: SafeArea( // מוודא שהתוכן לא עולה על שעון האייפון למעלה
          child: Column(
            children: [
              // כותרת האפליקציה
              Padding(
                padding: const EdgeInsets.only(top: 30.0, bottom: 20.0),
                child: Text(
                  'מוצא החרוזים',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(0, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
              
              // תיבת החיפוש המודרנית (מרחפת)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ]
                  ),
                  child: TextField(
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    onSubmitted: (value) {
                      fetchRhymes(value);
                    },
                    decoration: InputDecoration(
                      // כאן תיקנתי את המשפט לבקשתך!
                      hintText: 'הקלידו מילה ולחצו אנטר במקלדת',
                      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                      prefixIcon: const Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Icon(Icons.search, color: Colors.deepPurple, size: 28),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              
              // אזור התוצאות (משטח לבן מעוגל שעולה מלמטה)
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF8F9FA), // צבע רקע לבן-אפרפר יוקרתי
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                    child: isLoading
                        ? const Center(
                            child: CircularProgressIndicator(color: Colors.deepPurple),
                          )
                        : rhymesList.isEmpty
                            // מה שמוצג כשהמסך ריק
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.library_music_rounded, size: 80, color: Colors.deepPurple.withOpacity(0.2)),
                                  const SizedBox(height: 16),
                                  Text(
                                    '...התוצאות יופיעו כאן',
                                    style: TextStyle(fontSize: 18, color: Colors.grey[500], fontWeight: FontWeight.w500),
                                  ),
                                ],
                              )
                            // הרשימה המעוצבת של התוצאות
                            : ListView.builder(
                                padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
                                itemCount: rhymesList.length,
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.purple.withOpacity(0.08),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                      // אייקון נוצץ בצד שמאל
                                      leading: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.amber.withOpacity(0.15),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(Icons.auto_awesome, color: Colors.amber, size: 24),
                                      ),
                                      // המילה עצמה
                                      title: Text(
                                        rhymesList[index],
                                        style: const TextStyle(
                                          fontSize: 20, 
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      // חץ קטן ימינה לאווירה של אפליקציה
                                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.black26),
                                    ),
                                  );
                                },
                              ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}