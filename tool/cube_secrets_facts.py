# -*- coding: utf-8 -*-
"""The 100 Cube Secrets, ranked #1 (most mind-blowing) to #100.

Each entry is (english, hebrew); the other 20 locales are in
`tool/cube_secrets/<tag>.txt`. `tool/gen_cube_secrets.py` writes them all to
the ARB files as `cubeSecret1` ... `cubeSecret100`
and regenerates `lib/core/secrets/secret_texts.dart`.

Cube notation inside the Hebrew text is wrapped in U+2066 ... U+2069 so it
reads left to right. Never use "Rubik's" as a product name here.
"""

LRI, PDI = "⁦", "⁩"


def n(text):
    """Notation isolated for RTL strings."""
    return f"{LRI}{text}{PDI}"


FACTS = [
    # 1
    (
        "A 3×3 cube can be mixed up in 43,252,003,274,489,856,000 different ways. Visiting one mix per second would take about 1.4 trillion years: roughly 100 times the age of the universe!",
        "אפשר לערבב קובייה 3×3 ב־43,252,003,274,489,856,000 דרכים שונות. גם אם תעברו על ערבוב אחד בכל שנייה, זה ייקח בערך 1.4 טריליון שנה: בערך פי 100 מגיל היקום!",
    ),
    # 2
    (
        "Every scrambled 3×3 can be solved in 20 moves or fewer. Proving it in 2010 took computers donated by Google about 35 years of computing time!",
        "כל קובייה 3×3 מעורבבת אפשר לפתור ב־20 מהלכים או פחות. כדי להוכיח את זה ב־2010 נדרשו מחשבים שתרמה גוגל וכ־35 שנים של זמן חישוב!",
    ),
    # 3
    (
        "In 2024 a robot built by Mitsubishi Electric engineers solved a cube in 0.305 seconds: about the time it takes you to blink!",
        "ב־2024 רובוט שבנו מהנדסים של מיצובישי אלקטריק פתר קובייה ב־0.305 שניות: בערך הזמן שלוקח לכם למצמץ!",
    ),
    # 4
    (
        "Ernő Rubik, the inventor of the cube, needed more than a month to solve his own puzzle for the very first time.",
        "לארנו רוביק, הממציא של הקובייה, לקח יותר מחודש לפתור את החידה של עצמו בפעם הראשונה.",
    ),
    # 5
    (
        "Repeat any move sequence over and over and the cube always comes back to solved. The longest any sequence can need is 1,260 repeats!",
        "חזרו על רצף מהלכים כלשהו שוב ושוב, והקובייה תמיד תחזור למצב פתור. הרצף הכי ארוך צריך לכל היותר 1,260 חזרות!",
    ),
    # 6
    (
        "Top blindfolded cubers memorize more than 60 scrambled cubes, put on a blindfold and solve them all in under an hour.",
        "פותרים עיוורים מובילים משננים יותר מ־60 קוביות מעורבבות, שמים כיסוי עיניים ופותרים את כולן בפחות משעה.",
    ),
    # 7
    (
        "Take a cube apart and snap the pieces back in at random: only 1 time in 12 will it still be solvable.",
        "פרקו קובייה והרכיבו את החלקים בחזרה באקראי: רק פעם אחת מתוך 12 אפשר יהיה לפתור אותה.",
    ),
    # 8
    (
        "Only about 490 million positions need the full 20 moves. Out of 43 quintillion, that is roughly 1 in 90 billion!",
        "רק כ־490 מיליון מצבים צריכים את כל 20 המהלכים. מתוך 43 קווינטיליון, זה בערך 1 מתוך 90 מיליארד!",
    ),
    # 9
    (
        "In 2019 a robot hand trained by OpenAI learned to solve a cube with one hand, even while wearing a rubber glove or being poked by a toy giraffe!",
        "ב־2019 יד רובוטית שאומנה ב־OpenAI למדה לפתור קובייה ביד אחת, אפילו עם כפפת גומי או כשג'ירפת צעצוע נדחפה אליה!",
    ),
    # 10
    (
        "In 1981, 12-year-old Patrick Bossert wrote a book on how to solve the cube, and it sold more than a million copies!",
        "ב־1981 פטריק בוסרט, ילד בן 12, כתב ספר על פתרון הקובייה, והספר נמכר ביותר ממיליון עותקים!",
    ),
    # 11
    (
        "Do R U R' U' six times in a row and your cube lands right back where it started. Try it now!",
        "עשו " + n("R U R' U'") + " שש פעמים ברצף, והקובייה תחזור בדיוק למצב שבו התחילה. נסו עכשיו!",
    ),
    # 12
    (
        "In 2019 an AI called DeepCubeA taught itself to solve the cube with zero human tips, and it often found the shortest possible solution.",
        "ב־2019 בינה מלאכותית בשם DeepCubeA לימדה את עצמה לפתור את הקובייה בלי שום טיפ מבני אדם, ולעיתים קרובות מצאה את הפתרון הקצר ביותר האפשרי.",
    ),
    # 13
    (
        "In 2023 Max Park solved a 3×3 in 3.13 seconds at an official competition. The very best solvers now need about 3 seconds!",
        "ב־2023 מקס פארק פתר קובייה 3×3 ב־3.13 שניות בתחרות רשמית. הפותרים הטובים בעולם צריכים היום בערך 3 שניות!",
    ),
    # 14
    (
        "The \"superflip\" has every edge flipped while everything else looks solved. In 1995 it became the first position proven to need all 20 moves.",
        "ב„סופרפליפ” כל הקצוות הפוכים וכל השאר נראה פתור. ב־1995 הוא היה המצב הראשון שהוכח שצריך את כל 20 המהלכים.",
    ),
    # 15
    (
        "In 2015, 14-year-old Lucas Etter became the first person to solve a cube in under 5 seconds in competition: 4.90!",
        "ב־2015 לוקאס אטר, בן 14, היה האדם הראשון שפתר קובייה בפחות מ־5 שניות בתחרות: 4.90!",
    ),
    # 16
    (
        "The Masterpiece Cube, made in 1995 with real gold and 185 carats of gemstones, was valued at 1.5 million dollars.",
        "קוביית המופת, שנבנתה ב־1995 מזהב אמיתי ו־185 קראט של אבני חן, הוערכה במיליון וחצי דולר.",
    ),
    # 17
    (
        "In 1981 mathematicians could only prove that every cube was solvable in 52 moves. It took almost 30 more years to bring that number down to 20.",
        "ב־1981 מתמטיקאים הצליחו להוכיח רק שכל קובייה פתירה ב־52 מהלכים. לקח עוד כמעט 30 שנה להוריד את המספר ל־20.",
    ),
    # 18
    (
        "In 2014 CubeStormer 3, a robot made of LEGO bricks and a smartphone, solved a cube in 3.253 seconds.",
        "ב־2014 הרובוט CubeStormer 3, שנבנה מלבני לגו וטלפון חכם, פתר קובייה ב־3.253 שניות.",
    ),
    # 19
    (
        "In 2017 French puzzle maker Grégoire Pfennig built a working 33×33×33 cube with more than 6,000 pieces!",
        "ב־2017 בונה החידות הצרפתי גרגואר פפניג בנה קובייה 33×33×33 שעובדת באמת, עם יותר מ־6,000 חלקים!",
    ),
    # 20
    (
        "Ernő Rubik built the first cube in 1974 out of wood, to help his design students understand how objects move in 3D.",
        "ארנו רוביק בנה את הקובייה הראשונה ב־1974 מעץ, כדי לעזור לסטודנטים שלו לעיצוב להבין איך עצמים זזים בתלת־ממד.",
    ),
    # 21
    (
        "The first World Championship, in Budapest in 1982, was won with a solve of 22.95 seconds. Today thousands of kids beat that time.",
        "אליפות העולם הראשונה, בבודפשט ב־1982, נוצחה עם פתרון של 22.95 שניות. היום אלפי ילדים מנצחים את הזמן הזה.",
    ),
    # 22
    (
        "Cubers have solved cubes underwater on a single breath, and Guinness World Records keeps track of who solves the most.",
        "קובייסטים פתרו קוביות מתחת למים בנשימה אחת, וספר השיאים של גינס עוקב אחרי מי שפותר הכי הרבה.",
    ),
    # 23
    (
        "Chinese cuber Que Jianyu set a Guinness World Record by solving three cubes while juggling them!",
        "הקובייסט הסיני צ'ואה ג'יאניו קבע שיא גינס כשפתר שלוש קוביות תוך כדי ג'אגלינג בהן!",
    ),
    # 24
    (
        "Tony Fisher built a giant 3×3 that is more than 1.5 meters tall on each side, and it really turns!",
        "טוני פישר בנה קובייה 3×3 ענקית שכל צלע שלה גבוהה מ־1.5 מטר, והיא באמת מסתובבת!",
    ),
    # 25
    (
        "Solving with your feet was an official competition event until 2019, and the best \"feet cubers\" finished in under 20 seconds!",
        "פתרון עם הרגליים היה מקצה תחרותי רשמי עד 2019, והפותרים הטובים ביותר ברגליים סיימו בפחות מ־20 שניות!",
    ),
    # 26
    (
        "If someone twists just one corner in place, the cube can never be solved, no matter how many moves you try.",
        "אם מישהו מסובב רק פינה אחת במקום, אי אפשר יהיה לפתור את הקובייה לעולם, לא משנה כמה מהלכים תנסו.",
    ),
    # 27
    (
        "On a 3×3 you can never swap just two pieces and leave everything else alone: swaps always come in pairs.",
        "בקובייה 3×3 אי אפשר להחליף רק שני חלקים ולהשאיר את כל השאר במקום: החלפות תמיד באות בזוגות.",
    ),
    # 28
    (
        "In the 2006 movie \"The Pursuit of Happyness\", Will Smith's character impresses a future boss by solving a cube during a taxi ride.",
        "בסרט „המרדף אחר האושר” מ־2006, הדמות של וויל סמית' מרשימה בוס לעתיד כשהיא פותרת קובייה בנסיעה במונית.",
    ),
    # 29
    (
        "In the Pixar movie WALL-E (2008), the little robot shows EVE a cube, and she solves it in a flash.",
        "בסרט של פיקסאר וול־E מ־2008, הרובוט הקטן מראה לאיב קובייה, והיא פותרת אותה בהרף עין.",
    ),
    # 30
    (
        "In 2014 Google celebrated the cube's 40th birthday with a Doodle you could actually twist and play.",
        "ב־2014 גוגל חגגה לקובייה 40 עם דודל שאפשר היה באמת לסובב ולשחק בו.",
    ),
    # 31
    (
        "Jessica Fridrich, who made the most popular speed method famous, is a university professor who studies hidden messages in digital images.",
        "ג'סיקה פרידריך, שפרסמה את שיטת המהירות הפופולרית ביותר, היא פרופסורית באוניברסיטה שחוקרת מסרים נסתרים בתמונות דיגיטליות.",
    ),
    # 32
    (
        "In 1976 Terutoshi Ishige patented an almost identical cube in Japan, invented completely on his own.",
        "ב־1976 טרוטושי אישיגה רשם בפטנט ביפן קובייה כמעט זהה, שהמציא לגמרי בעצמו.",
    ),
    # 33
    (
        "Back in 1972, before the 3×3 existed, Larry Nichols patented a 2×2 puzzle whose pieces were held together by magnets.",
        "כבר ב־1972, לפני שהקובייה 3×3 הייתה קיימת, לארי ניקולס רשם פטנט על חידת 2×2 שהחלקים שלה מוחזקים במגנטים.",
    ),
    # 34
    (
        "In the Fewest Moves event, cubers get one hour, pen and paper to find the shortest solution they can. The record is just 16 moves!",
        "במקצה המהלכים הספורים מקבלים שעה, עט ונייר כדי למצוא את הפתרון הקצר ביותר. השיא הוא רק 16 מהלכים!",
    ),
    # 35
    (
        "Most randomly scrambled cubes have a shortest solution of exactly 18 moves.",
        "לרוב הקוביות המעורבבות באקראי, הפתרון הקצר ביותר הוא בדיוק 18 מהלכים.",
    ),
    # 36
    (
        "If you only count quarter turns, so a half turn counts as two moves, every cube can be solved in 26 moves. That was proven in 2014.",
        "אם סופרים רק רבעי סיבוב, כך שחצי סיבוב נחשב לשני מהלכים, כל קובייה פתירה ב־26 מהלכים. זה הוכח ב־2014.",
    ),
    # 37
    (
        "A 4×4 cube has about 7.4 × 10^45 positions: a number with 46 digits!",
        f"לקובייה 4×4 יש בערך {n('7.4 × 10^45')} מצבים: מספר עם 46 ספרות!",
    ),
    # 38
    (
        "The 7×7, the biggest cube in official competitions, has so many positions that the number has 161 digits.",
        "לקובייה 7×7, הגדולה ביותר בתחרויות רשמיות, יש כל כך הרבה מצבים שהמספר הוא בן 161 ספרות.",
    ),
    # 39
    (
        "In 2013 Mats Valk became the first person to break 6 seconds in competition, with a 5.55.",
        "ב־2013 מאטס ואלק היה הראשון ששבר את 6 השניות בתחרות, עם 5.55.",
    ),
    # 40
    (
        "In 2018 Yusheng Du solved a cube in 3.47 seconds, and that world record stood for almost five years.",
        "ב־2018 יושנג דו פתר קובייה ב־3.47 שניות, ושיא העולם הזה החזיק מעמד כמעט חמש שנים.",
    ),
    # 41
    (
        "The world record for the 2×2 has dropped below half a second. Blink and you miss it!",
        "שיא העולם בקובייה 2×2 ירד אל מתחת לחצי שנייה. ממצמצים ומפספסים!",
    ),
    # 42
    (
        "Top blindfolded solvers memorize and solve a 3×3 in under 15 seconds in total, memorizing included!",
        "פותרים עיוורים מובילים משננים ופותרים קובייה 3×3 בפחות מ־15 שניות בסך הכול, כולל השינון!",
    ),
    # 43
    (
        "Blindfolded cubers turn the pieces into letters and the letters into silly words and stories, so they can remember a whole scramble.",
        "פותרים עיוורים הופכים את החלקים לאותיות, ואת האותיות למילים ולסיפורים מצחיקים, כדי לזכור ערבוב שלם.",
    ),
    # 44
    (
        "In 2016 the robot Sub1 Reloaded became the first machine to solve a cube in under one second: 0.637!",
        "ב־2016 הרובוט Sub1 Reloaded היה המכונה הראשונה שפתרה קובייה בפחות משנייה: 0.637!",
    ),
    # 45
    (
        "In 2018 two MIT students built a robot that solved a cube in 0.38 seconds.",
        "ב־2018 שני סטודנטים מ־MIT בנו רובוט שפתר קובייה ב־0.38 שניות.",
    ),
    # 46
    (
        "Oskar van Deventer designed a working 17×17×17 cube in 2011, printed piece by piece on a 3D printer.",
        "אוסקר ואן דבנטר תכנן ב־2011 קובייה 17×17×17 שעובדת באמת, שהודפסה חלק אחרי חלק במדפסת תלת־ממד.",
    ),
    # 47
    (
        "When the picture on the centers matters too, a 3×3 has 2,048 times more positions than a normal one.",
        "כשגם הכיוון של המרכזים חשוב, למשל בקובייה עם תמונות, יש לקובייה 3×3 פי 2,048 יותר מצבים מקובייה רגילה.",
    ),
    # 48
    (
        "The Megaminx has 12 faces and about 10^68 positions: a number with 69 digits.",
        f"למגהמינקס יש 12 פאות ובערך {n('10^68')} מצבים: מספר עם 69 ספרות.",
    ),
    # 49
    (
        "A 2×2 cube has 3,674,160 positions, and every one of them can be solved in 11 moves or fewer.",
        "לקובייה 2×2 יש 3,674,160 מצבים, וכל אחד מהם אפשר לפתור ב־11 מהלכים או פחות.",
    ),
    # 50
    (
        "Mathematicians use the cube to teach \"group theory\", a part of math about moves that can be combined and undone.",
        "מתמטיקאים משתמשים בקובייה כדי ללמד „תורת החבורות”, תחום במתמטיקה על פעולות שאפשר לשלב ולבטל.",
    ),
    # 51
    (
        "From a solved cube there are 18 different single moves, and after just two moves there are already 243 different positions.",
        "מקובייה פתורה יש 18 מהלכים בודדים שונים, ואחרי שני מהלכים בלבד יש כבר 243 מצבים שונים.",
    ),
    # 52
    (
        "Flipping a single edge in place also makes a 3×3 impossible to solve until you flip it back.",
        "גם היפוך של קצה אחד במקום הופך קובייה 3×3 לבלתי פתירה, עד שהופכים אותו בחזרה.",
    ),
    # 53
    (
        "A 4×4 has no fixed centers. That is why big cubes have \"parity\": strange cases that can never happen on a 3×3.",
        "לקובייה 4×4 אין מרכזים קבועים. בגלל זה בקוביות גדולות יש „פריטי”: מצבים מוזרים שלעולם לא קורים ב־3×3.",
    ),
    # 54
    (
        "On a 3×3 the centers never change places with each other. That is why white is always opposite yellow on a standard cube.",
        "בקובייה 3×3 המרכזים אף פעם לא מחליפים מקומות זה עם זה. בגלל זה בקובייה רגילה הלבן תמיד מול הצהוב.",
    ),
    # 55
    (
        "The Netflix documentary \"The Speed Cubers\" (2020) tells the story of the friendship between champions Feliks Zemdegs and Max Park.",
        "הסרט התיעודי של נטפליקס „The Speed Cubers” מ־2020 מספר על החברות בין האלופים פליקס זמדגס ומקס פארק.",
    ),
    # 56
    (
        "Australian cuber Feliks Zemdegs broke 3×3 world records again and again during the 2010s.",
        "הקובייסט האוסטרלי פליקס זמדגס שבר שיאי עולם ב־3×3 שוב ושוב בשנות ה־2010.",
    ),
    # 57
    (
        "The cube first went on sale in Hungary in 1977, under the name \"Magic Cube\".",
        "הקובייה נמכרה לראשונה בהונגריה ב־1977, בשם „הקובייה הקסומה”.",
    ),
    # 58
    (
        "The cube went on sale around the world in 1980, and hundreds of millions have been sold since: one of the best-selling toys ever.",
        "הקובייה יצאה למכירה בכל העולם ב־1980, ומאז נמכרו מאות מיליוני קוביות: אחד הצעצועים הנמכרים ביותר אי פעם.",
    ),
    # 59
    (
        "In 1983 the cube even starred in its own Saturday-morning cartoon, as a magic cube with a face.",
        "ב־1983 הקובייה אפילו כיכבה בסדרה מצוירת משלה, בתור קובייה קסומה עם פרצוף.",
    ),
    # 60
    (
        "The cube is part of the design collection of the Museum of Modern Art in New York.",
        "הקובייה היא חלק מאוסף העיצוב של המוזיאון לאמנות מודרנית בניו יורק.",
    ),
    # 61
    (
        "The World Cube Association, which runs official competitions, was founded in 2004. Hundreds of thousands of people have competed since.",
        "איגוד הקובייה העולמי, שמארגן את התחרויות הרשמיות, נוסד ב־2004. מאז השתתפו בתחרויות מאות אלפי אנשים.",
    ),
    # 62
    (
        "Official cube competitions are held in more than 100 countries.",
        "תחרויות קובייה רשמיות מתקיימות ביותר מ־100 מדינות.",
    ),
    # 63
    (
        "The fastest cubers make more than 10 turns every second during a solve.",
        "הקובייסטים המהירים ביותר מבצעים יותר מ־10 סיבובים בכל שנייה במהלך פתרון.",
    ),
    # 64
    (
        "Top cubers can solve a 3×3 with just one hand in under 7 seconds.",
        "קובייסטים מובילים פותרים קובייה 3×3 ביד אחת בלבד בפחות מ־7 שניות.",
    ),
    # 65
    (
        "Popular speed methods are named after their inventors: Roux after Gilles Roux, and ZZ after Zbigniew Zborowski.",
        "שיטות מהירות פופולריות נקראות על שם הממציאים שלהן: Roux על שם ז'יל רו, ו־ZZ על שם זביגנייב זבורובסקי.",
    ),
    # 66
    (
        "The CFOP speed method has 78 algorithms just for the last layer: 57 for OLL and 21 for PLL.",
        "בשיטת המהירות CFOP יש 78 אלגוריתמים רק לשכבה האחרונה: 57 ל־OLL ו־21 ל־PLL.",
    ),
    # 67
    (
        "A beginner method takes around 100 moves. Speedcubers using CFOP average only about 55 to 60.",
        "שיטת מתחילים לוקחת בערך 100 מהלכים. קובייסטים מהירים בשיטת CFOP עושים בממוצע רק כ־55 עד 60.",
    ),
    # 68
    (
        "Jessica Fridrich shared her speed method on the internet back in 1997, and it is still the most popular one today.",
        "ג'סיקה פרידריך שיתפה את שיטת המהירות שלה באינטרנט כבר ב־1997, והיא עדיין הפופולרית ביותר היום.",
    ),
    # 69
    (
        "Herbert Kociemba's Two-Phase Algorithm from 1992 finds a solution of around 20 moves for any cube in a split second.",
        "האלגוריתם הדו־שלבי של הרברט קוצ'מבה מ־1992 מוצא לכל קובייה פתרון של כ־20 מהלכים בשבריר שנייה.",
    ),
    # 70
    (
        "The letters cubers use for moves, like R, U and F, come from mathematician David Singmaster around 1980.",
        "האותיות שקובייסטים משתמשים בהן למהלכים, כמו R, U ו־F, באות מהמתמטיקאי דייוויד סינגמאסטר, בסביבות 1980.",
    ),
    # 71
    (
        "The checkerboard pattern takes just three moves: M2 E2 S2.",
        "דוגמת לוח השחמט דורשת רק שלושה מהלכים: " + n("M2 E2 S2") + ".",
    ),
    # 72
    (
        "Cubers give their favorite algorithms funny names, like Sune, Niklas and the T-perm.",
        "קובייסטים נותנים לאלגוריתמים האהובים עליהם שמות מצחיקים, כמו Sune, Niklas ו־T-perm.",
    ),
    # 73
    (
        "In competition you get 15 seconds to inspect the cube before the timer starts, but you cannot turn it.",
        "בתחרות מקבלים 15 שניות לבחון את הקובייה לפני שהשעון מתחיל, אבל אסור לסובב אותה.",
    ),
    # 74
    (
        "The competition timer starts when you lift your hands off its pads and stops when you put both hands back down.",
        "שעון התחרות מתחיל כשמרימים את הידיים מהמשטחים שלו, ונעצר כששתי הידיים חוזרות אליהם.",
    ),
    # 75
    (
        "In an \"average of 5\", the best and worst solves are dropped and the middle three are averaged.",
        "ב„ממוצע של 5” מורידים את הפתרון הטוב ביותר ואת הגרוע ביותר, ומחשבים ממוצע של שלושת האמצעיים.",
    ),
    # 76
    (
        "Most speedcubes have had magnets inside since around 2016. They help the layers snap neatly into place.",
        "ברוב קוביות המהירות יש מגנטים מבפנים מאז 2016 בערך. הם עוזרים לשכבות להיכנס למקום בדיוק.",
    ),
    # 77
    (
        "Under each center cap of a speedcube hides a screw and a spring, so you can make it tighter or looser.",
        "מתחת לכל מכסה מרכז בקוביית מהירות מסתתרים בורג וקפיץ, כדי שתוכלו להדק או לשחרר אותה.",
    ),
    # 78
    (
        "Speedcubers put special silicone lube on their cubes to make them turn faster and smoother.",
        "קובייסטים מהירים שמים על הקוביות שמן סיליקון מיוחד כדי שיסתובבו מהר וחלק יותר.",
    ),
    # 79
    (
        "Smart cubes with Bluetooth send every turn you make to an app on your phone.",
        "קוביות חכמות עם בלוטות' שולחות כל סיבוב שאתם עושים לאפליקציה בטלפון.",
    ),
    # 80
    (
        "Fast cubers barely rotate the whole cube. They flick layers with quick \"finger tricks\" instead.",
        "קובייסטים מהירים כמעט לא מסובבים את כל הקובייה. במקום זה הם מקפיצים שכבות ב„טריקים של אצבעות” מהירים.",
    ),
    # 81
    (
        "The Square-1 changes its shape as you turn it, so solving means getting it back into a cube first.",
        "ה־Square-1 משנה את הצורה שלו כשמסובבים אותו, אז הפתרון מתחיל בלהחזיר אותו לצורת קובייה.",
    ),
    # 82
    (
        "The Clock puzzle is an official event with no turning sides at all: you twist dials and push pins.",
        "השעון הוא מקצה רשמי בלי שום צד מסתובב: מסובבים חוגות ולוחצים על פינים.",
    ),
    # 83
    (
        "The Pyraminx is a pyramid-shaped puzzle with 933,120 positions, not counting its easy tips.",
        "הפירמינקס הוא חידה בצורת פירמידה עם 933,120 מצבים, בלי לספור את הקצוות הקלים שלה.",
    ),
    # 84
    (
        "Mirror Blocks are a 3×3 where every side has the same color. You solve it by the shapes and sizes of the pieces instead.",
        "Mirror Blocks היא קובייה 3×3 שבה לכל הצדדים אותו צבע. פותרים אותה לפי הצורות והגדלים של החלקים.",
    ),
    # 85
    (
        "The Void Cube is a 3×3 with no centers at all: you can look straight through a hole in every face.",
        "קוביית הריק היא 3×3 בלי מרכזים בכלל: אפשר להסתכל דרך חור בכל פאה.",
    ),
    # 86
    (
        "On a Gear Cube, turning one face spins little gears all around the puzzle.",
        "בקוביית גלגלי השיניים, סיבוב של פאה אחת מסובב גלגלי שיניים קטנים מסביב לכל החידה.",
    ),
    # 87
    (
        "The Floppy Cube is a 3×3 flattened to a single layer, so it is a great first twisty puzzle.",
        "ה־Floppy Cube הוא 3×3 שטוח בשכבה אחת בלבד, ולכן הוא חידת סיבוב ראשונה מצוינת.",
    ),
    # 88
    (
        "In Japan many cubes use a different color scheme, with white opposite blue instead of yellow.",
        "ביפן הרבה קוביות משתמשות בסכמת צבעים אחרת, שבה הלבן מול הכחול ולא מול הצהוב.",
    ),
    # 89
    (
        "Artists build giant portraits out of hundreds of cubes, twisting each one so its face becomes a few pixels of the picture.",
        "אמנים בונים פורטרטים ענקיים ממאות קוביות, ומסובבים כל אחת כך שהפאה שלה הופכת לכמה פיקסלים של התמונה.",
    ),
    # 90
    (
        "Many world records in cubing were set by teenagers.",
        "הרבה שיאי עולם בקובייה נקבעו על ידי בני נוער.",
    ),
    # 91
    (
        "The 2×2 has no centers at all, so any corner can be treated as the one that stays in place.",
        "לקובייה 2×2 אין מרכזים בכלל, אז אפשר להתייחס לכל פינה כאל זו שנשארת במקום.",
    ),
    # 92
    (
        "A 3×3 has 26 visible pieces: 8 corners, 12 edges and 6 centers.",
        "לקובייה 3×3 יש 26 חלקים גלויים: 8 פינות, 12 קצוות ו־6 מרכזים.",
    ),
    # 93
    (
        "Corners have 3 stickers, edges have 2 and centers have just 1: 54 stickers in all on a 3×3.",
        "לפינות יש 3 מדבקות, לקצוות 2 ולמרכזים רק 1: בסך הכול 54 מדבקות בקובייה 3×3.",
    ),
    # 94
    (
        "The original cube in Hungary was called \"Bűvös kocka\", which means \"Magic Cube\" in Hungarian.",
        "הקובייה המקורית בהונגריה נקראה „Bűvös kocka”, שפירושו בהונגרית „הקובייה הקסומה”.",
    ),
    # 95
    (
        "In 2020 Ernő Rubik wrote a book called \"Cubed\" about the story of his invention.",
        "ב־2020 ארנו רוביק כתב ספר בשם „Cubed” על הסיפור של ההמצאה שלו.",
    ),
    # 96
    (
        "The Pyraminx, Megaminx, Square-1 and Clock are all official competition puzzles, alongside cubes from 2×2 to 7×7.",
        "הפירמינקס, המגהמינקס, ה־Square-1 והשעון הם כולם חידות תחרות רשמיות, לצד קוביות מ־2×2 ועד 7×7.",
    ),
    # 97
    (
        "In official competitions, every scramble is made by a computer, so nobody can practice the exact same cube ahead of time.",
        "בתחרויות רשמיות כל ערבוב נוצר על ידי מחשב, כך שאף אחד לא יכול להתאמן מראש על אותה קובייה בדיוק.",
    ),
    # 98
    (
        "A 3×3 has 6 colors, and every color has its own opposite side that never changes.",
        "לקובייה 3×3 יש 6 צבעים, ולכל צבע יש צד מולו שלעולם לא משתנה.",
    ),
    # 99
    (
        "Cubers call their best time ever a \"PB\", short for personal best.",
        "קובייסטים קוראים לשיא אישי „PB”, קיצור של Personal Best.",
    ),
    # 100
    (
        "You can solve a cube from any side you like: the colors of the centers always tell you where every piece belongs.",
        "אפשר לפתור קובייה מכל צד שרוצים: הצבעים של המרכזים תמיד מראים לאן כל חלק שייך.",
    ),
]

assert len(FACTS) == 100, len(FACTS)
for en, he in FACTS:
    assert "Rubik's" not in en and "רוביקס" not in he
