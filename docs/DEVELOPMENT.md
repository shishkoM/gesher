# גשר · מסירת פיתוח

[הוראות מחייבות לאייג׳נטים](../AGENTS.md) · [יומן שינויים](AGENT-CHANGES.md)

**כלל הרשאה מחייב — הבהרת המשתמש (17.12.2026):** במאגרים שבבעלות המשתמש (למשל `shishkoM/*` לאחר אימות הבעלות), ציבוריים או פרטיים, מותר ליצור קבצים, Issues ו־PRs במסגרת המשימה המאושרת ללא בקשת אישור נפרדת לכל יצירה. במאגר ציבורי חיצוני שאינו בבעלותו, ובפרט במאגר רשמי (upstream) כמו [Otzaria/otzaria](https://github.com/Otzaria/otzaria), אסור בשום פנים ואופן לפתוח או ליצור Issue או PR, כולל טיוטה או פתיחה מחדש, ללא בקשה או אישור מפורש לפעולה וליעד המסוימים. אם התוסף זקוק לשינוי בממשק או ביכולת של אוצריא, היעד הנכון לבקשה הוא המאגר הרשמי של אוצריא ולא הפורק האישי, ורק לאחר אישור/בקשה מפורשת. הרשאת GitHub כללית אינה אישור לפתיחה במאגר חיצוני. אם לא ניתנה בקשה מפורשת, מכינים טיוטה פרטית וממתינים לאישור. כשבקשה מפורשת כבר ניתנה אין צורך באישור כפול; אם הבעלות אינה ברורה, מבררים. ההקלה במאגרים האישיים אינה הרשאה למיזוג, להפצה או לפעולה מחוץ למשימה. לפני כל עבודה קוראים את ההוראות, מסמך הפיתוח המלא והדיווחים העדכניים בענף התיעוד הקובע; בודקים את ענף העבודה והמצב בפועל. מדווחים על כל שינוי, כולל כשל ושינוי מקומי. הבהרה זו גוברת על הנוסח הקודם לגבי כלל המאגרים הציבוריים.

**המשתמש שנותן את ההנחיות ל־AI הוא הסמכות העליונה בהחלטות הפרויקט.** אם בקשתו סותרת את התיעוד, גם כשמדובר בהחלטה קודמת או בכלל שמוגדר כמחייב, עוצרים את הפעולה שבמחלוקת. מציגים למשתמש מה כתוב בתיעוד ומה ביקש כעת, שואלים אותו כיצד לפעול וממתינים לתשובתו. לאחר ההכרעה פועלים לפי תשובתו ומתעדים את ההחלטה.

**17 בדצמבר 2026** · [הקוד הרשמי שנבדק](https://github.com/gesher-runtime/gesher/commit/4ea9fac5a24cc6188ad1752647cac8172e9b9b5e) · [בסיס הפורק](https://github.com/shishkoM/gesher/commit/5392660d95793ebcda9d02645975f7a29ceb89c2)

המטרה היא הפצה רשמית הכוללת את תיקוני התאימות ומרכז בקרה בעברית בסגנון Android. ההפצה האחרונה שנצפתה היא 0.4.2. בקוד הרשמי יש [27 קומיטים נוספים](https://github.com/gesher-runtime/gesher/compare/v0.4.2...4ea9fac5a24cc6188ad1752647cac8172e9b9b5e), כולל [תמיכה בקורא כרטיסים ללא מגע](https://github.com/gesher-runtime/gesher/pull/882). בקשת המיזוג 857 עדיין פתוחה ובדיקת האריזה ב־Windows נכשלה.

[Gesher הרשמי](https://github.com/gesher-runtime/gesher) · [הפורק](https://github.com/shishkoM/gesher) · [הפצות](https://github.com/gesher-runtime/gesher/releases) · [0.4.2](https://github.com/gesher-runtime/gesher/releases/tag/v0.4.2) · [מתקין רשמי](https://github.com/gesher-runtime/gesher/releases/download/v0.4.2/gesher-setup-0.4.2.exe) · [ZIP נייד רשמי](https://github.com/gesher-runtime/gesher/releases/download/v0.4.2/gesher-0.4.2-portable.zip) · [סכומי ביקורת](https://github.com/gesher-runtime/gesher/releases/download/v0.4.2/SHA256SUMS.txt) · [שינויים מאז 0.4.2](https://github.com/gesher-runtime/gesher/compare/v0.4.2...main)

## מה הוטמע ובאיזה שלב

| נושא | מצב והקשרים |
|---|---|
| טעינת קוד וקריסות | [#775](https://github.com/gesher-runtime/gesher/pull/775) נסגר ללא מיזוג. [#777](https://github.com/gesher-runtime/gesher/pull/777) נכנס ל־[0.4.0](https://github.com/gesher-runtime/gesher/releases/tag/v0.4.0) וטיפל בכללי קריאה בלבד של JAR ובקוד מוצפן במקום ב־x86_64, בהקשר של [#769](https://github.com/gesher-runtime/gesher/issues/769) ו־[#510](https://github.com/gesher-runtime/gesher/issues/510). |
| גלילה בשתי אצבעות | [דיווח #778](https://github.com/gesher-runtime/gesher/issues/778) סגור. [#780](https://github.com/gesher-runtime/gesher/pull/780) נכלל ב־0.4.0. בפורק נותרה טיוטה מוקדמת. לבדוק שוב גלילה וקירוב יחד. |
| מרכז בקרה דמוי Android | [#781](https://github.com/gesher-runtime/gesher/pull/781) נסגר לאחר ששולב דרך [#817](https://github.com/gesher-runtime/gesher/pull/817). ה־Release של 0.4.2 כולל את #817. יש לבדוק את ההבדלים מול הניסוי המקורי. |
| פתיחת APK מסייר הקבצים | [#847](https://github.com/gesher-runtime/gesher/pull/847) של הפרויקט נכנס אחרי 0.4.2. מטפל בבדיקת APK אחרי מעבר לפרופילים מוגנים. |
| תיקיות ריקות במנהל קבצים+ | [דיווח #848](https://github.com/gesher-runtime/gesher/issues/848) נסגר דרך [#850](https://github.com/gesher-runtime/gesher/pull/850), מוזג ב־15.12 אחרי 0.4.2. פתיחה חוזרת של זרם תיקייה באמצעות המתווך בתהליך מבודד. |
| Aurora מדווחת על אפס מקום | [דיווח #849](https://github.com/gesher-runtime/gesher/issues/849) נסגר דרך [#851](https://github.com/gesher-runtime/gesher/pull/851), מוזג ב־15.12 אחרי 0.4.2. חישוב נפח דרך אובייקט פתוח כדי להימנע מתלות בהרשאת קריאת שורש הכונן. |
| גרסת החנות | [#852](https://github.com/gesher-runtime/gesher/pull/852) מוזג ב־15.12 אחרי 0.4.2. עדכון Aurora Store מ־4.8.4 לבנייה 4.8.5, קוד 77, במתקין, במרכז הבקרה ובכלי ההתקנה הרגיל והנייד. כולל התייחסות למטמון גרסה ישנה. |
| חלונות הרשאה והתקנה | [#803](https://github.com/gesher-runtime/gesher/pull/803) מוזג ב־16.12 אחרי 0.4.2. כדי לשנות את החלונות האלה צריך לקמפל מחדש את רכיבי גשר שמציגים אותם. |
| WebView ו־AliExpress | [#804](https://github.com/gesher-runtime/gesher/pull/804) מוזג ב־16.12 אחרי 0.4.2. צמצום חיתוך חלון עקב שכבות שקופות פסיביות, תוך שימור שכבות אמיתיות וקלט. |
| Google Photos | [#805](https://github.com/gesher-runtime/gesher/pull/805) מוזג ב־16.12 אחרי 0.4.2. הוספת מחלקות ספק מדיה בענן ל־framework. נדרשת בדיקת פתיחה אמיתית. |
| ReNew Old Photo | [#806](https://github.com/gesher-runtime/gesher/pull/806) מוזג ב־16.12 אחרי 0.4.2. מימוש טיימרים של POSIX ב־Bionic לאחר קריסה עקב סמלים חסרים. |
| Soundcore ו־ART | [#857](https://github.com/gesher-runtime/gesher/pull/857) פתוח. מנגנון פרטי לאפליקציה מוגנת כבר הוצע והוסכם עקרונית. אימות Windows בהתקנה אמיתית נכשל. |

שינויים סמוכים שרלוונטיים לאבחון הם [#829](https://github.com/gesher-runtime/gesher/pull/829) לסנכרון רשימת חבילות ריקה, [#842](https://github.com/gesher-runtime/gesher/pull/842) לשדרוגים, תעודות ו־microG, [#845](https://github.com/gesher-runtime/gesher/pull/845) להפעלה עם Proxy, [#846](https://github.com/gesher-runtime/gesher/pull/846) לצמצום מידע אישי בדוחות, [#870](https://github.com/gesher-runtime/gesher/pull/870) לעצירת פעולה, [#873](https://github.com/gesher-runtime/gesher/pull/873) לאבחון חלקי ו־[#867](https://github.com/gesher-runtime/gesher/pull/867) לרשימת החשבונות במעבר הרשאות. אלה שינויים של הפרויקט שיש להביא בחשבון בבדיקה.

## דרישות העיצוב שנשארות בתוקף

- **מסך הבית.** חלון ביחסי טלפון, רשת יישומים עם ״הגדרות״ כיישום, בלי כותרת ״גשר״ גדולה. ריווח, גופן, RTL ומידות כמו Android. שמות ארוכים לא יגלשו זה לתוך זה. סמלי מותג אינם אמורים להתהפך עם הטקסט.
- **שורת מצב.** שעה, רמת סוללה וטעינה מהמצב האמיתי של Windows, Wi‑Fi וחיווי קישור רלוונטי. עדכון חי ומתג ״הצג אחוזים״. דיווח לאחר שילוב העיצוב היה שהאחוזים לא מופיעים ושסמל הטעינה נמצא בצד הלא נכון. לבדוק סוללה, מטען, מצב בלי סוללה ו־RTL.
- **ניווט.** למטה חזרה, בית ויישומים פתוחים עם ריבוע מלא. להסיר כפילות כפתור חזרה בראש המסך. ריבוע פותח רשימת יישומים פעילים ו־X לסגירה. לחיצה ימנית על סמל בבית צריכה לאפשר מעבר ל״פרטי יישום״ והסרה עם אישור.
- **הגדרות.** חיפוש ורשימה מלאה של יישומים, סוללה, Bluetooth, אחסון, הרשאות, מצלמה, חשבונות, Google ו־microG, חנות, עדכונים, מכשיר, מצב סביבת הריצה, אודות ולוגים. בפרטי יישום נדרשים פתיחה, הסרה, הרשאות, Proxy, חלון נפרד, נפח וניקוי מטמון. בחירת התקן Bluetooth צריכה להשפיע בפועל על יישום תומך.
- **הודעות והרשאות.** עיצוב Android גם בהתראות ובחלונות שקופצים מחוץ למרכז הבקרה. פרטי יישום ברורים, גלילה, שמירת נגישות וקנה מידה. סגירת שאלה אינה מעניקה הרשאה. ב־#803 חלק מהתצוגה נמצא ב־`libgesher_account_crypto.so` וחלק ב־`gesher-launch.exe`. לבדוק בקשות חוזרות גם כשמצב ההרשאה כבר חיובי.
- **עברית ואיכות.** לבדוק מפתחות חסרים כגון `android_battery_discharging` ו־`cp_btn_manage_accounts`, פתיחת פרטי יישום, מצב חלון צר ורשימת יישומים ריקה אחרי עדכון.

## ענפים וניסויים

[ענף העיצוב](https://github.com/shishkoM/gesher/tree/feature/android-ui-0.3.5) מתעד ניסויים מימי 0.3.5. שש בקשות המיזוג בפורק הן טיוטות פתוחות. חלק מהתיקונים שולבו מאז בדרכים אחרות בפרויקט הרשמי. לפני כל שינוי בודקים את בסיס הקוד הרשמי, את ההפרש מולו ואת הדיון הרלוונטי. שומרים את הענפים ומונעים הגשות כפולות. גיבוי וקובצי ממשק חייבים להתאים לגרסת ההתקנה.

## החסם ב־PR #857

[PR פתוח](https://github.com/gesher-runtime/gesher/pull/857) · [הענף בפורק](https://github.com/shishkoM/gesher/tree/fix/protected-art-private-cache) · [החלטת המתחזק](https://github.com/gesher-runtime/gesher/pull/857#issuecomment-7747546578) · [ממצאי Windows](https://github.com/gesher-runtime/gesher/pull/857#issuecomment-7772247812) · [משימת האריזה שנכשלה](https://github.com/gesher-runtime/gesher/actions/runs/49755245408/job/153293543224)

הבדיקה צריכה להבחין בין כשל אתחול של יישום מוגן לבין מצב שבו היישום פועל והתקן Bluetooth אינו זמין.

1. **ההחלטה שאושרה בגשר.** שכבת התאימות שנוצרת עבור ART באפליקציה מוגנת אמורה להישמר ב־`code_cache/gesher-art` הפרטי של אותה חבילה. המסלול הרגיל של תהליך מערכת ויישום לא מוגן נשמר. כשל ביצירת המטמון הפרטי צריך להישאר גלוי. כברירת מחדל אין להרחיב הרשאות או לבטל את הבידוד.
2. **הכשל בקומיט [c1865889](https://github.com/gesher-runtime/gesher/commit/c1865889d17e8d246e46759c5c8c5bc9bad9add1).** הקובץ נטען במטמון הפרטי, אבל הנתיב המדווח ב־`/proc/self/maps` כולל רווחים בתיקיית השורש. בדיקת היישום מדווחת `ART layer pathname is not a single resolver token`. בתוך AppContainer התקבל Win32 error 5 עוד לפני בירור הכינוי הקצר. במערכות מסוימות שמות 8.3 כלל אינם זמינים. ההודעה על אי־מוכנות הפעילות היא תוצאה מאוחרת יותר.
3. **כיוונים שעדיין דורשים הכרעה בפרויקט.** מיקום פרטי ללא רווחים עם תוכנית מעבר או פתרון בצד המפעיל המהימן ואימות שזה אותו קובץ. בדיון הוזכרה גם אפשרות של שינוי הרשאת קריאת מאפיינים המחייבת החלטה מפורשת. אף אחד מהכיוונים אינו מוצג כאן כפתרון מאומת. נדרשת התנהגות מוגדרת גם כשאין שמות קצרים.
4. **תנאי הצלחה.** ריצת Windows של הגרסה העדכנית, זהות קובץ, טעינה פרטית ונתיב שניתן לצריכה מתוך התהליך, אתחול קר וחם ותקינות מיפויי boot oat. רק לאחר מכן בדיקת Soundcore עצמה עד ממשק פעיל, ואז בדיקה נפרדת של Bluetooth. אין להסיר חסמי QA כדי להציג בנייה ירוקה.

## מטריצת בדיקות נוספות לפי יישום

אלה תסמיני עבר ויעדי שחזור, לא טענה שכל התקלה עדיין קיימת. בדקו בכל מקרה את גרסת גשר, גרסת האפליקציה, בידוד, סיבת הכשל הראשונה ותוצאת הפעלה אמיתית.

| יישום | תסמין/אבחון | בדיקת המשך |
|---|---|---|
| מנהל קבצים+ (`com.alphainventor.filemanager`) | תיקיות משותפות ריקות, כפילות פנימי/SD, פערי תאריכים, שאלות special-access חוזרות חרף אישור | #850, רשימה/העתקה/זמן/הרשאה והתמדה אחרי אתחול |
| Aurora Store (`com.aurora.store`) | ב־0.4.1 כשל בכניסה רגילה ואנונימית, קוד 76 ו־0 B פנויים | #851 ו־#852: לבדוק בנפרד נפח, גרסה 77, כניסה, הורדה ועדכון; תצוגה בעברית |
| ChatGPT (`com.openai.chatgpt`) | מסך שחור לאחר כניסה | מעבר דפדפן/WebView, זיהוי קריסה, תצוגת תוכן |
| AliExpress (`com.alibaba.aliexpresshd`) | כניסה דרך Google נתקעת, דפים לבנים, `NoSuchMethodException: setSavePassword` | #804: תוכן, שכבות, קלט וניווט; מונה overlay 0 לבדו אינו הצלחה |
| Google Photos (`com.google.android.apps.photos`) | כשל ספק מדיה | #805: אתחול ספק ופתיחת תמונה בפועל |
| Google Search (`com.google.android.googlequicksearchbox`) | `NoClassDefFoundError` עבור `android.widget.photopicker.EmbeddedPhotoPickerFeatureInfo$Builder` | שחזור מול API המדווח; להבדיל מספק המדיה של Photos. לא ידוע תיקון מאומת |
| Subway Surfers (`com.kiloo.subwaysurf`) | לולאת פתיחה, הודעת שירותי Google ומסך שחור | Unity, תרגום ARM64, גרפיקה ושירותי Google בנפרד |
| ReNew Old Photo (`com.renewphoto`) | `timer_create`, `timer_settime`, יציאה `0xC0000409` | #806: מעבר לנקודת הקריסה בפועל |
| Microsoft Authenticator (`com.azure.authenticator`) | קריסה באמצע פתיחה | שחזור ללא קודי אימות או מידע אישי |
| דיסקונט (`com.ideomobile.discount`) | #510: SIGSEGV, התקנת פיצולים ואייקון ב־RTL | תאימות APK מפוצל, זמן ריצה וסמל; פתיחה אינה הוכחת הגנת חשבון |
| WhatsApp | המתנה לשיחת אימות | להפריד מסירת שיחה מהתנהגות סביבת הריצה; בלי פרטי חשבון אמיתיים |
| Soundcore (`com.oceanwing.soundcore`) | כשל לפני Bluetooth, אבחון קודם: ART=CREATE_TEMP, dir=SYSTEM_ART, reason=NOT_FOUND, ready=NOT_SEEN, x86=YES, BaseRejected=YES | #857: קודם אתחול עם מטמון פרטי, לאחר מכן Bluetooth |

### מגבלות אבחון ושחזור

- בסביבת עבר דווח SDK 36, incremental 11252199; אחרי שדרוג נראו `Public shell not found`, מצב stopped ורשימה ריקה. תעדו גרסה והפרידו בעיית shell מבעיית חבילה. בדקו `request_install_packages`, `get_usage_stats`, `manage_external_storage` בנפרד.
- העדפת אבחון: PowerShell נייד, לוגים ממוקדים ללא Windows Debugger; הבחינו בין Application 1000/1001, dalvikvm.exe, ucrtbase.dll וחריגת Java. לא לפרסם יומנים גולמיים או נתיבי משתמש.
- גלילה בשתי אצבעות וצביטה צריכות לעבוד בתוך היישומים בלי הורדת גרסה, התקנה כפולה, שינוי מערכת או שירות קלט קבוע. יש לשמור תאימות והפרדה בין גרסאות בקובצי שחזור. אין לכנות בנייה ניסיונית הפצה רשמית.
- אין להסיק מבידוד AppContainer או מפתיחה מוצלחת שהשימוש בחשבונות רגישים אומת. בדקו את מצב הבידוד בפועל ללא נתוני חשבון אמיתיים.

## בדיקות קבלה

| תחום | בדיקה חוזרת |
|---|---|
| מערכת קבצים | לבדוק ספרייה קיימת בשתי פתיחות, העתקה, חותמות זמן, כפילות נתיבים והתמדה אחרי אתחול. לבדוק בנפרד אישור בממשק, תשובת השירות וגישת התהליך המבודד. |
| Aurora Store | להבחין בין קוד הגרסה 77, חישוב מקום פנוי, כניסה, הורדה, התקנה ועדכון. |
| WebView | לוודא שהתוכן מוצג ללא חיתוך, ששכבות שקופות אינן מסתירות אותו וששכבות פעילות עדיין מקבלות קלט. |
| ספק מדיה בענן וטיימרים | לבדוק שהיישום מגיע לממשק שימושי לאחר אתחול הספק או יצירת הטיימר. |
| משטח מגע | לבדוק גלילה בשתי אצבעות לצד צביטה לשינוי קנה מידה, עכבר ומגע. להימנע משירות קלט קבוע או משינוי הגדרות המערכת. |
| הגנת נתונים | לבדוק התחלה קרה וחמה עם [בידוד פעיל](https://github.com/gesher-runtime/gesher/blob/main/docs/sandbox.md). לא משתמשים בנתוני חשבון אמיתיים ולא מפרסמים לוגים אישיים. |

לפני שמגדירים גרסה כהפצה הכוללת את כל התיקונים יש להשוות את תג ההפצה לקומיטים של 850–852 ושל 803–806, לברר מה שולב בעניין 857 ולבדוק את קובץ ההפצה עצמו.

## משימות ובקשות מיזוג במאגר הרשמי

| פריט | נושא | מצב | תאריך בישראל |
|---|---|---|---|
| [PR #857](https://github.com/gesher-runtime/gesher/pull/857) | מטמון ART פרטי לכל אפליקציה מוגנת | פתוח | 2026-12-16 |
| [PR #852](https://github.com/gesher-runtime/gesher/pull/852) | עדכון Aurora Store ל־4.8.5 | מוזג | 2026-12-15 |
| [PR #851](https://github.com/gesher-runtime/gesher/pull/851) | נפח אחסון בתהליך מוגן | מוזג | 2026-12-15 |
| [PR #850](https://github.com/gesher-runtime/gesher/pull/850) | פתיחה חוזרת של תיקיות במתווך | מוזג | 2026-12-15 |
| [Issue #849](https://github.com/gesher-runtime/gesher/issues/849) | Aurora מדווחת 0 B | סגור | 2026-12-15 |
| [Issue #848](https://github.com/gesher-runtime/gesher/issues/848) | מנהל קבצים+ מציג תיקייה משותפת ריקה | סגור | 2026-12-15 |
| [PR #806](https://github.com/gesher-runtime/gesher/pull/806) | טיימרים של POSIX ב־Bionic | מוזג | 2026-12-16 |
| [PR #805](https://github.com/gesher-runtime/gesher/pull/805) | מחלקות ספק מדיה בענן | מוזג | 2026-12-16 |
| [PR #804](https://github.com/gesher-runtime/gesher/pull/804) | חיתוך WebView עקב תצוגות שקופות | מוזג | 2026-12-16 |
| [PR #803](https://github.com/gesher-runtime/gesher/pull/803) | הרשאות וחלונות מערכת בעיצוב Android | מוזג | 2026-12-16 |
| [PR #781](https://github.com/gesher-runtime/gesher/pull/781) | מרכז בקרה מובנה, שולב דרך #817 | נסגר ללא מיזוג | 2026-12-15 |
| [Issue #778](https://github.com/gesher-runtime/gesher/issues/778) | רגרסיה בגלילה בשתי אצבעות | סגור | 2026-12-12 |
| [PR #775](https://github.com/gesher-runtime/gesher/pull/775) | הצעת JAR לקריאה בלבד, חלופה ב־#777 | נסגר ללא מיזוג | 2026-12-15 |
| [Issue #510](https://github.com/gesher-runtime/gesher/issues/510) | קריסת דיסקונט ב־x86_64 | סגור | 2026-11-30 |

## טיוטות בפורק

| פריט | נושא | מצב | תאריך בישראל |
|---|---|---|---|
| [PR #6](https://github.com/shishkoM/gesher/pull/6) | מחלקות מדיה בענן | טיוטה פתוחה | 2026-12-16 |
| [PR #5](https://github.com/shishkoM/gesher/pull/5) | טיימרים של POSIX | טיוטה פתוחה | 2026-12-16 |
| [PR #4](https://github.com/shishkoM/gesher/pull/4) | שכבות WebView | טיוטה פתוחה | 2026-12-16 |
| [PR #3](https://github.com/shishkoM/gesher/pull/3) | שתי אצבעות וצביטה | טיוטה פתוחה | 2026-12-01 |
| [PR #2](https://github.com/shishkoM/gesher/pull/2) | הרשאות ודיאלוגים | טיוטה פתוחה | 2026-12-15 |
| [PR #1](https://github.com/shishkoM/gesher/pull/1) | מרכז בקרה דמוי Android | טיוטה פתוחה | 2026-12-14 |

תאריכי העדכון, הסגירה או המיזוג מוצגים לפי שעון ישראל. הרשימה מתעדת את המצב שנבדק ב־17 בדצמבר 2026.
