Gesher — Android Settings UI preview
====================================

הבדיקה מיועדת למחשב Windows 10/11 שבו גשר מותקן ופועל.

1. חלץ את כל קובצי חבילת ה-ZIP לתיקייה אחת.
2. סגור את לוח הבקרה של גשר אם הוא פתוח.
3. לחץ פעמיים על Install-Preview.cmd.
4. הקבצים המקוריים יגובו, ולאחר העדכון ייפתח לוח הבקרה.
5. בדוק את המסך הראשי, ההגדרות, רשימת האפליקציות והחלונות הקופצים.
6. כדי לחזור לגרסה המקורית, סגור את לוח הבקרה ולחץ Restore-Original.cmd.

ההתקנה נוגעת רק בארבעה קובצי ממשק ב:
%LOCALAPPDATA%\Programs\Gesher
ואינה משנה את האפליקציות, הנתונים האישיים או קובצי הריצה של Android.

למי שהתקין בתיקייה אחרת:
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\install-preview.ps1 -GesherDir "D:\MyGesher"
ולהחזרה:
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\install-preview.ps1 -Restore -GesherDir "D:\MyGesher"

חשוב: זו תצוגת ניסוי של הממשק בלבד, לא גרסת EXE מלאה.
עיצוב החלונות המקוריים של Win32 (כולל חלק מחלונות ההרשאות) דורש בנייה מלאה של גשר.
לא נפתח PR.
