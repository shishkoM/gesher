Gesher — Android Settings UI preview
====================================

הבדיקה מיועדת למחשב Windows 10/11 שבו גשר מותקן ופועל.

1. חלץ את כל קובצי חבילת ה-ZIP לתיקייה אחת.
2. סגור את לוח הבקרה של גשר אם הוא פתוח.
3. לחץ פעמיים על Install-Preview.cmd (החלון השחור יישאר פתוח עד סגירת לוח הבקרה).
4. הקבצים המקוריים יגובו והלוח יופעל ישירות בחלון PowerShell עם שגיאות גלויות.
5. אם העיצוב כבר הותקן ואתה רוצה רק לפתוח את הלוח, לחץ Open-Preview.cmd.
6. אם חלון הלוח לא נפתח, קרא את השגיאה בחלון הפקודה ושלח את צילום המסך שלה.
7. יומן האבחון נשמר בתיקיית Temp של Windows תחת Gesher-Android-Preview/launch-diagnostics.log.
8. כדי לחזור לגרסה המקורית, סגור את לוח הבקרה ולחץ Restore-Original.cmd.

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

פתרון תקלות: אם הפקודה חוזרת מיד בלי שגיאה, ייתכן שכבר פתוח לוח בקרה של גשר.
סגור את חלון לוח הבקרה (גם אם הוא מאחורי חלונות אחרים), והפעל שוב Open-Preview.cmd.
