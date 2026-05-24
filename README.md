# Rhyme Finder App 🎵

אפליקציית Flutter למציאת מילים מתחרזות באנגלית באמצעות API חיצוני.

## תיאור הפרויקט
האפליקציה מאפשרת למשתמש להקליד מילה באנגלית ולקבל רשימת מילים שמתחרזות איתה.

הפרויקט משתמש ב־Datamuse API לקבלת הנתונים בזמן אמת.

## API בשימוש
https://api.datamuse.com/words?rel_rhy=

## טכנולוגיות
- Flutter
- Dart
- HTTP Requests
- REST API
- JSON Parsing

## פיצ'רים
- חיפוש מילים מתחרזות
- טעינת נתונים בזמן אמת
- עיצוב מודרני עם Gradient
- רשימת תוצאות דינמית
- אנימציות ועיצוב Material 3

## איך להריץ את הפרויקט

1. התקנת Flutter
2. הרצת הפקודה:

```bash
flutter pub get
הפעלת הפרויקט:
flutter run
מבנה הפרויקט
main.dart — הקוד הראשי של האפליקציה
fetchRhymes() — פונקציה שמביאה נתונים מה־API
ListView.builder — מציג את רשימת החרוזים
דוגמה לשימוש

המשתמש מקליד:

blue

האפליקציה מציגה:

true
shoe
glue
flew