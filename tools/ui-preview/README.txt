Gesher — Android Settings UI preview
====================================

הבדיקה מיועדת למחשב Windows 10/11 שבו גשר מותקן ופועל.

1. חלץ את כל קובצי חבילת ה-ZIP לתיקייה אחת.
2. סגור את לוח הבקרה של גשר אם הוא פתוח.
3. לחץ פעמיים על Install-Preview.cmd (החלון השחור יישאר פתוח עד סגירת לוח הבקרה).
4. הקבצים המקוריים יגובו, מחרוזות תרגום חסרות יושלמו והלוח יופעל ישירות בחלון PowerShell עם שגיאות גלויות.
5. אם העיצוב כבר הותקן ואתה רוצה רק לפתוח את הלוח, לחץ Open-Preview.cmd.
6. אם חלון הלוח לא נפתח, קרא את השגיאה בחלון הפקודה ושלח את צילום המסך שלה.
7. יומן האבחון נשמר בתיקיית Temp של Windows תחת Gesher-Android-Preview/launch-diagnostics.log.
8. כדי לחזור לגרסה המקורית, סגור את לוח הבקרה ולחץ Restore-Original.cmd.

ההתקנה נוגעת בארבעה קובצי ממשק, ובמקרה הצורך מוסיפה מחרוזות תרגום חסרות ל-ui-messages.json ב:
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

תיקון השגיאה Unknown Gesher UI text: חבילת הבדיקה כוללת גם ui-messages.json מעודכן.
בעת התקנה על גשר קיים יתווספו רק מפתחות חסרים (עברית ואנגלית), ללא החלפת התרגומים הקיימים.
Restore-Original.cmd מחזיר את הקובץ המקורי מהגיבוי גם כשחבילת הבדיקה הקודמת לא גיבתה תרגומים.

Android shell: Home opens the launcher, Settings opens the Control Center,
and Back/Home/Recents navigate within one window. App info is shown inline.
Recents shows real visible Gesher app windows only. The small X requests a
normal WM_CLOSE after checking the window belongs to this Gesher installation;
it never force-stops an Android process. Some background tasks have no window.
