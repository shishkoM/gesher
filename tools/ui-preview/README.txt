Gesher Android-style Control Center for the official v0.3.5 release

REQUIRES Gesher runtime 0.3.5 or later with a compatible updater.
An older Control Center UI script from a prior preview is accepted if the
installed runtime and helper contracts are verified. Earlier runtimes remain unsupported.
This package adds the Android-styled UI over the v0.3.5 implementation, keeping
new accounts, storage-drive selection, sponsorship and secure update verification.

תיקון תאימות: התקנה מעל ממשק ישן תתאפשר אם מנוע Gesher הוא 0.3.5 ומעלה
ופונקציות העזר החדשות נמצאו. אין עקיפה של דרישת המנוע או של הגיבוי.

Gesher — Android Settings UI preview
====================================

הבדיקה מיועדת למחשב Windows 10/11 שבו גשר מותקן ופועל.

1. חלץ את כל קובצי חבילת ה-ZIP לתיקייה אחת.
2. סגור את לוח הבקרה של גשר אם הוא פתוח.
3. לבדיקה בלבד ללא שינוי קבצים ניתן להפעיל Check-Compatibility.cmd.
4. לחץ פעמיים על Install-Preview.cmd (החלון השחור יישאר פתוח עד סגירת לוח הבקרה).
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

מבנה המסך החדש (Android Launcher):
- מסך הבית מציג אייקונים של אפליקציות מותקנות ואת אפליקציית "הגדרות".
- אין יותר שורת קיצורים של "הגדרות / התקנה / אפליקציות" בתחתית.
- הקשה על האייקון "הגדרות" פותחת רשימת הגדרות בסגנון Android.
- בתוך "הגדרות" > "אפליקציות": הצגת כל האפליקציות, התקנת חבילה חדשה והגדרות רשת.
- כפתור החזרה חוזר ממסך האפליקציות לרשימה, משם להגדרות ואז למסך הבית.
- שורת החיפוש במסך הבית מסננת שמות אפליקציות וגם את אייקון ההגדרות.
- בסרגל התחתון של החלון נשאר רק פס ניווט לחזרה למסך הבית.


בדיקות נוספות והגבלות של הגרסה הזו:
- לוח הבקרה משתמש במצב הסוללה האמיתי של Windows. במחשב ללא סוללה לא יוצג אחוז מדומה.
- בהגדרות > סוללה אפשר להפעיל/לכבות הצגת אחוזים בשורת המצב. ההעדפה נשמרת בפרופיל גשר.
- עוצמת Wi-Fi נקראת דרך WLAN API של Windows; בחיבור Ethernet מוצג סמל רשת קווית.
- בהגדרות > Bluetooth ניתן לראות אם מתאם Bluetooth קיים ולפתוח את מסך החיבור/הצימוד של Windows.
  גשר תומך בחלק מממשקי Bluetooth Android דרך Windows, אך אין ניתוב מכשיר Bluetooth נפרד לכל אפליקציה.
- לחיצה על שורת אפליקציה פותחת חלון Android App Info נפרד.
- נפח נתונים/מטמון מחושב ברקע בתיקיית הנתונים הפנימית של אותה אפליקציה.
- ניקוי מטמון מבקש אישור ומוחק רק תוכן cache ו-code_cache בתוך תיקיית האפליקציה;
  הוא אינו מוחק קובצי משתמש, מסדי נתונים או הגדרות האפליקציה. מטמון חיצוני לא נכלל.
- הרשאות וגישה מיוחדת ממשיכות דרך מערכת ההרשאות הקיימת של גשר.
- לא נוספו פעולות שאינן נתמכות כמו Clear app data בלתי הפיך, Bluetooth routing פר-אפליקציה
  או קליטה סלולרית מדומה. ממשק Windows בלבד אינו משכפל לחלוטין את Android SystemUI.
- החבילה היא תיקון ממשק לגרסת גשר מותקנת, ולא תחליף ל-build המלא של הרכיבים המקוריים.

Preserved navigation variant: this package is based on the fully developed
feature/android-home-shell branch, not the reduced feature/android-settings-ui
prototype. Existing wallpaper, Settings categories, Wi-Fi and battery glyphs,
search, translations and functional app management are retained. New bottom
Android Back/Home/Recents controls, safely closed real Gesher app windows,
and the existing App Info view embedded into Settings are added on top.

Direct ZIP: successful builds publish gesher-android-settings-preview.zip as a
single GitHub Release asset, with its direct download URL in the build summary.

Android-style app notification popups are implemented in the Gesher native runtime.
This reversible UI preview only adds the Notifications setting and cannot replace
Windows toast banners on an older installed Gesher binary. Build and install the
runtime with compat/windows/android_heads_up.cc and its JNI integration to enable it.

Important: Android heads-up notifications require a recompiled Gesher runtime;
the reversible UI-only preview exposes the preference but cannot enable it in
the official 0.3.5 binary. Default Windows notifications remain unchanged.
The original v0.3.5 scripts are backed up separately and can be restored.
