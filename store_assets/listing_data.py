"""Google Play listing text for CubeMentor in every app language: the
single source of truth for the store copy. Run
`python store_assets/build_listing.py` after editing; it checks the Play
limits (title <= 30, short <= 80, full <= 4000 characters, no emoji, no
third-party trademark) and rewrites store_assets/PLAY_STORE_LISTING.md.
The Data safety answers live in store_assets/DATA_SAFETY.md.

ASO notes:
- Keyword-first titles ("Cube Solver 3x3 - CubeMentor" and its
  translations) and descriptions that use the phrases people search for
  (how to solve a 3x3 cube, beginner method, 2x2 / 4x4 / 5x5 / 6x6 solver,
  step-by-step cube academy, speedcube timer) in natural sentences.
- Priority listings with the full, expanded copy (about 2,800-3,500
  characters): en-US, iw-IL, es-ES, pt-BR, id, hi-IN, ru-RU and ar.

Store-policy notes baked into the copy:
- No third-party trademarks (the generic "cube" / "puzzle cube" only).
- Accurate claims only: the 2x2 solver is optimal, the 3x3 fast solver
  finds a short (not guaranteed shortest) solution.
- No ad-free-day claim. Every full description opens with the outcome
  line (scan -> 3D -> solved in seconds) and closes with a positive
  download call to action (the ads disclosure is Play's own "Contains
  ads" label).
- Short descriptions carry the generic search phrases magic cube,
  puzzle cube and speed cube (translated), never a trademark.
- The daily challenge is personal: one shared scramble per day, a streak
  and the user's best time, all kept on the device (no leaderboard, no
  nicknames, no sign-in). Ads need a connection, so the copy says
  "offline-first" rather than "fully offline" for the app as a whole.
- 29 languages: every entry of the in-app language list counts (Portuguese
  for Brazil and Portugal, Chinese Simplified and Traditional).
- Uzbek and Tatar are not Play listing languages; their copy is kept for
  the website or other stores.
"""

# Play Console language code, app locale, language name, then the texts.
LISTINGS = [
    {
        'play': 'en-US', 'app': 'en', 'name': 'English',
        'title': 'Cube Solver 3x3 – CubeMentor',
        'short': 'Magic cube & puzzle cube solver: scan, solve in 3D, learn. Speed cube timer!',
        'full': """Scan your cube → see every turn in 3D → solved in seconds.

Learn how to solve a 3x3 cube, or get any scrambled cube solved in seconds. CubeMentor scans your cube with the camera, finds the solution and walks you through every turn on a smooth 3D cube with clear arrows. It works for 2x2, 3x3, 4x4, 5x5 and 6x6.

SCAN ANY CUBE WITH YOUR CAMERA
• Hold each face up to the on-screen grid: smart color detection reads every sticker right on your phone, even in tricky lighting
• Tap any sticker to fix it, or enter all colors by hand on a flat cube map
• Built-in checks catch impossible color combinations before you start
• Western and Japanese color schemes

3D STEP-BY-STEP CUBE SOLVER
• See the solution move by move on a 3D cube, with arrows showing exactly which layer to turn and a live move counter
• Play, pause, step back, change the speed and spin the cube with your finger
• Guided mode solves a 3x3 with the beginner method, layer by layer, in 7 clear steps
• Fast mode finds a 3x3 solution of 20 moves or fewer in seconds, and the shortest possible solution for a 2x2
• 4x4 solver, 5x5 solver and 6x6 solver using the reduction method: centers, edge pairing, then the 3x3 stage, with parity fixes
• Standard notation (R, U', Rw, 2R...) for every turn

STEP-BY-STEP CUBE ACADEMY: 30 LESSONS
• Beginner 3x3 course, one lesson per step: white cross, white corners, middle layer, yellow cross, yellow edges, yellow corners and the final twist
• Each lesson shows the goal on a 3D cube, how to hold your cube and why every algorithm works, then lets you practice it
• Every algorithm, from the beginner moves to OLL and PLL, is explained in plain words, with a rhythmic move chant (up, left, down, right) that helps it stick
• Extra courses for the 2x2, the CFOP speed method (F2L, OLL, PLL) and the 4x4, 5x5 and 6x6: centers, edge pairing and parity
• Track your progress for every cube size

3D PATTERN LIBRARY
Checkerboard, cube in a cube, superflip and more: watch each pattern build in 3D, then copy it on your own cube. Or play with the free 3D cube however you like.

SPEEDCUBE TIMER AND DAILY CHALLENGE
• Speedcube timer with 15-second inspection, +2 and DNF, best single and ao5 / ao12 / ao100 averages for every cube size
• Daily Challenge: a fresh scramble every day, a streak to keep alive and your best time of the day

CUBE SECRETS
Collect surprising facts about world records, cube robots and the math behind the puzzle.

OFFLINE, PRIVATE, NO ACCOUNT
• No sign-up, no login, no subscription
• Scanning, solving, lessons, timer and daily challenge all work without internet
• Camera images are analyzed on your phone and never uploaded, and your progress stays on your device

29 LANGUAGES
English, Hebrew, Arabic, Spanish, Portuguese (Brazil and Portugal), French, German, Russian, Polish, Turkish, Indonesian, Filipino, Hindi, Bengali, Japanese, Korean, Chinese (Simplified and Traditional), Vietnamese, Burmese, Malay, Thai, Lao, Ukrainian, Belarusian, Urdu, Uzbek and Tatar.

Whether you want to solve your very first 3x3 cube or speed up your 5x5, CubeMentor is the cube coach in your pocket.

Download CubeMentor now, grab your cube and solve it today: your first solved cube is just a few minutes away!""",
    },
    {
        'play': 'iw-IL', 'app': 'he', 'name': 'Hebrew',
        'title': 'פותר קובייה 3x3 – CubeMentor',
        'short': 'פותר קובייה הונגרית וקוביית פאזל: סורקים ופותרים בתלת־ממד. טיימר ספיד קיוב!',
        'full': """סורקים את הקובייה ← רואים כל סיבוב בתלת־ממד ← פתורה תוך שניות.

לומדים איך פותרים קובייה 3x3, או מקבלים פתרון לכל קובייה מעורבבת תוך שניות. CubeMentor סורקת את הקובייה במצלמה, מוצאת את הפתרון ומלווה אתכם בכל סיבוב על קובייה תלת־ממדית חלקה עם חצים ברורים. מתאים ל־2x2, 3x3, 4x4, 5x5 ו־6x6.

סורקים כל קובייה במצלמה
• מציגים כל פאה מול הרשת שעל המסך: זיהוי הצבעים החכם קורא כל מדבקה ישירות בטלפון, גם בתאורה מאתגרת
• נוגעים במדבקה כדי לתקן אותה, או מזינים את כל הצבעים ידנית על מפת קובייה שטוחה
• בדיקות מובנות מזהות שילובי צבעים בלתי אפשריים עוד לפני שמתחילים
• ערכת צבעים מערבית או יפנית

פותר קובייה תלת־ממדי צעד אחר צעד
• רואים את הפתרון מהלך אחר מהלך על קובייה תלת־ממדית, עם חצים שמראים בדיוק איזו שכבה לסובב ומונה מהלכים חי
• הפעלה, השהיה, צעד אחורה, שינוי מהירות וסיבוב הקובייה באצבע
• מצב מודרך פותר 3x3 בשיטת המתחילים, שכבה אחר שכבה, ב־7 שלבים ברורים
• מצב מהיר מוצא ל־3x3 פתרון של 20 מהלכים או פחות תוך שניות, ואת הפתרון הקצר ביותר האפשרי ל־2x2
• פותר 4x4, פותר 5x5 ופותר 6x6 בשיטת הרדוקציה: מרכזים, חיבור צלעות ואז שלב ה־3x3, כולל תיקוני פריטי
• כתיב סטנדרטי (R, U', Rw, 2R...) לכל סיבוב

אקדמיית קובייה צעד אחר צעד: 30 שיעורים
• קורס מתחילים ל־3x3, שיעור לכל שלב: צלב לבן, פינות לבנות, שכבה אמצעית, צלב צהוב, צלעות צהובות, פינות צהובות והסיבוב האחרון
• כל שיעור מציג את המטרה על קובייה תלת־ממדית, איך להחזיק את הקובייה ולמה כל אלגוריתם עובד, ואז נותן לתרגל
• כל אלגוריתם, ממהלכי המתחילים ועד OLL ו־PLL, מוסבר במילים פשוטות, עם מקצב תנועות (למעלה, שמאלה, למטה, ימינה) שעוזר לזכור אותו
• קורסים נוספים ל־2x2, לשיטת המהירות CFOP (F2L,‏ OLL,‏ PLL) ול־4x4, 5x5 ו־6x6: מרכזים, חיבור צלעות ופריטי
• מעקב התקדמות לכל גודל קובייה

ספריית דוגמאות בתלת־ממד
לוח שחמט, קובייה בתוך קובייה, סופרפליפ ועוד: צופים בכל דוגמה נבנית בתלת־ממד ומעתיקים אותה לקובייה שלכם. או משחקים בחופשיות עם הקובייה התלת־ממדית.

טיימר מהירות ואתגר יומי
• טיימר ספידקיובינג עם 15 שניות בדיקה, ‎+2‎ ו־DNF, זמן שיא וממוצעי ao5 / ao12 / ao100 לכל גודל קובייה
• אתגר יומי: ערבוב חדש בכל יום, רצף ימים לשמור עליו והזמן הטוב ביותר שלכם היום

סודות הקובייה
אוספים עובדות מפתיעות על שיאי עולם, רובוטים שפותרים קוביות והמתמטיקה שמאחורי הפאזל.

בלי אינטרנט, פרטי, בלי חשבון
• בלי הרשמה, בלי התחברות, בלי מנוי
• סריקה, פתרון, שיעורים, טיימר ואתגר יומי עובדים בלי אינטרנט
• תמונות המצלמה מנותחות בטלפון ולעולם לא נשלחות, וההתקדמות שלכם נשמרת במכשיר

29 שפות
עברית, אנגלית, ערבית, ספרדית, פורטוגזית (ברזיל ופורטוגל), צרפתית, גרמנית, רוסית, פולנית, טורקית, אינדונזית, פיליפינית, הינדי, בנגלית, יפנית, קוריאנית, סינית (מפושטת ומסורתית), וייטנאמית, בורמזית, מלאית, תאית, לאו, אוקראינית, בלארוסית, אורדו, אוזבקית וטטרית.

בין אם אתם רוצים לפתור את קוביית ה־3x3 הראשונה שלכם ובין אם להאיץ את ה־5x5, CubeMentor היא מאמנת הקובייה שבכיס שלכם.

הורידו את CubeMentor עכשיו, קחו את הקובייה ביד ופתרו אותה עוד היום: הקובייה הפתורה הראשונה שלכם נמצאת במרחק של כמה דקות בלבד, ומשם הדרך לפתרון לבד ולשיאים חדשים פתוחה!""",
    },
    {
        'play': 'es-ES', 'app': 'es', 'name': 'Spanish (also es-419)',
        'title': 'Resolver Cubo 3x3 – CubeMentor',
        'short': 'Cubo mágico y cubo puzzle: escanea, resuelve en 3D y aprende. ¡Timer speed cube!',
        'full': """Escanea tu cubo → mira cada giro en 3D → resuelto en segundos.

Aprende cómo resolver un cubo 3x3 o resuelve cualquier cubo desordenado en segundos. CubeMentor escanea tu cubo con la cámara, encuentra la solución y te guía en cada giro sobre un cubo 3D fluido con flechas claras. Funciona con 2x2, 3x3, 4x4, 5x5 y 6x6.

ESCANEA CUALQUIER CUBO CON LA CÁMARA
• Coloca cada cara frente a la cuadrícula de la pantalla: la detección inteligente de colores lee cada pegatina en tu propio teléfono, incluso con poca luz
• Toca cualquier pegatina para corregirla o introduce todos los colores a mano en un mapa plano del cubo
• Las comprobaciones integradas detectan combinaciones de colores imposibles antes de empezar
• Esquemas de color occidental y japonés

SOLUCIONADOR DE CUBO 3D PASO A PASO
• Mira la solución movimiento a movimiento en un cubo 3D, con flechas que indican exactamente qué capa girar y un contador de movimientos en directo
• Reproduce, pausa, retrocede, cambia la velocidad y gira el cubo con el dedo
• El modo guiado resuelve el 3x3 con el método principiante, capa por capa, en 7 pasos claros
• El modo rápido encuentra una solución de 20 movimientos o menos para el 3x3 en segundos, y la solución más corta posible para el 2x2
• Solucionador de 4x4, 5x5 y 6x6 con el método de reducción: centros, emparejar aristas y la etapa 3x3, con corrección de paridad
• Notación estándar (R, U', Rw, 2R...) en cada giro

ACADEMIA DEL CUBO PASO A PASO: 30 LECCIONES
• Curso principiante de 3x3, una lección por paso: cruz blanca, esquinas blancas, capa media, cruz amarilla, aristas amarillas, esquinas amarillas y el giro final
• Cada lección muestra el objetivo en un cubo 3D, cómo sujetar el cubo y por qué funciona cada algoritmo, y luego te deja practicarlo
• Cada algoritmo, de los movimientos básicos a OLL y PLL, se explica con palabras sencillas y con un ritmo de giros (arriba, izquierda, abajo, derecha) que ayuda a memorizarlo
• Cursos extra para el 2x2, el método de speedcubing CFOP (F2L, OLL, PLL) y el 4x4, 5x5 y 6x6: centros, aristas y paridad
• Sigue tu progreso en cada tamaño de cubo

BIBLIOTECA DE PATRONES 3D
Tablero de ajedrez, cubo dentro del cubo, superflip y más: mira cómo se forma cada patrón en 3D y cópialo en tu propio cubo. O juega libremente con el cubo 3D.

CRONÓMETRO DE SPEEDCUBING Y RETO DIARIO
• Cronómetro con 15 segundos de inspección, +2 y DNF, mejor tiempo y medias ao5 / ao12 / ao100 para cada tamaño
• Reto diario: una mezcla nueva cada día, una racha que mantener y tu mejor tiempo del día

SECRETOS DEL CUBO
Colecciona datos sorprendentes sobre récords mundiales, robots que resuelven cubos y las matemáticas del rompecabezas.

SIN CONEXIÓN, PRIVADO, SIN CUENTA
• Sin registro, sin inicio de sesión, sin suscripción
• Escaneo, solución, lecciones, cronómetro y reto diario funcionan sin internet
• Las imágenes de la cámara se analizan en tu teléfono y nunca se suben, y tu progreso se queda en tu dispositivo

29 IDIOMAS
Español, inglés, hebreo, árabe, portugués (Brasil y Portugal), francés, alemán, ruso, polaco, turco, indonesio, filipino, hindi, bengalí, japonés, coreano, chino (simplificado y tradicional), vietnamita, birmano, malayo, tailandés, lao, ucraniano, bielorruso, urdu, uzbeko y tártaro.

Tanto si quieres resolver tu primer cubo 3x3 como si buscas bajar tu tiempo en el 5x5, CubeMentor es el entrenador de cubos que llevas en el bolsillo.

Descarga CubeMentor ahora, toma tu cubo y resuélvelo hoy mismo: ¡tu primer cubo resuelto está a solo unos minutos!""",
    },
    {
        'play': 'pt-PT', 'app': 'pt', 'name': 'Portuguese (Portugal)',
        'title': 'Resolver Cubo 3x3 – CubeMentor',
        'short': 'Cubo mágico e cubo puzzle: digitaliza, resolve em 3D e aprende. Speed cube!',
        'full': """Digitaliza o teu cubo → vê cada rotação em 3D → resolvido em segundos.

Ficaste preso num cubo baralhado? Aponta a câmara e o CubeMentor mostra-te exatamente como o resolver, rotação a rotação.

DIGITALIZAÇÃO INSTANTÂNEA
Mostra cada face à grelha de leitura. A deteção inteligente de cores funciona com luz real e podes tocar em qualquer autocolante para o corrigir.

RESOLVE DO 2x2 AO 6x6
A solução mais curta possível para o 2x2, uma solução de 20 movimentos ou menos para o 3x3 em segundos, e o método de redução para os cubos grandes 4x4, 5x5 e 6x6.

GUIA 3D PASSO A PASSO
Segue cada movimento num cubo 3D fluido com setas, reproduzir/pausa, controlo de velocidade e peças destacadas. Escolhe o método para principiantes camada a camada ou a solução mais rápida.

ACADEMIA DO CUBO
Aprende a resolver sozinho: lições interativas curtas da cruz branca à última camada, seguidas de truques avançados e paridade dos cubos grandes. Cada algoritmo, até ao OLL e ao PLL, é explicado em palavras simples, com um ritmo de movimentos (cima, esquerda, baixo, direita) que ajuda a memorizá-lo.

DESAFIO DIÁRIO
Uma nova mistura todos os dias, igual para todos, uma sequência para manter e o teu melhor tempo do dia guardado no dispositivo.

CRONÓMETRO
Inspeção, +2/DNF, melhor tempo e médias ao5 / ao12 / ao100 para cada tamanho.

BIBLIOTECA DE PADRÕES
Xadrez, cubo dentro do cubo e muito mais, no cubo 3D.

29 IDIOMAS, RESOLUÇÃO OFFLINE
Sem conta, sem registo e sem internet para digitalizar e resolver. Esquemas de cores ocidental e japonês.

Descarregue o CubeMentor agora, pegue no seu cubo e resolva-o hoje: o seu primeiro cubo resolvido está a poucos minutos de distância!""",
    },
    {
        'play': 'pt-BR', 'app': 'pt_BR', 'name': 'Portuguese (Brazil)',
        'title': 'Resolver Cubo 3x3 – CubeMentor',
        'short': 'Cubo mágico e cubo quebra-cabeça: escaneie e resolva em 3D. Timer speed cube!',
        'full': """Escaneie seu cubo → veja cada giro em 3D → resolvido em segundos.

Aprenda como montar o cubo 3x3 ou resolva qualquer cubo embaralhado em segundos. O CubeMentor escaneia seu cubo com a câmera, encontra a solução e guia você em cada giro num cubo 3D suave com setas claras. Funciona com 2x2, 3x3, 4x4, 5x5 e 6x6.

ESCANEIE QUALQUER CUBO COM A CÂMERA
• Mostre cada face para a grade na tela: a detecção inteligente de cores lê cada adesivo no próprio celular, mesmo com pouca luz
• Toque em qualquer adesivo para corrigir ou digite todas as cores à mão num mapa plano do cubo
• Verificações automáticas detectam combinações de cores impossíveis antes de começar
• Esquemas de cores ocidental e japonês

RESOLVEDOR DE CUBO 3D PASSO A PASSO
• Veja a solução movimento por movimento num cubo 3D, com setas mostrando exatamente qual camada girar e um contador de movimentos ao vivo
• Reproduza, pause, volte, mude a velocidade e gire o cubo com o dedo
• O modo guiado resolve o 3x3 pelo método iniciante, camada por camada, em 7 etapas claras
• O modo rápido encontra uma solução de 20 movimentos ou menos para o 3x3 em segundos, e a solução mais curta possível para o 2x2
• Resolvedor de 4x4, 5x5 e 6x6 pelo método de redução: centros, pareamento de arestas e a etapa 3x3, com correção de paridade
• Notação padrão (R, U', Rw, 2R...) em cada giro

ACADEMIA DO CUBO PASSO A PASSO: 30 AULAS
• Curso iniciante de 3x3, uma aula por etapa: cruz branca, cantos brancos, camada do meio, cruz amarela, arestas amarelas, cantos amarelos e o giro final
• Cada aula mostra o objetivo num cubo 3D, como segurar o cubo e por que cada algoritmo funciona, e depois deixa você praticar
• Cada algoritmo, dos movimentos básicos ao OLL e PLL, é explicado em palavras simples, com um ritmo de giros (cima, esquerda, baixo, direita) que ajuda a memorizar
• Cursos extras para o 2x2, o método de speedcubing CFOP (F2L, OLL, PLL) e o 4x4, 5x5 e 6x6: centros, arestas e paridade
• Acompanhe seu progresso em cada tamanho de cubo

BIBLIOTECA DE PADRÕES 3D
Tabuleiro de xadrez, cubo dentro do cubo, superflip e mais: veja cada padrão se formar em 3D e copie no seu cubo. Ou brinque à vontade com o cubo 3D.

CRONÔMETRO DE SPEEDCUBING E DESAFIO DIÁRIO
• Cronômetro com 15 segundos de inspeção, +2 e DNF, melhor tempo e médias ao5 / ao12 / ao100 para cada tamanho
• Desafio diário: um embaralhamento novo por dia, uma sequência para manter e seu melhor tempo do dia

SEGREDOS DO CUBO
Colecione curiosidades sobre recordes mundiais, robôs que montam cubos e a matemática por trás do quebra-cabeça.

OFFLINE, PRIVADO, SEM CONTA
• Sem cadastro, sem login, sem assinatura
• Escaneamento, solução, aulas, cronômetro e desafio diário funcionam sem internet
• As imagens da câmera são analisadas no celular e nunca são enviadas, e seu progresso fica no aparelho

29 IDIOMAS
Português (Brasil e Portugal), inglês, espanhol, hebraico, árabe, francês, alemão, russo, polonês, turco, indonésio, filipino, hindi, bengali, japonês, coreano, chinês (simplificado e tradicional), vietnamita, birmanês, malaio, tailandês, laosiano, ucraniano, bielorrusso, urdu, uzbeque e tártaro.

Seja para montar seu primeiro cubo 3x3 ou para baixar seu tempo no 5x5, o CubeMentor é o treinador de cubo no seu bolso.

Baixe o CubeMentor agora, pegue seu cubo e resolva hoje mesmo: seu primeiro cubo resolvido está a poucos minutos de distância!""",
    },
    {
        'play': 'id', 'app': 'id', 'name': 'Indonesian',
        'title': 'Pemecah Kubus 3x3 – CubeMentor',
        'short': 'Kubus ajaib & puzzle cube: pindai, selesaikan dalam 3D. Ada timer speed cube!',
        'full': """Pindai kubusmu → lihat setiap putaran dalam 3D → selesai dalam hitungan detik.

Belajar cara menyelesaikan kubus 3x3, atau selesaikan kubus acak apa pun dalam hitungan detik. CubeMentor memindai kubusmu dengan kamera, menemukan solusinya, lalu memandu setiap putaran di kubus 3D yang mulus dengan panah yang jelas. Mendukung 2x2, 3x3, 4x4, 5x5, dan 6x6.

PINDAI KUBUS APA PUN DENGAN KAMERA
• Hadapkan setiap sisi ke kisi di layar: deteksi warna pintar membaca setiap stiker langsung di ponselmu, bahkan saat cahaya kurang bagus
• Ketuk stiker mana pun untuk memperbaikinya, atau masukkan semua warna secara manual di peta kubus datar
• Pemeriksaan bawaan menemukan kombinasi warna yang mustahil sebelum kamu mulai
• Skema warna Barat dan Jepang

PEMECAH KUBUS 3D LANGKAH DEMI LANGKAH
• Lihat solusinya gerakan demi gerakan di kubus 3D, dengan panah yang menunjukkan lapisan mana yang harus diputar dan penghitung gerakan langsung
• Putar, jeda, mundur, ubah kecepatan, dan putar kubus dengan jarimu
• Mode terpandu menyelesaikan 3x3 dengan metode pemula, lapis demi lapis, dalam 7 langkah yang jelas
• Mode cepat menemukan solusi 3x3 dengan 20 gerakan atau kurang dalam hitungan detik, dan solusi terpendek yang mungkin untuk 2x2
• Pemecah 4x4, 5x5, dan 6x6 dengan metode reduksi: pusat, memasangkan tepi, lalu tahap 3x3, termasuk perbaikan paritas
• Notasi standar (R, U', Rw, 2R...) untuk setiap putaran

AKADEMI KUBUS LANGKAH DEMI LANGKAH: 30 PELAJARAN
• Kursus pemula 3x3, satu pelajaran per langkah: silang putih, sudut putih, lapisan tengah, silang kuning, tepi kuning, sudut kuning, dan putaran terakhir
• Setiap pelajaran menampilkan tujuannya di kubus 3D, cara memegang kubus, dan alasan setiap algoritma bekerja, lalu kamu bisa berlatih
• Setiap algoritma, dari gerakan pemula sampai OLL dan PLL, dijelaskan dengan kata-kata sederhana, lengkap dengan irama gerakan (atas, kiri, bawah, kanan) agar mudah diingat
• Kursus tambahan untuk 2x2, metode speedcubing CFOP (F2L, OLL, PLL), serta 4x4, 5x5, dan 6x6: pusat, pasangan tepi, dan paritas
• Pantau kemajuanmu untuk setiap ukuran kubus

PERPUSTAKAAN POLA 3D
Papan catur, kubus di dalam kubus, superflip, dan lainnya: lihat setiap pola terbentuk dalam 3D, lalu tiru di kubusmu sendiri. Atau bermain bebas dengan kubus 3D.

TIMER SPEEDCUBING DAN TANTANGAN HARIAN
• Timer speedcube dengan inspeksi 15 detik, +2 dan DNF, waktu terbaik, serta rata-rata ao5 / ao12 / ao100 untuk setiap ukuran
• Tantangan Harian: acakan baru setiap hari, streak yang harus dijaga, dan waktu terbaikmu hari itu

RAHASIA KUBUS
Kumpulkan fakta mengejutkan tentang rekor dunia, robot pemecah kubus, dan matematika di balik teka-teki ini.

OFFLINE, PRIVAT, TANPA AKUN
• Tanpa daftar, tanpa login, tanpa langganan
• Memindai, menyelesaikan, pelajaran, timer, dan tantangan harian berjalan tanpa internet
• Gambar kamera dianalisis di ponselmu dan tidak pernah diunggah, dan kemajuanmu tetap di perangkat

29 BAHASA
Indonesia, Inggris, Ibrani, Arab, Spanyol, Portugis (Brasil dan Portugal), Prancis, Jerman, Rusia, Polandia, Turki, Filipino, Hindi, Bengali, Jepang, Korea, Mandarin (Sederhana dan Tradisional), Vietnam, Burma, Melayu, Thai, Lao, Ukraina, Belarus, Urdu, Uzbek, dan Tatar.

Entah kamu ingin menyelesaikan kubus 3x3 pertamamu atau mempercepat waktu 5x5, CubeMentor adalah pelatih kubus di sakumu.

Unduh CubeMentor sekarang, ambil kubusmu dan selesaikan hari ini juga: kubus pertamamu yang selesai hanya tinggal beberapa menit lagi!""",
    },
    {
        'play': 'hi-IN', 'app': 'hi', 'name': 'Hindi',
        'title': 'क्यूब सॉल्वर 3x3 – CubeMentor',
        'short': 'मैजिक क्यूब व पज़ल क्यूब: स्कैन करें, 3D में हल करें, सीखें। स्पीड क्यूब टाइमर!',
        'full': """अपना क्यूब स्कैन करें → हर चाल 3D में देखें → सेकंडों में हल।

3x3 क्यूब हल करना सीखें, या किसी भी उलझे हुए क्यूब को सेकंडों में हल करें। CubeMentor कैमरे से आपका क्यूब स्कैन करता है, हल ढूँढता है और साफ़ तीरों वाले स्मूद 3D क्यूब पर हर घुमाव में आपका साथ देता है। 2x2, 3x3, 4x4, 5x5 और 6x6 के लिए।

कैमरे से कोई भी क्यूब स्कैन करें
• हर फ़ेस को स्क्रीन की ग्रिड के सामने रखें: स्मार्ट रंग पहचान हर स्टिकर को सीधे आपके फ़ोन पर पढ़ती है, कम रोशनी में भी
• किसी भी स्टिकर को टैप करके ठीक करें, या सपाट क्यूब मैप पर सारे रंग खुद भरें
• बिल्ट-इन जाँच शुरू करने से पहले ही असंभव रंग संयोजन पकड़ लेती है
• पश्चिमी और जापानी रंग योजनाएँ

3D कदम-दर-कदम क्यूब सॉल्वर
• 3D क्यूब पर हल चाल-दर-चाल देखें, तीर ठीक बताते हैं कि कौन-सी परत घुमानी है, साथ में लाइव मूव काउंटर
• प्ले, पॉज़, पीछे जाएँ, गति बदलें और उंगली से क्यूब घुमाएँ
• गाइडेड मोड 3x3 को शुरुआती विधि से, परत-दर-परत, 7 साफ़ चरणों में हल करता है
• फ़ास्ट मोड कुछ ही सेकंड में 3x3 का 20 या उससे कम चालों वाला हल ढूँढता है, और 2x2 का सबसे छोटा संभव हल
• 4x4, 5x5 और 6x6 सॉल्वर रिडक्शन विधि से: सेंटर, एज पेयरिंग, फिर 3x3 चरण, पैरिटी सुधार सहित
• हर घुमाव के लिए मानक नोटेशन (R, U', Rw, 2R...)

कदम-दर-कदम क्यूब अकादमी: 30 पाठ
• 3x3 शुरुआती कोर्स, हर चरण का एक पाठ: सफ़ेद क्रॉस, सफ़ेद कोने, बीच की परत, पीला क्रॉस, पीले किनारे, पीले कोने और आख़िरी घुमाव
• हर पाठ 3D क्यूब पर लक्ष्य, क्यूब पकड़ने का तरीका और हर एल्गोरिदम क्यों काम करता है, यह दिखाता है, फिर अभ्यास कराता है
• शुरुआती चालों से OLL और PLL तक, हर एल्गोरिदम आसान शब्दों में समझाया गया है, साथ में चालों की लय (ऊपर, बाएँ, नीचे, दाएँ) जो उसे याद रखने में मदद करती है
• 2x2, CFOP स्पीड विधि (F2L, OLL, PLL) और 4x4, 5x5 व 6x6 के अतिरिक्त कोर्स: सेंटर, एज पेयरिंग और पैरिटी
• हर क्यूब साइज़ के लिए अपनी प्रगति देखें

3D पैटर्न लाइब्रेरी
चेकरबोर्ड, क्यूब के अंदर क्यूब, सुपरफ़्लिप और भी बहुत कुछ: हर पैटर्न को 3D में बनते देखें और अपने क्यूब पर दोहराएँ। या 3D क्यूब के साथ खुलकर खेलें।

स्पीडक्यूब टाइमर और दैनिक चुनौती
• 15 सेकंड इंस्पेक्शन, +2 और DNF, सबसे अच्छा समय और हर साइज़ के लिए ao5 / ao12 / ao100 औसत वाला स्पीडक्यूब टाइमर
• दैनिक चुनौती: हर दिन नया स्क्रैम्बल, बनाए रखने के लिए स्ट्रीक और दिन का आपका सबसे अच्छा समय

क्यूब के राज़
विश्व रिकॉर्ड, क्यूब हल करने वाले रोबोट और इस पहेली के पीछे के गणित के बारे में चौंकाने वाले तथ्य इकट्ठा करें।

ऑफ़लाइन, निजी, बिना अकाउंट
• न साइन-अप, न लॉगिन, न सब्सक्रिप्शन
• स्कैन, हल, पाठ, टाइमर और दैनिक चुनौती बिना इंटरनेट के चलते हैं
• कैमरे की तस्वीरें आपके फ़ोन पर ही जाँची जाती हैं और कभी अपलोड नहीं होतीं, और आपकी प्रगति डिवाइस पर ही रहती है

29 भाषाएँ
हिन्दी, अंग्रेज़ी, बांग्ला, हिब्रू, अरबी, स्पेनिश, पुर्तगाली (ब्राज़ील और पुर्तगाल), फ़्रेंच, जर्मन, रूसी, पोलिश, तुर्की, इंडोनेशियाई, फ़िलिपिनो, जापानी, कोरियाई, चीनी (सरलीकृत और पारंपरिक), वियतनामी, बर्मी, मलय, थाई, लाओ, यूक्रेनी, बेलारूसी, उर्दू, उज़्बेक और तातार।

चाहे आप अपना पहला 3x3 क्यूब हल करना चाहते हों या 5x5 पर समय घटाना, CubeMentor आपकी जेब में आपका क्यूब कोच है।

अभी CubeMentor डाउनलोड करें, अपना क्यूब उठाएँ और आज ही उसे हल करें: आपका पहला हल किया हुआ क्यूब बस कुछ ही मिनट दूर है!""",
    },
    {
        'play': 'fil', 'app': 'fil', 'name': 'Filipino',
        'title': 'Cube Solver 3x3 – CubeMentor',
        'short': 'Magic cube at puzzle cube solver: i-scan, lutasin sa 3D. May speed cube timer!',
        'full': """I-scan ang iyong cube → makita ang bawat ikot sa 3D → lutas sa ilang segundo.

Naiipit sa magulong cube? Itutok ang camera at ipapakita ng CubeMentor kung paano ito lutasin, isang ikot bawat hakbang.

MABILIS NA CAMERA SCAN
Itapat ang bawat mukha sa scan grid. Gumagana ang matalinong color detection kahit sa totoong ilaw, at puwede mong i-tap ang kahit anong sticker para itama.

LUTASIN ANG 2x2 HANGGANG 6x6
Pinakamaikling posibleng solusyon para sa 2x2, solusyon para sa 3x3 na 20 galaw o mas kaunti sa loob ng ilang segundo, at reduction method para sa malalaking 4x4, 5x5 at 6x6.

3D NA GABAY, HAKBANG-HAKBANG
Sundan ang bawat galaw sa makinis na 3D cube na may mga arrow, play/pause, kontrol ng bilis at naka-highlight na piraso. Piliin ang beginner layer-by-layer o ang pinakamabilis na solusyon.

CUBE ACADEMY
Matutong lumutas nang mag-isa: maiikling interactive na aralin mula white cross hanggang huling layer, pagkatapos ay advanced na teknik at big-cube parity. Bawat algorithm, hanggang OLL at PLL, ay ipinapaliwanag sa simpleng salita, may ritmo ng galaw (taas, kaliwa, baba, kanan) para madaling tandaan.

DAILY CHALLENGE
Bagong scramble araw-araw, pareho para sa lahat, streak na dapat panatilihin at ang pinakamabilis mong oras sa araw na naka-save sa device mo.

SPEED TIMER
Inspection, +2/DNF, best time at ao5 / ao12 / ao100 na average para sa bawat laki.

PATTERN LIBRARY
Checkerboard, cube-in-cube at iba pa, sa 3D cube.

29 WIKA, OFFLINE NA PAGLUTAS
Walang account, walang sign-up, walang internet na kailangan para mag-scan at lumutas. May Western at Japanese na color scheme.

I-download na ang CubeMentor, kunin ang iyong cube at lutasin ito ngayon din: ilang minuto na lang ang layo ng una mong nalutas na cube!""",
    },
    {
        'play': 'ar', 'app': 'ar', 'name': 'Arabic',
        'title': 'حل المكعب 3x3 – CubeMentor',
        'short': 'حلّال المكعب السحري ومكعب الألغاز: امسح وحلّ بتقنية 3D. مؤقت مكعب السرعة!',
        'full': """امسح مكعبك ← شاهد كل حركة بتقنية ثلاثية الأبعاد ← يُحل في ثوانٍ.

تعلّم طريقة حل مكعب 3x3، أو احصل على حل أي مكعب مبعثر خلال ثوانٍ. يمسح CubeMentor مكعبك بالكاميرا ويجد الحل ويرشدك في كل دورة على مكعب ثلاثي الأبعاد سلس مع أسهم واضحة. يدعم 2x2 و3x3 و4x4 و5x5 و6x6.

امسح أي مكعب بالكاميرا
• وجّه كل وجه نحو الشبكة على الشاشة: يقرأ الكشف الذكي عن الألوان كل ملصق على هاتفك مباشرة، حتى في الإضاءة الصعبة
• المس أي ملصق لتصحيحه، أو أدخل كل الألوان يدويًا على خريطة مسطحة للمكعب
• فحوص مدمجة تكشف تركيبات الألوان المستحيلة قبل أن تبدأ
• نظاما الألوان الغربي والياباني

حلّال مكعب ثلاثي الأبعاد خطوة بخطوة
• شاهد الحل حركة بحركة على مكعب ثلاثي الأبعاد، مع أسهم تبيّن الطبقة التي تديرها وعدّاد حركات مباشر
• تشغيل وإيقاف مؤقت ورجوع خطوة وتغيير السرعة وتدوير المكعب بإصبعك
• الوضع الموجَّه يحل 3x3 بطريقة المبتدئين، طبقة بطبقة، في 7 خطوات واضحة
• الوضع السريع يجد لمكعب 3x3 حلًا من 20 حركة أو أقل خلال ثوانٍ، وأقصر حل ممكن لمكعب 2x2
• حلّال 4x4 و5x5 و6x6 بطريقة الاختزال: المراكز ثم تزويج الحواف ثم مرحلة 3x3، مع تصحيح التكافؤ (الباريتي)
• ترميز قياسي (R وU' وRw و2R...) لكل دورة

أكاديمية المكعب خطوة بخطوة: 30 درسًا
• دورة المبتدئين لمكعب 3x3، درس لكل خطوة: الصليب الأبيض، الزوايا البيضاء، الطبقة الوسطى، الصليب الأصفر، الحواف الصفراء، الزوايا الصفراء والدورة الأخيرة
• يعرض كل درس الهدف على مكعب ثلاثي الأبعاد، وكيف تمسك المكعب، ولماذا تعمل كل خوارزمية، ثم يتيح لك التدرّب
• كل خوارزمية، من حركات المبتدئين حتى OLL وPLL، مشروحة بكلمات بسيطة، مع إيقاع للحركات (أعلى، يسار، أسفل، يمين) يساعدك على حفظها
• دورات إضافية لمكعب 2x2 وطريقة السرعة CFOP ‏(F2L وOLL وPLL) ولمكعبات 4x4 و5x5 و6x6: المراكز والحواف والتكافؤ
• تابع تقدّمك في كل مقاس

مكتبة أنماط ثلاثية الأبعاد
رقعة الشطرنج، مكعب داخل مكعب، السوبرفليب وغيرها: شاهد كل نمط يتكوّن بالأبعاد الثلاثية ثم انسخه على مكعبك. أو العب بحرية بالمكعب ثلاثي الأبعاد.

مؤقت سرعة وتحدٍّ يومي
• مؤقت سبيدكيوب مع 15 ثانية للفحص و+2 وDNF وأفضل زمن ومتوسطات ao5 / ao12 / ao100 لكل مقاس
• تحدٍّ يومي: خلطة جديدة كل يوم، وسلسلة أيام تحافظ عليها، وأفضل زمن لك في اليوم

أسرار المكعب
اجمع حقائق مدهشة عن الأرقام القياسية العالمية والروبوتات التي تحل المكعب والرياضيات وراء اللغز.

دون اتصال، خاص، بلا حساب
• بلا تسجيل ولا دخول ولا اشتراك
• المسح والحل والدروس والمؤقت والتحدي اليومي تعمل دون إنترنت
• تُحلَّل صور الكاميرا على هاتفك ولا تُرفع أبدًا، ويبقى تقدّمك على جهازك

29 لغة
العربية، الإنجليزية، العبرية، الإسبانية، البرتغالية (البرازيل والبرتغال)، الفرنسية، الألمانية، الروسية، البولندية، التركية، الإندونيسية، الفلبينية، الهندية، البنغالية، اليابانية، الكورية، الصينية (المبسطة والتقليدية)، الفيتنامية، البورمية، الملايوية، التايلاندية، اللاوية، الأوكرانية، البيلاروسية، الأردية، الأوزبكية والتترية.

سواء أردت حل أول مكعب 3x3 أو تسريع زمنك على 5x5، فإن CubeMentor هو مدرّب المكعب في جيبك.

حمّل CubeMentor الآن، أمسك مكعبك وحُلّه اليوم: مكعبك الأول المحلول على بُعد دقائق قليلة فقط، ومن هناك ينفتح أمامك طريق الحل وحدك وتحطيم أرقامك القياسية!""",
    },
    {
        'play': 'fr-FR', 'app': 'fr', 'name': 'French',
        'title': 'Solveur Cube 3x3 – CubeMentor',
        'short': 'Cube magique, cube casse-tête : scannez, résolvez en 3D. Chrono speed cube !',
        'full': """Scannez votre cube → voyez chaque mouvement en 3D → résolu en quelques secondes.

Bloqué sur un cube mélangé ? Pointez la caméra et CubeMentor vous montre exactement comment le résoudre, mouvement par mouvement.

SCAN INSTANTANÉ À LA CAMÉRA
Présentez chaque face à la grille. La détection intelligente des couleurs fonctionne sous un vrai éclairage et vous pouvez toucher n'importe quel autocollant pour le corriger.

RÉSOUT DU 2x2 AU 6x6
La solution la plus courte possible pour le 2x2, une solution de 20 mouvements ou moins pour le 3x3 en quelques secondes, et la méthode de réduction pour les grands cubes 4x4, 5x5 et 6x6.

GUIDE 3D PAS À PAS
Suivez chaque mouvement sur un cube 3D fluide avec flèches, lecture/pause, réglage de la vitesse et pièces mises en évidence. Choisissez la méthode débutant couche par couche ou la solution la plus rapide.

ACADÉMIE DU CUBE
Apprenez à résoudre seul : de courtes leçons interactives de la croix blanche à la dernière couche, puis des techniques avancées et la parité des grands cubes. Chaque algorithme, jusqu'à l'OLL et la PLL, est expliqué avec des mots simples et un rythme de mouvements (haut, gauche, bas, droite) qui aide à le retenir.

DÉFI DU JOUR
Un nouveau mélange chaque jour, le même pour tous, une série à entretenir et votre meilleur temps du jour enregistré sur votre appareil.

CHRONOMÈTRE
Inspection, +2/DNF, meilleur temps et moyennes ao5 / ao12 / ao100 pour chaque taille.

BIBLIOTHÈQUE DE MOTIFS
Damier, cube dans le cube et bien d'autres, sur le cube 3D.

29 LANGUES, RÉSOLUTION HORS LIGNE
Aucun compte, aucune inscription, pas besoin d'internet pour scanner et résoudre. Schémas de couleurs occidental et japonais.

Téléchargez CubeMentor maintenant, prenez votre cube et résolvez-le dès aujourd’hui : votre premier cube résolu n’est qu’à quelques minutes !""",
    },
    {
        'play': 'de-DE', 'app': 'de', 'name': 'German',
        'title': 'Zauberwürfel Löser: CubeMentor',
        'short': 'Zauberwürfel & Puzzle-Würfel lösen: scannen, in 3D lösen. Speed-Cube-Timer!',
        'full': """Würfel scannen → jede Drehung in 3D sehen → in Sekunden gelöst.

Hängst du an einem verdrehten Würfel fest? Richte die Kamera darauf und CubeMentor zeigt dir genau, wie du ihn löst – Zug für Zug.

SOFORT-SCAN MIT DER KAMERA
Halte jede Seite vor das Scan-Raster. Die smarte Farberkennung funktioniert bei echtem Licht, und du kannst jeden Sticker antippen, um ihn zu korrigieren.

LÖST 2x2 BIS 6x6
Die kürzestmögliche Lösung für den 2x2, eine 3x3-Lösung mit höchstens 20 Zügen in Sekunden und die Reduktionsmethode für die großen Würfel 4x4, 5x5 und 6x6.

3D-ANLEITUNG SCHRITT FÜR SCHRITT
Verfolge jeden Zug auf einem flüssigen 3D-Würfel mit Pfeilen, Play/Pause, Tempo-Regler und hervorgehobenen Steinen. Wähle die Anfängermethode Schicht für Schicht oder die schnellste Lösung.

WÜRFEL-AKADEMIE
Lerne, selbst zu lösen: kurze interaktive Lektionen vom weißen Kreuz bis zur letzten Ebene, danach Profi-Tricks und Parität großer Würfel. Jeder Algorithmus bis hin zu OLL und PLL wird in einfachen Worten erklärt, mit einem Zug-Rhythmus (hoch, links, runter, rechts), der beim Merken hilft.

TAGES-CHALLENGE
Jeden Tag ein neuer Scramble, für alle derselbe, eine Serie zum Halten und deine Tagesbestzeit auf deinem Gerät gespeichert.

SPEED-TIMER
Inspektion, +2/DNF, Bestzeit und ao5- / ao12- / ao100-Schnitte für jede Würfelgröße.

MUSTER-BIBLIOTHEK
Schachbrett, Würfel im Würfel und mehr – auf dem 3D-Würfel.

29 SPRACHEN, LÖSEN OHNE INTERNET
Kein Konto, keine Anmeldung, kein Internet zum Scannen und Lösen nötig. Westliches und japanisches Farbschema.

Lade CubeMentor jetzt herunter, schnapp dir deinen Würfel und löse ihn noch heute: Dein erster gelöster Würfel ist nur ein paar Minuten entfernt!""",
    },
    {
        'play': 'ru-RU', 'app': 'ru', 'name': 'Russian',
        'title': 'Сборка кубика 3x3 – CubeMentor',
        'short': 'Магический кубик и кубик-головоломка: скан и сборка в 3D. Таймер спидкуба!',
        'full': """Отсканируйте кубик → смотрите каждый поворот в 3D → собран за секунды.

Узнайте, как собрать кубик 3x3, или соберите любой запутанный кубик за секунды. CubeMentor сканирует кубик камерой, находит решение и ведёт вас по каждому повороту на плавном 3D-кубике с понятными стрелками. Подходит для 2x2, 3x3, 4x4, 5x5 и 6x6.

СКАНИРУЙТЕ ЛЮБОЙ КУБИК КАМЕРОЙ
• Покажите каждую грань сетке на экране: умное распознавание цветов считывает каждую наклейку прямо на телефоне, даже при неудобном освещении
• Коснитесь любой наклейки, чтобы исправить её, или введите все цвета вручную на развёртке кубика
• Встроенные проверки находят невозможные сочетания цветов ещё до начала
• Западная и японская цветовые схемы

ПОШАГОВЫЙ 3D-РЕШАТЕЛЬ КУБИКА
• Смотрите решение ход за ходом на 3D-кубике: стрелки показывают, какой слой повернуть, а счётчик ходов работает в реальном времени
• Воспроизведение, пауза, шаг назад, смена скорости и вращение кубика пальцем
• Режим с подсказками собирает 3x3 методом для начинающих, слой за слоем, в 7 понятных этапов
• Быстрый режим за считаные секунды находит решение 3x3 не длиннее 20 ходов и самое короткое возможное решение для 2x2
• Решатель 4x4, 5x5 и 6x6 методом редукции: центры, сборка рёбер, затем этап 3x3 с исправлением паритета
• Стандартная нотация (R, U', Rw, 2R...) для каждого поворота

ПОШАГОВАЯ АКАДЕМИЯ КУБИКА: 30 УРОКОВ
• Курс 3x3 для начинающих, по уроку на этап: белый крест, белые углы, средний слой, жёлтый крест, жёлтые рёбра, жёлтые углы и финальный поворот
• Каждый урок показывает цель на 3D-кубике, как держать кубик и почему работает каждый алгоритм, а затем даёт потренироваться
• Каждый алгоритм, от ходов для новичков до OLL и PLL, объяснён простыми словами, а ритм ходов (вверх, влево, вниз, вправо) помогает его запомнить
• Дополнительные курсы для 2x2, скоростного метода CFOP (F2L, OLL, PLL) и для 4x4, 5x5 и 6x6: центры, рёбра и паритет
• Отслеживайте прогресс для каждого размера

3D-БИБЛИОТЕКА УЗОРОВ
Шахматная доска, кубик в кубике, суперфлип и другие: смотрите, как узор складывается в 3D, и повторяйте его на своём кубике. Или просто крутите 3D-кубик как хотите.

ТАЙМЕР ДЛЯ СПИДКУБИНГА И ИСПЫТАНИЕ ДНЯ
• Таймер с 15-секундным осмотром, +2 и DNF, лучшим временем и средними ao5 / ao12 / ao100 для каждого размера
• Испытание дня: новый скрамбл каждый день, серия, которую нужно сохранить, и ваше лучшее время дня

СЕКРЕТЫ КУБИКА
Собирайте удивительные факты о мировых рекордах, роботах-сборщиках и математике головоломки.

БЕЗ ИНТЕРНЕТА, ПРИВАТНО, БЕЗ АККАУНТА
• Без регистрации, входа и подписки
• Сканирование, сборка, уроки, таймер и испытание дня работают без интернета
• Снимки камеры анализируются на телефоне и никуда не загружаются, а прогресс хранится на устройстве

29 ЯЗЫКОВ
Русский, английский, иврит, арабский, испанский, португальский (Бразилия и Португалия), французский, немецкий, польский, турецкий, индонезийский, филиппинский, хинди, бенгальский, японский, корейский, китайский (упрощённый и традиционный), вьетнамский, бирманский, малайский, тайский, лаосский, украинский, белорусский, урду, узбекский и татарский.

Хотите собрать свой первый кубик 3x3 или ускорить сборку 5x5? CubeMentor — тренер по кубику у вас в кармане.

Скачайте CubeMentor прямо сейчас, возьмите кубик и соберите его уже сегодня: ваш первый собранный кубик всего в нескольких минутах!""",
    },
    {
        'play': 'pl-PL', 'app': 'pl', 'name': 'Polish',
        'title': 'Układanie kostki – CubeMentor',
        'short': 'Magiczna kostka i kostka logiczna: skanuj, układaj w 3D. Timer speed cube!',
        'full': """Zeskanuj kostkę → zobacz każdy ruch w 3D → ułożona w kilka sekund.

Utknąłeś na pomieszanej kostce? Skieruj na nią aparat, a CubeMentor pokaże ci dokładnie, jak ją ułożyć, ruch po ruchu.

BŁYSKAWICZNE SKANOWANIE
Pokaż każdą ściankę siatce skanera. Inteligentne rozpoznawanie kolorów działa przy zwykłym świetle, a każdą naklejkę możesz poprawić dotknięciem.

UKŁADA OD 2x2 DO 6x6
Najkrótsze możliwe rozwiązanie dla 2x2, rozwiązanie 3x3 w maksymalnie 20 ruchach w kilka sekund oraz metoda redukcji dla dużych kostek 4x4, 5x5 i 6x6.

PRZEWODNIK 3D KROK PO KROKU
Śledź każdy ruch na płynnej kostce 3D ze strzałkami, odtwarzaniem/pauzą, regulacją tempa i podświetlonymi elementami. Wybierz metodę warstwową dla początkujących albo najszybsze rozwiązanie.

AKADEMIA KOSTKI
Naucz się układać samodzielnie: krótkie interaktywne lekcje od białego krzyża do ostatniej warstwy, potem zaawansowane triki i parzystość dużych kostek. Każdy algorytm, aż do OLL i PLL, jest wyjaśniony prostymi słowami, z rytmem ruchów (góra, lewo, dół, prawo), który pomaga go zapamiętać.

WYZWANIE DNIA
Nowy scramble każdego dnia, taki sam dla wszystkich, seria do utrzymania i Twój najlepszy czas dnia zapisany na urządzeniu.

STOPER
Inspekcja, +2/DNF, najlepszy czas i średnie ao5 / ao12 / ao100 dla każdego rozmiaru.

BIBLIOTEKA WZORÓW
Szachownica, kostka w kostce i wiele więcej na kostce 3D.

29 JĘZYKÓW, UKŁADANIE OFFLINE
Bez konta, bez rejestracji i bez internetu do skanowania i układania. Zachodni i japoński schemat kolorów.

Pobierz CubeMentor już teraz, chwyć kostkę i ułóż ją jeszcze dziś: Twoja pierwsza ułożona kostka jest tylko kilka minut stąd!""",
    },
    {
        'play': 'tr-TR', 'app': 'tr', 'name': 'Turkish',
        'title': 'Zeka Küpü Çözücü – CubeMentor',
        'short': 'Sihirli küp ve zeka küpü çözücü: tara, 3D’de çöz. Hız küpü (speed cube) sayacı!',
        'full': """Küpünü tara → her hamleyi 3D’de gör → saniyeler içinde çözüldü.

Karışık bir küpte mi takıldın? Kamerayı tut, CubeMentor sana nasıl çözeceğini hamle hamle göstersin.

ANINDA KAMERA TARAMA
Her yüzü tarama ızgarasına göster. Akıllı renk algılama gerçek ışıkta çalışır, istediğin çıkartmaya dokunup düzeltebilirsin.

2x2'DEN 6x6'YA ÇÖZÜM
2x2 için mümkün olan en kısa çözüm, 3x3 için saniyeler içinde 20 hamle veya daha kısa bir çözüm, 4x4, 5x5 ve 6x6 büyük küpler için indirgeme yöntemi.

ADIM ADIM 3D REHBER
Oklar, oynat/duraklat, hız ayarı ve vurgulanan parçalarla akıcı bir 3D küpte her hamleyi takip et. Katman katman başlangıç yöntemini ya da en hızlı çözümü seç.

KÜP AKADEMİSİ
Kendin çözmeyi öğren: beyaz artıdan son katmana kısa etkileşimli dersler, ardından ileri teknikler ve büyük küp paritesi. OLL ve PLL dahil her algoritma sade bir dille anlatılır; hamle ritmi (yukarı, sola, aşağı, sağa) ezberlemeyi kolaylaştırır.

GÜNLÜK GÖREV
Her gün herkes için aynı yeni bir karıştırma, korunacak bir seri ve cihazına kaydedilen günün en iyi süren.

HIZ SAYACI
İnceleme süresi, +2/DNF, en iyi süre ve her boyut için ao5 / ao12 / ao100 ortalamaları.

DESEN KÜTÜPHANESİ
Dama tahtası, küp içinde küp ve daha fazlası 3D küpte.

29 DİL, ÇEVRİMDIŞI ÇÖZÜM
Hesap yok, kayıt yok, taramak ve çözmek için internet gerekmez. Batı ve Japon renk şemaları desteklenir.

CubeMentor’u hemen indir, küpünü eline al ve bugün çöz: ilk çözdüğün küp sadece birkaç dakika uzağında!""",
    },
    {
        'play': 'ja-JP', 'app': 'ja', 'name': 'Japanese',
        'title': 'キューブ解き方・ソルバー – CubeMentor',
        'short': 'マジックキューブ・パズルキューブをスキャンして3Dで解く。スピードキューブ用タイマーも！',
        'full': """キューブをスキャン → すべての回転を3Dで確認 → 数秒で完成。

3×3キューブの解き方を覚えたい人も、崩れたキューブをすぐに戻したい人も。CubeMentor はカメラでキューブをスキャンして解法を見つけ、なめらかな3Dキューブと分かりやすい矢印で一手ずつ案内します。2×2、3×3、4×4、5×5、6×6 に対応。

カメラでキューブをスキャン
• 各面を画面の枠に合わせるだけ。賢い色認識がスマホの中ですべてのステッカーを読み取り、照明が難しい場所でも使えます
• ステッカーをタップして修正、または展開図で色を手入力
• ありえない色の組み合わせは、解く前に自動でチェック
• 西洋配色と日本配色に対応

3Dステップガイド付きキューブソルバー
• 3Dキューブで解法を一手ずつ表示。回す層を矢印で示し、手数カウンターも表示
• 再生、一時停止、一手戻る、速度変更、指でキューブを回して確認
• ガイドモードは初心者向けの層ごとの解法（LBL）で、3×3を7つのステップで解きます
• 高速モードは3×3なら数秒で20手以内の解を、2×2なら最短手順を表示
• 4×4・5×5・6×6ソルバーはリダクション法：センター、エッジペアリング、3×3の段階、パリティ修正まで
• すべての回転を標準記法（R、U'、Rw、2R…）で表示

30レッスンのキューブアカデミー
• 3×3初心者コース：白い十字、白い角、中段、黄色い十字、黄色いエッジ、黄色い角、最後のひねりまで、ステップごとに1レッスン
• 各レッスンで3Dキューブにゴールを表示し、キューブの持ち方と手順が効く理由を説明してから練習
• 初心者向けの手順からOLL・PLLまで、すべての手順をやさしい言葉で解説。「上・左・下・右」のリズムで覚えやすくなっています
• 2×2、スピード解法CFOP（F2L、OLL、PLL）、4×4・5×5・6×6（センター、エッジペアリング、パリティ）の追加コース
• キューブのサイズごとに進み具合を記録

3Dパターン集
チェッカーボード、キューブインキューブ、スーパーフリップなど。3Dで模様ができていく様子を見てから、自分のキューブで再現できます。自由に回せる3Dキューブでも遊べます。

スピードキューブタイマーとデイリーチャレンジ
• 15秒インスペクション、+2とDNF、ベストタイム、ao5 / ao12 / ao100 平均を各サイズで記録
• デイリーチャレンジ：毎日新しいスクランブル、続けたい連続記録、その日のベストタイム

キューブの秘密
世界記録、キューブロボット、パズルの裏にある数学など、驚きの豆知識を集めよう。

オフライン・プライバシー重視・アカウント不要
• 登録、ログイン、サブスクリプションは一切なし
• スキャン、解法、レッスン、タイマー、デイリーチャレンジはインターネットなしで使えます
• カメラ画像はスマホの中で解析され、アップロードされません。進み具合も端末に保存されます

29言語に対応
日本語、英語、ヘブライ語、アラビア語、スペイン語、ポルトガル語（ブラジル・ポルトガル）、フランス語、ドイツ語、ロシア語、ポーランド語、トルコ語、インドネシア語、フィリピン語、ヒンディー語、ベンガル語、韓国語、中国語（簡体字・繁体字）、ベトナム語、ビルマ語、マレー語、タイ語、ラオ語、ウクライナ語、ベラルーシ語、ウルドゥー語、ウズベク語、タタール語。

はじめての3×3キューブを完成させたい人も、5×5をもっと速く解きたい人も。CubeMentor はポケットの中のキューブコーチです。

今すぐ CubeMentor をダウンロードして、キューブを手に取り、今日さっそく揃えましょう。はじめての完成まで、あと数分です！""",
    },
    {
        'play': 'ko-KR', 'app': 'ko', 'name': 'Korean',
        'title': '큐브 맞추기 3x3 – CubeMentor',
        'short': '매직큐브·퍼즐 큐브를 스캔하고 3D로 풀어요. 스피드 큐브 타이머까지!',
        'full': """큐브를 스캔 → 모든 회전을 3D로 확인 → 몇 초 만에 완성.

3×3 큐브 맞추는 법을 배우고 싶을 때도, 섞인 큐브를 바로 풀고 싶을 때도. CubeMentor는 카메라로 큐브를 스캔해 풀이를 찾고, 부드러운 3D 큐브와 알기 쉬운 화살표로 한 수씩 안내합니다. 2×2, 3×3, 4×4, 5×5, 6×6을 지원해요.

카메라로 큐브 스캔
• 각 면을 화면의 격자에 맞추기만 하면 똑똑한 색 인식이 휴대폰 안에서 모든 스티커를 읽어요. 조명이 까다로운 곳에서도 OK
• 스티커를 탭해서 고치거나, 펼친 큐브 지도에 색을 직접 입력
• 불가능한 색 조합은 풀기 전에 자동으로 확인
• 서양식·일본식 색 배치 지원

3D 단계별 큐브 솔버
• 3D 큐브에서 풀이를 한 수씩 확인. 돌릴 층을 화살표로 정확히 보여 주고, 실시간 수 카운터도 표시
• 재생, 일시정지, 한 수 뒤로, 속도 조절, 손가락으로 큐브 돌려 보기
• 가이드 모드는 초보자용 층별 공식(LBL)으로 3×3을 7단계에 걸쳐 풀어요
• 빠른 모드는 3×3은 몇 초 만에 20수 이하의 풀이를, 2×2는 가능한 가장 짧은 풀이를 찾아요
• 4×4·5×5·6×6 솔버는 리덕션 방식: 센터, 엣지 페어링, 3×3 단계, 패리티 해결까지
• 모든 회전을 표준 기호(R, U', Rw, 2R...)로 표시

30개 레슨의 큐브 아카데미
• 3×3 초보자 코스, 단계마다 한 레슨: 흰색 십자, 흰색 코너, 가운데 층, 노란색 십자, 노란색 엣지, 노란색 코너, 마지막 비틀기까지
• 레슨마다 3D 큐브로 목표를 보여 주고, 큐브 잡는 법과 공식이 통하는 이유를 설명한 뒤 직접 연습
• 초보자 공식부터 OLL과 PLL까지 모든 공식을 쉬운 말로 설명하고, '위, 왼쪽, 아래, 오른쪽' 리듬으로 쉽게 외울 수 있어요
• 2×2, 스피드큐빙 공식 CFOP(F2L, OLL, PLL), 4×4·5×5·6×6(센터, 엣지 페어링, 패리티) 추가 코스
• 큐브 크기별 진도 기록

3D 패턴 라이브러리
체커보드, 큐브 인 큐브, 슈퍼플립 등. 3D로 패턴이 만들어지는 과정을 보고 내 큐브로 따라 해 보세요. 자유롭게 돌리는 3D 큐브로 놀 수도 있어요.

스피드큐브 타이머와 데일리 챌린지
• 15초 인스펙션, +2와 DNF, 최고 기록, 큐브 크기별 ao5 / ao12 / ao100 평균
• 데일리 챌린지: 매일 새로운 스크램블, 이어 가고 싶은 연속 기록, 그날의 최고 기록

큐브의 비밀
세계 기록, 큐브 로봇, 퍼즐 속 수학까지, 놀라운 큐브 상식을 모아 보세요.

오프라인, 개인정보 보호, 계정 없음
• 가입, 로그인, 구독 없음
• 스캔, 풀이, 레슨, 타이머, 데일리 챌린지 모두 인터넷 없이 사용
• 카메라 이미지는 휴대폰 안에서 분석되고 업로드되지 않으며, 진도도 기기에만 저장돼요

29개 언어
한국어, 영어, 히브리어, 아랍어, 스페인어, 포르투갈어(브라질·포르투갈), 프랑스어, 독일어, 러시아어, 폴란드어, 튀르키예어, 인도네시아어, 필리핀어, 힌디어, 벵골어, 일본어, 중국어(간체·번체), 베트남어, 버마어, 말레이어, 태국어, 라오어, 우크라이나어, 벨라루스어, 우르두어, 우즈베크어, 타타르어.

처음으로 3×3 큐브를 맞추고 싶을 때도, 5×5를 더 빨리 풀고 싶을 때도. CubeMentor는 주머니 속 큐브 코치입니다.

지금 CubeMentor를 다운로드하고 큐브를 손에 들어 오늘 바로 맞춰 보세요. 첫 완성까지 단 몇 분이면 충분합니다!""",
    },
    {
        'play': 'zh-CN', 'app': 'zh', 'name': 'Chinese (Simplified)',
        'title': '魔方还原助手 – CubeMentor',
        'short': '魔方、益智方块一扫即解，3D 逐步教学，还有速拧魔方计时器！',
        'full': """扫描魔方 → 3D 查看每一步转动 → 几秒内还原。

想学会三阶魔方（3×3）怎么还原，或者想把打乱的魔方马上复原？CubeMentor 用相机扫描你的魔方，算出解法，再用流畅的 3D 魔方和清晰的箭头一步步带你转。支持二阶到六阶：2×2、3×3、4×4、5×5、6×6。

相机扫描魔方
• 把每个面对准屏幕上的网格，智能颜色识别直接在手机上读出每一块贴纸，光线不好也能用
• 点一下贴纸即可修改，也可以在魔方展开图上手动填色
• 开始之前自动检查不可能出现的颜色组合
• 支持西方配色和日本配色

3D 分步魔方解法器
• 在 3D 魔方上一步步查看解法，箭头准确标出要转哪一层，并实时显示步数
• 播放、暂停、后退一步、调节速度，还能用手指旋转魔方
• 引导模式用新手层先法（LBL），分 7 个清晰步骤还原三阶魔方
• 快速模式几秒内给出 20 步以内的三阶解法，二阶给出最短解
• 四阶、五阶、六阶解法器采用降阶法：中心、棱块配对、再按三阶还原，并处理奇偶校验（parity）
• 每一步都用标准公式记号（R、U'、Rw、2R…）

30 节课的魔方学院
• 三阶新手课程，每个步骤一节课：白色十字、白色角块、中层、黄色十字、黄色棱块、黄色角块和最后一转
• 每节课先在 3D 魔方上展示目标，讲清楚怎么拿魔方、公式为什么有效，然后让你动手练习
• 从入门公式到 OLL、PLL，每个公式都用大白话讲解，再配上“上、左、下、右”的转动节奏，轻松记住
• 更多课程：二阶、速拧方法 CFOP（F2L、OLL、PLL），以及四阶、五阶、六阶的中心、棱块配对和奇偶校验
• 按魔方阶数记录学习进度

3D 图案库
棋盘格、魔方中的魔方、超级翻转等等：先看图案在 3D 中一步步拼出来，再在自己的魔方上照着转。也可以随意玩 3D 魔方。

速拧计时器和每日挑战
• 15 秒观察、+2 和 DNF、最佳成绩，以及每种阶数的 ao5 / ao12 / ao100 平均
• 每日挑战：每天一个新打乱、要保持的连续天数，以及你当天的最佳成绩

魔方秘密
收集关于世界纪录、魔方机器人和魔方背后数学的惊人小知识。

离线、私密、无需账号
• 无需注册、无需登录、没有订阅
• 扫描、还原、课程、计时器和每日挑战都不需要网络
• 相机画面只在手机上分析，绝不上传，学习进度也只保存在你的设备上

支持 29 种语言
简体中文、繁体中文、英语、希伯来语、阿拉伯语、西班牙语、葡萄牙语（巴西和葡萄牙）、法语、德语、俄语、波兰语、土耳其语、印尼语、菲律宾语、印地语、孟加拉语、日语、韩语、越南语、缅甸语、马来语、泰语、老挝语、乌克兰语、白俄罗斯语、乌尔都语、乌兹别克语和鞑靼语。

无论你是想还原人生第一个三阶魔方，还是想把五阶拧得更快，CubeMentor 都是你口袋里的魔方教练。

立即下载 CubeMentor，拿起你的魔方，今天就把它还原：你的第一次还原只需几分钟！""",
    },
    {
        'play': 'zh-TW', 'app': 'zh_TW', 'name': 'Chinese (Traditional)',
        'title': '魔術方塊解法 – CubeMentor',
        'short': '魔術方塊、益智方塊一掃即解，3D 逐步教學，還有競速方塊計時器！',
        'full': """掃描方塊 → 以 3D 查看每一步轉動 → 幾秒內完成還原。

想學會三階魔術方塊（3×3）怎麼還原，或是想把打亂的方塊馬上復原？CubeMentor 用相機掃描你的方塊，算出解法，再用流暢的 3D 方塊和清楚的箭頭一步步帶你轉。支援二階到六階：2×2、3×3、4×4、5×5、6×6。

相機掃描方塊
• 把每一面對準螢幕上的格線，智慧顏色辨識直接在手機上讀出每一塊貼紙，光線不佳也能用
• 點一下貼紙即可修正，也可以在方塊展開圖上手動填色
• 開始之前自動檢查不可能出現的顏色組合
• 支援西方配色與日本配色

3D 分步方塊解法器
• 在 3D 方塊上一步步查看解法，箭頭準確標出要轉哪一層，並即時顯示步數
• 播放、暫停、倒退一步、調整速度，還能用手指旋轉方塊
• 引導模式用新手層先法（LBL），分 7 個清楚步驟還原三階方塊
• 快速模式幾秒內給出 20 步以內的三階解法，二階給出最短解
• 四階、五階、六階解法器採用降階法：中心、邊塊配對、再按三階還原，並處理奇偶校驗（parity）
• 每一步都用標準公式記號（R、U'、Rw、2R…）

30 堂課的魔術方塊學院
• 三階新手課程，每個步驟一堂課：白色十字、白色角塊、中層、黃色十字、黃色邊塊、黃色角塊和最後一轉
• 每堂課先在 3D 方塊上展示目標，講清楚怎麼拿方塊、公式為什麼有效，然後讓你動手練習
• 從入門公式到 OLL、PLL，每個公式都用淺白的話講解，再搭配「上、左、下、右」的轉動節奏，輕鬆記住
• 更多課程：二階、競速方法 CFOP（F2L、OLL、PLL），以及四階、五階、六階的中心、邊塊配對與奇偶校驗
• 依方塊階數記錄學習進度

3D 圖案庫
棋盤格、方塊中的方塊、超級翻轉等等：先看圖案在 3D 中一步步拼出來，再在自己的方塊上照著轉。也可以隨意玩 3D 方塊。

競速計時器與每日挑戰
• 15 秒觀察、+2 與 DNF、最佳成績，以及每種階數的 ao5 / ao12 / ao100 平均
• 每日挑戰：每天一個新打亂、要保持的連續天數，以及你當天的最佳成績

方塊秘密
收集關於世界紀錄、方塊機器人與方塊背後數學的驚人小知識。

離線、私密、不需帳號
• 不需註冊、不需登入、沒有訂閱
• 掃描、還原、課程、計時器和每日挑戰都不需要網路
• 相機畫面只在手機上分析，絕不上傳，學習進度也只儲存在你的裝置上

支援 29 種語言
繁體中文、簡體中文、英文、希伯來文、阿拉伯文、西班牙文、葡萄牙文（巴西與葡萄牙）、法文、德文、俄文、波蘭文、土耳其文、印尼文、菲律賓文、印地文、孟加拉文、日文、韓文、越南文、緬甸文、馬來文、泰文、寮文、烏克蘭文、白俄羅斯文、烏爾都文、烏茲別克文與韃靼文。

無論你是想還原人生第一顆三階方塊，還是想把五階轉得更快，CubeMentor 都是你口袋裡的方塊教練。

立即下載 CubeMentor，拿起你的魔術方塊，今天就把它還原：你的第一次還原只需幾分鐘！""",
    },
    {
        'play': 'vi', 'app': 'vi', 'name': 'Vietnamese',
        'title': 'Giải Khối 3x3 – CubeMentor',
        'short': 'Giải khối ma thuật, khối xếp hình: quét, giải bằng 3D. Có đồng hồ speed cube!',
        'full': """Quét khối của bạn → xem từng bước xoay bằng 3D → giải xong trong vài giây.

Bí với khối lập phương bị xáo trộn? Hướng camera vào và CubeMentor sẽ chỉ cho bạn cách giải, từng bước xoay một.

QUÉT NGAY BẰNG CAMERA
Đưa từng mặt vào lưới quét. Nhận diện màu thông minh hoạt động dưới ánh sáng thực, chạm vào ô bất kỳ để sửa.

GIẢI TỪ 2x2 ĐẾN 6x6
Lời giải ngắn nhất có thể cho 2x2, lời giải 3x3 không quá 20 bước chỉ trong vài giây, và phương pháp rút gọn cho các khối lớn 4x4, 5x5 và 6x6.

HƯỚNG DẪN 3D TỪNG BƯỚC
Theo dõi mọi bước xoay trên khối 3D mượt mà với mũi tên, phát/tạm dừng, chỉnh tốc độ và tô sáng các mảnh. Chọn cách giải từng tầng cho người mới hoặc lời giải nhanh nhất.

HỌC VIỆN KHỐI LẬP PHƯƠNG
Tự giải được: bài học tương tác ngắn từ dấu cộng trắng đến tầng cuối, rồi kỹ thuật nâng cao và lỗi chẵn lẻ của khối lớn. Mọi công thức, đến cả OLL và PLL, đều được giải thích bằng lời dễ hiểu, kèm nhịp xoay (lên, trái, xuống, phải) giúp bạn dễ nhớ.

THỬ THÁCH HẰNG NGÀY
Mỗi ngày một bài xáo mới, giống nhau cho mọi người, chuỗi ngày cần giữ và thời gian tốt nhất trong ngày được lưu trên thiết bị.

ĐỒNG HỒ BẤM GIỜ
Thời gian quan sát, +2/DNF, kỷ lục và trung bình ao5 / ao12 / ao100 cho mọi kích cỡ.

THƯ VIỆN HOA VĂN
Bàn cờ, khối trong khối và nhiều mẫu khác trên khối 3D.

29 NGÔN NGỮ, GIẢI NGOẠI TUYẾN
Không tài khoản, không đăng ký, không cần internet để quét và giải. Hỗ trợ phối màu phương Tây và Nhật Bản.

Tải CubeMentor ngay, cầm khối lập phương lên và giải nó ngay hôm nay: khối lập phương đầu tiên bạn giải xong chỉ còn cách vài phút!""",
    },
    {
        'play': 'my-MM', 'app': 'my', 'name': 'Burmese',
        'title': 'ကုဗ ဖြေရှင်းသူ – CubeMentor',
        'short': 'မှော်ကုဗ၊ ပဟေဠိကုဗကို စကင်ဖတ်ပြီး 3D ဖြင့်ဖြေပါ။ speed cube အချိန်မှတ်စက်!',
        'full': """သင့်ကုဗကို စကင်ဖတ်ပါ → လှည့်ကွက်တိုင်းကို 3D ဖြင့်ကြည့်ပါ → စက္ကန့်ပိုင်းအတွင်း ပြီးပါပြီ။

ရောထွေးနေသော ကုဗကို မဖြေနိုင်ဖြစ်နေပါသလား။ ကင်မရာကို ချိန်လိုက်ရုံဖြင့် CubeMentor က လှည့်ကွက်တစ်ခုချင်း ဖြေရှင်းနည်းကို ပြပေးပါမည်။

ကင်မရာဖြင့် ချက်ချင်း စကင်ဖတ်ခြင်း
မျက်နှာပြင်တစ်ခုချင်းကို စကင်ကွက်ရှေ့တွင် ပြပါ။ စမတ်ကျသော အရောင်ခွဲခြားမှုသည် တကယ့်အလင်းရောင်တွင် အလုပ်လုပ်ပြီး စတစ်ကာမည်သည့်တစ်ခုကိုမဆို နှိပ်၍ ပြင်နိုင်သည်။

2x2 မှ 6x6 အထိ ဖြေရှင်း
2x2 အတွက် အတိုဆုံးဖြစ်နိုင်သော အဖြေ၊ 3x3 အတွက် စက္ကန့်ပိုင်းအတွင်း လှည့်ကွက် 20 သို့မဟုတ် ယင်းထက်နည်းသော အဖြေ၊ ကုဗကြီး 4x4၊ 5x5၊ 6x6 အတွက် ရီဒက်ရှင်း နည်းလမ်း။

3D အဆင့်လိုက် လမ်းညွှန်
မြားများ၊ ဖွင့်/ခေတ္တရပ်၊ အမြန်နှုန်း ထိန်းချုပ်မှုနှင့် အလင်းပြထားသော အစိတ်အပိုင်းများပါသည့် 3D ကုဗပေါ်တွင် လှည့်ကွက်တိုင်းကို လိုက်ကြည့်ပါ။ အစပြုသူ အလွှာလိုက်နည်း သို့မဟုတ် အမြန်ဆုံးအဖြေကို ရွေးပါ။

ကုဗ အကယ်ဒမီ
ကိုယ်တိုင် ဖြေတတ်အောင် သင်ယူပါ- အဖြူကြက်ခြေခတ်မှ နောက်ဆုံးအလွှာအထိ တိုတောင်းသော အပြန်အလှန် သင်ခန်းစာများ၊ ထို့နောက် အဆင့်မြင့် နည်းလမ်းများ။ OLL နှင့် PLL အထိ အယ်လဂိုရီသမ်တိုင်းကို ရိုးရှင်းသော စကားလုံးများဖြင့် ရှင်းပြထားပြီး (အပေါ်၊ ဘယ်၊ အောက်၊ ညာ) လှည့်ကွက် စည်းချက်က မှတ်မိလွယ်စေသည်။

နေ့စဉ် စိန်ခေါ်မှု
နေ့တိုင်း လူတိုင်းအတွက် တူညီသော စကရမ်ဘယ်အသစ်၊ ဆက်တိုက်ရက်မှတ်တမ်းနှင့် ယနေ့ သင့်အကောင်းဆုံးအချိန်ကို စက်ထဲတွင် သိမ်းဆည်းထားသည်။

အမြန်နှုန်း တိုင်မာ
စစ်ဆေးချိန်၊ +2/DNF၊ အကောင်းဆုံးအချိန်နှင့် အရွယ်အစားတိုင်းအတွက် ao5 / ao12 / ao100 ပျမ်းမျှ။

ပုံစံ စာကြည့်တိုက်
စစ်တုရင်ကွက်၊ ကုဗထဲက ကုဗ စသည်တို့ကို 3D ကုဗပေါ်တွင်။

ဘာသာစကား 29 မျိုး၊ အော့ဖ်လိုင်းဖြင့် ဖြေရှင်း
အကောင့်မလို၊ စာရင်းသွင်းရန်မလို၊ စကင်ဖတ်ရန်နှင့် ဖြေရှင်းရန် အင်တာနက် မလိုပါ။

CubeMentor ကို ယခုပဲ ဒေါင်းလုဒ်လုပ်ပြီး သင့်ကုဗကို ကိုင်ကာ ဒီနေ့ပဲ ဖြေရှင်းလိုက်ပါ- သင်၏ ပထမဆုံး ဖြေရှင်းပြီးသော ကုဗသည် မိနစ်အနည်းငယ်သာ လိုပါတော့သည်!""",
    },
    {
        'play': 'bn-BD', 'app': 'bn', 'name': 'Bengali',
        'title': 'কিউব সলভার 3x3 – CubeMentor',
        'short': 'ম্যাজিক কিউব ও পাজল কিউব: স্ক্যান করুন, 3D-তে সমাধান করুন। স্পিড কিউব টাইমার!',
        'full': """আপনার কিউব স্ক্যান করুন → প্রতিটি চাল 3D-তে দেখুন → কয়েক সেকেন্ডে সমাধান।

এলোমেলো কিউবে আটকে গেছেন? ক্যামেরা তাক করুন, CubeMentor প্রতিটি ঘোরানোর সাথে ঠিক কীভাবে সমাধান করবেন তা দেখাবে।

তাৎক্ষণিক ক্যামেরা স্ক্যান
প্রতিটি দিক স্ক্যান গ্রিডের সামনে ধরুন। স্মার্ট রং শনাক্তকরণ বাস্তব আলোতেও কাজ করে, আর যেকোনো স্টিকার ট্যাপ করে ঠিক করা যায়।

2x2 থেকে 6x6 সমাধান
2x2-এর জন্য সবচেয়ে ছোট সম্ভাব্য সমাধান, কয়েক সেকেন্ডে 3x3-এর 20 বা তার কম চালের সমাধান, আর বড় 4x4, 5x5 ও 6x6 কিউবের জন্য রিডাকশন পদ্ধতি।

3D ধাপে ধাপে গাইড
তীর, প্লে/পজ, গতি নিয়ন্ত্রণ ও হাইলাইট করা অংশসহ মসৃণ 3D কিউবে প্রতিটি চাল অনুসরণ করুন। নতুনদের স্তরভিত্তিক পদ্ধতি বা দ্রুততম সমাধান বেছে নিন।

কিউব একাডেমি
নিজে সমাধান করতে শিখুন: সাদা ক্রস থেকে শেষ স্তর পর্যন্ত ছোট ইন্টারঅ্যাক্টিভ পাঠ, তারপর উন্নত কৌশল ও বড় কিউবের প্যারিটি। OLL ও PLL পর্যন্ত প্রতিটি অ্যালগরিদম সহজ ভাষায় বোঝানো হয়েছে, সঙ্গে চালের ছন্দ (উপরে, বাঁয়ে, নিচে, ডানে) যা মনে রাখতে সাহায্য করে।

দৈনিক চ্যালেঞ্জ
প্রতিদিন সবার জন্য একই নতুন স্ক্র্যাম্বল, ধরে রাখার মতো স্ট্রিক এবং আজকের আপনার সেরা সময় ডিভাইসে সংরক্ষিত।

স্পিড টাইমার
ইন্সপেকশন, +2/DNF, সেরা সময় এবং প্রতিটি সাইজের ao5 / ao12 / ao100 গড়।

প্যাটার্ন লাইব্রেরি
চেকারবোর্ড, কিউবের ভেতর কিউব ও আরও অনেক কিছু 3D কিউবে।

29টি ভাষা, অফলাইনে সমাধান
কোনো অ্যাকাউন্ট নেই, সাইন-আপ নেই, স্ক্যান ও সমাধানে ইন্টারনেট লাগে না। পশ্চিমা ও জাপানি রঙের বিন্যাস সমর্থিত।

এখনই CubeMentor ডাউনলোড করুন, আপনার কিউবটি হাতে নিন আর আজই সমাধান করুন: আপনার প্রথম সমাধান করা কিউব মাত্র কয়েক মিনিট দূরে!""",
    },
    {
        'play': '(not offered by Play)', 'app': 'tt', 'name': 'Tatar',
        'title': 'Кубик җыю – CubeMentor',
        'short': 'Тылсымлы куб һәм башваткыч куб: сканерла, 3D-да җый. Спидкуб таймеры!',
        'full': """Кубыгызны сканерлагыз → һәр борылышны 3D-да карагыз → берничә секундта җыелган.

Буталган кубикта тукталып калдыгызмы? Камераны юнәлтегез, CubeMentor аны ничек җыярга икәнен әйләнеш саен күрсәтәчәк.

КАМЕРА БЕЛӘН ТИЗ СКАНЕРЛАУ
Һәр якны сканер челтәре алдына куегыз. Акыллы төс тану чын яктыртуда да эшли, теләсә кайсы стикерга басып төзәтә аласыз.

2×2 ДӘН 6×6 ГА КАДӘР
2×2 өчен мөмкин булган иң кыска чишелеш, 3×3 өчен берничә секундта 20 яки азрак хәрәкәтле чишелеш, зур 4×4, 5×5 һәм 6×6 кубиклар өчен редукция ысулы.

АДЫМЛАП 3D-КҮРСӘТМӘ
Укларлы, туктатып-уйната торган, тизлекне көйли торган һәм өлешләрне яктырта торган шома 3D-кубикта һәр хәрәкәтне күзәтегез. Башлап җибәрүчеләр өчен катлам-катлам ысулын яки иң тиз чишелешне сайлагыз.

КУБИК АКАДЕМИЯСЕ
Үзегез җыярга өйрәнегез: ак хачтан соңгы катламга кадәр кыска интерактив дәресләр, аннары катлаулы алымнар һәм зур кубикларның паритеты. OLL һәм PLL га кадәр һәр алгоритм гади сүзләр белән аңлатыла, ә хәрәкәтләр ритмы (өскә, сулга, аска, уңга) аны истә калдырырга ярдәм итә.

КӨНЛЕК СЫНАУ
Көн саен барысы өчен дә бер үк яңа буталыш, саклыйсы серия һәм көннең иң яхшы вакытыгыз җайланмада саклана.

ТАЙМЕР
Инспекция, +2/DNF, иң яхшы вакыт һәм һәр зурлык өчен ao5 / ao12 / ao100 уртачалары.

ҮРНӘКЛӘР КИТАПХАНӘСЕ
Шахмат тактасы, кубик эчендә кубик һәм башкалар 3D-кубикта.

29 ТЕЛ, ОФЛАЙН ЧИШЕЛЕШ
Аккаунт та, теркәлү дә кирәкми, сканерлау һәм җыю өчен интернет кирәкми. Көнбатыш һәм япон төс схемалары.

CubeMentor’ны хәзер үк йөкләгез, кубигыгызны алыгыз һәм аны бүген үк җыегыз: беренче җыелган кубигыгызга бары берничә минут кына калды!""",
    },
    {
        'play': 'ms-MY', 'app': 'ms', 'name': 'Malay',
        'title': 'Penyelesai Kiub 3x3–CubeMentor',
        'short': 'Kiub ajaib & kiub puzzle: imbas, selesaikan dalam 3D. Ada pemasa speed cube!',
        'full': """Imbas kiub anda → lihat setiap pusingan dalam 3D → selesai dalam beberapa saat.

Tersekat dengan kiub yang dikacau? Halakan kamera dan CubeMentor menunjukkan cara menyelesaikan kiub 3x3, pusingan demi pusingan.

IMBASAN KAMERA YANG PANTAS
Tunjukkan setiap muka pada grid di skrin. Pengesanan warna pintar berfungsi dalam cahaya sebenar, dan anda boleh ketik mana-mana pelekat untuk membetulkannya.

DARI 2x2 HINGGA 6x6
Penyelesaian terpendek yang mungkin untuk 2x2, penyelesaian 3x3 dalam 20 gerakan atau kurang dalam beberapa saat, dan kaedah reduksi untuk kiub besar 4x4, 5x5 dan 6x6.

PANDUAN 3D LANGKAH DEMI LANGKAH
Ikuti setiap gerakan pada kiub 3D yang lancar dengan anak panah, main dan jeda, kelajuan boleh laras dan kepingan yang diserlahkan. Pilih kaedah pemula lapisan demi lapisan atau penyelesaian terpantas.

AKADEMI KIUB: 30 PELAJARAN
Belajar menyelesaikannya sendiri: pelajaran interaktif yang pendek dari salib putih hingga lapisan terakhir, kemudian kaedah pantas CFOP dan pariti kiub besar. Setiap algoritma, hingga OLL dan PLL, diterangkan dengan kata-kata mudah, dan rentak gerakan (atas, kiri, bawah, kanan) membantu anda mengingatinya.

CABARAN HARIAN
Kacauan baharu setiap hari, rentetan untuk dikekalkan dan masa terbaik anda hari itu, semuanya disimpan pada peranti.

PEMASA SPEEDCUBE
Masa pemeriksaan, +2/DNF, masa terbaik dan purata ao5 / ao12 / ao100 bagi setiap saiz.

KOLEKSI CORAK DAN RAHSIA KIUB
Papan dam, kiub dalam kiub dan banyak lagi pada kiub 3D, serta fakta mengejutkan tentang rekod dunia, robot kiub dan matematik di sebaliknya.

29 BAHASA, PENYELESAIAN LUAR TALIAN
Tiada akaun, tiada pendaftaran, dan internet tidak diperlukan untuk mengimbas dan menyelesaikan kiub. Skema warna Barat dan Jepun.

Muat turun CubeMentor sekarang, capai kiub anda dan selesaikannya hari ini: kiub pertama anda yang siap hanya beberapa minit lagi!""",
    },
    {
        'play': 'th', 'app': 'th', 'name': 'Thai',
        'title': 'แก้คิวบ์ 3x3 – CubeMentor',
        'short': 'แก้ลูกบาศก์มหัศจรรย์และคิวบ์ปริศนา สแกนแล้วแก้แบบ 3D มีนาฬิกาสปีดคิวบ์!',
        'full': """สแกนคิวบ์ → ดูทุกการหมุนแบบ 3D → แก้เสร็จในไม่กี่วินาที

ติดอยู่กับคิวบ์ที่สลับแล้วใช่ไหม แค่เล็งกล้อง CubeMentor จะสอนวิธีแก้คิวบ์ 3x3 ให้ทีละท่า

สแกนด้วยกล้องอย่างรวดเร็ว
หันแต่ละด้านเข้าหาตารางบนหน้าจอ ระบบตรวจจับสีอัจฉริยะใช้ได้ในแสงจริง และแตะสติกเกอร์อันไหนก็ได้เพื่อแก้สี

ตั้งแต่ 2x2 ถึง 6x6
วิธีแก้ที่สั้นที่สุดเท่าที่เป็นไปได้สำหรับ 2x2 วิธีแก้ 3x3 ใน 20 ท่าหรือน้อยกว่าภายในไม่กี่วินาที และวิธีรีดักชันสำหรับคิวบ์ใหญ่ 4x4, 5x5 และ 6x6

คำแนะนำ 3D ทีละขั้น
ดูทุกท่าบนคิวบ์ 3D ที่ลื่นไหล มีลูกศร ปุ่มเล่นและหยุด ปรับความเร็วได้ และเน้นชิ้นส่วนให้เห็นชัด เลือกวิธีมือใหม่ทีละชั้นหรือวิธีแก้ที่เร็วที่สุดก็ได้

อะคาเดมีคิวบ์ 30 บทเรียน
เรียนแก้ด้วยตัวเอง กับบทเรียนสั้นๆ แบบโต้ตอบ ตั้งแต่กากบาทขาวจนถึงชั้นสุดท้าย ต่อด้วยวิธีแก้เร็ว CFOP และแพริตีของคิวบ์ใหญ่ ทุกสูตรไปจนถึง OLL และ PLL อธิบายด้วยคำง่ายๆ พร้อมจังหวะท่าหมุน (ขึ้น ซ้าย ลง ขวา) ที่ช่วยให้จำได้

ความท้าทายประจำวัน
โจทย์สลับใหม่ทุกวัน สถิติต่อเนื่องที่ต้องรักษา และเวลาที่ดีที่สุดของวัน เก็บไว้ในเครื่องของคุณ

นาฬิกาจับเวลาสปีดคิวบ์
เวลาสำรวจ, +2/DNF, เวลาที่ดีที่สุด และค่าเฉลี่ย ao5 / ao12 / ao100 สำหรับทุกขนาด

คลังลวดลายและความลับของคิวบ์
ตาหมากรุก คิวบ์ในคิวบ์ และลายอื่นๆ บนคิวบ์ 3D พร้อมเรื่องน่าทึ่งเกี่ยวกับสถิติโลก หุ่นยนต์แก้คิวบ์ และคณิตศาสตร์เบื้องหลัง

29 ภาษา แก้ได้แบบออฟไลน์
ไม่ต้องมีบัญชี ไม่ต้องสมัคร สแกนและแก้ได้โดยไม่ต้องใช้อินเทอร์เน็ต รองรับแผนผังสีแบบตะวันตกและญี่ปุ่น

ดาวน์โหลด CubeMentor เลย หยิบคิวบ์ขึ้นมาแล้วแก้ให้ได้ตั้งแต่วันนี้ อีกไม่กี่นาทีคุณก็จะแก้คิวบ์ลูกแรกสำเร็จ!""",
    },
    {
        'play': 'lo-LA', 'app': 'lo', 'name': 'Lao',
        'title': 'ແກ້ລູກບາດ 3x3 – CubeMentor',
        'short': 'ແກ້ລູກບາດວິເສດ ແລະ ລູກບາດປິດສະໜາ: ສະແກນ ແກ້ແບບ 3D. ມີໂມງ speed cube!',
        'full': """ສະແກນລູກບາດ → ເບິ່ງທຸກການໝຸນແບບ 3D → ແກ້ແລ້ວໃນບໍ່ເທົ່າໃດວິນາທີ.

ຄາຢູ່ກັບລູກບາດທີ່ສະຫຼັບແລ້ວບໍ? ພຽງເລັງກ້ອງ CubeMentor ຈະສອນວິທີແກ້ລູກບາດ 3x3 ໃຫ້ເທື່ອລະທ່າ.

ສະແກນດ້ວຍກ້ອງຢ່າງວ່ອງໄວ
ຫັນແຕ່ລະດ້ານເຂົ້າຫາຕາຕະລາງໃນໜ້າຈໍ. ລະບົບກວດຈັບສີອັດສະລິຍະໃຊ້ໄດ້ໃນແສງຈິງ ແລະ ແຕະສະຕິກເກີໃດກໍໄດ້ເພື່ອແກ້ສີ.

ຕັ້ງແຕ່ 2x2 ຫາ 6x6
ວິທີແກ້ທີ່ສັ້ນທີ່ສຸດເທົ່າທີ່ເປັນໄປໄດ້ສຳລັບ 2x2, ວິທີແກ້ 3x3 ໃນ 20 ທ່າ ຫຼື ໜ້ອຍກວ່າພາຍໃນບໍ່ເທົ່າໃດວິນາທີ ແລະ ວິທີຫຼຸດຮູບສຳລັບລູກບາດໃຫຍ່ 4x4, 5x5 ແລະ 6x6.

ຄຳແນະນຳ 3D ເທື່ອລະຂັ້ນ
ເບິ່ງທຸກທ່າເທິງລູກບາດ 3D ທີ່ລື່ນໄຫຼ ມີລູກສອນ, ປຸ່ມຫຼິ້ນ ແລະ ຢຸດ, ປັບຄວາມໄວໄດ້ ແລະ ເນັ້ນຊິ້ນສ່ວນໃຫ້ເຫັນຊັດ. ເລືອກວິທີມືໃໝ່ເທື່ອລະຊັ້ນ ຫຼື ວິທີແກ້ທີ່ໄວທີ່ສຸດກໍໄດ້.

ອະຄາເດມີລູກບາດ: 30 ບົດຮຽນ
ຮຽນແກ້ດ້ວຍຕົນເອງ: ບົດຮຽນສັ້ນໆແບບໂຕ້ຕອບ ຕັ້ງແຕ່ກາກະບາດຂາວຈົນຮອດຊັ້ນສຸດທ້າຍ ຕໍ່ດ້ວຍວິທີແກ້ໄວ CFOP ແລະ ແພຣິຕີຂອງລູກບາດໃຫຍ່. ທຸກສູດຈົນຮອດ OLL ແລະ PLL ອະທິບາຍດ້ວຍຄຳງ່າຍໆ ພ້ອມຈັງຫວະທ່າໝຸນ (ຂຶ້ນ, ຊ້າຍ, ລົງ, ຂວາ) ທີ່ຊ່ວຍໃຫ້ຈື່ໄດ້.

ສິ່ງທ້າທາຍປະຈຳວັນ
ໂຈດສະຫຼັບໃໝ່ທຸກມື້, ສະຖິຕິຕໍ່ເນື່ອງທີ່ຕ້ອງຮັກສາ ແລະ ເວລາທີ່ດີທີ່ສຸດຂອງມື້ ເກັບໄວ້ໃນອຸປະກອນຂອງທ່ານ.

ໂມງຈັບເວລາ SPEED CUBE
ເວລາກວດເບິ່ງ, +2/DNF, ເວລາທີ່ດີທີ່ສຸດ ແລະ ຄ່າສະເລ່ຍ ao5 / ao12 / ao100 ສຳລັບທຸກຂະໜາດ.

ຄັງລວດລາຍ ແລະ ຄວາມລັບຂອງລູກບາດ
ຕາໝາກຮຸກ, ລູກບາດໃນລູກບາດ ແລະ ລາຍອື່ນໆເທິງລູກບາດ 3D ພ້ອມເລື່ອງໜ້າທຶ່ງກ່ຽວກັບສະຖິຕິໂລກ, ຫຸ່ນຍົນແກ້ລູກບາດ ແລະ ຄະນິດສາດເບື້ອງຫຼັງ.

29 ພາສາ, ແກ້ໄດ້ແບບອອບລາຍ
ບໍ່ຕ້ອງມີບັນຊີ, ບໍ່ຕ້ອງລົງທະບຽນ, ສະແກນ ແລະ ແກ້ໄດ້ໂດຍບໍ່ຕ້ອງໃຊ້ອິນເຕີເນັດ. ຮອງຮັບແຜນຜັງສີແບບຕາເວັນຕົກ ແລະ ຍີ່ປຸ່ນ.

ດາວໂຫຼດ CubeMentor ດຽວນີ້, ຈັບລູກບາດຂຶ້ນມາ ແລ້ວແກ້ໃຫ້ໄດ້ມື້ນີ້ເລີຍ: ອີກບໍ່ເທົ່າໃດນາທີທ່ານກໍຈະແກ້ລູກບາດໜ່ວຍທຳອິດສຳເລັດ!""",
    },
    {
        'play': 'uk', 'app': 'uk', 'name': 'Ukrainian',
        'title': 'Збірка кубика 3x3 – CubeMentor',
        'short': 'Магічний кубик і кубик-головоломка: скануй і збирай у 3D. Таймер спідкуба!',
        'full': """Відскануйте кубик → дивіться кожен поворот у 3D → зібрано за секунди.

Застрягли з перемішаним кубиком? Наведіть камеру, і CubeMentor покаже, як зібрати кубик 3x3, поворот за поворотом.

ШВИДКЕ СКАНУВАННЯ КАМЕРОЮ
Покажіть кожну грань сітці на екрані. Розумне розпізнавання кольорів працює за справжнього освітлення, а будь-яку наліпку можна виправити дотиком.

ВІД 2x2 ДО 6x6
Найкоротший можливий розв’язок для 2x2, розв’язок 3x3 щонайбільше на 20 ходів за лічені секунди та метод редукції для великих кубиків 4x4, 5x5 і 6x6.

ПОКРОКОВИЙ 3D-ПОМІЧНИК
Стежте за кожним ходом на плавному 3D-кубику зі стрілками, паузою, регулюванням швидкості та підсвіченими деталями. Обирайте метод для початківців шар за шаром або найшвидший розв’язок.

АКАДЕМІЯ КУБИКА: 30 УРОКІВ
Навчіться збирати самостійно: короткі інтерактивні уроки від білого хреста до останнього шару, а далі швидкісний метод CFOP і паритет великих кубиків. Кожен алгоритм аж до OLL і PLL пояснено простими словами, а ритм ходів (вгору, вліво, вниз, вправо) допомагає його запам’ятати.

ВИКЛИК ДНЯ
Новий скрамбл щодня, серія днів, яку варто берегти, і ваш найкращий час дня. Усе зберігається на пристрої.

ТАЙМЕР ДЛЯ СПІДКУБІНГУ
Огляд, +2/DNF, найкращий час і середні ao5 / ao12 / ao100 для кожного розміру.

БІБЛІОТЕКА ВІЗЕРУНКІВ І СЕКРЕТИ КУБИКА
Шахівниця, кубик у кубику та інші візерунки на 3D-кубику, а ще дивовижні факти про світові рекорди, роботів-складачів і математику головоломки.

29 МОВ, ЗБИРАННЯ БЕЗ ІНТЕРНЕТУ
Без акаунта, без реєстрації, інтернет для сканування і збирання не потрібен. Західна та японська схеми кольорів.

Завантажте CubeMentor просто зараз, візьміть кубик і зберіть його вже сьогодні: до вашого першого зібраного кубика лишилося кілька хвилин!""",
    },
    {
        'play': 'be', 'app': 'be', 'name': 'Belarusian',
        'title': 'Зборка кубіка 3x3 – CubeMentor',
        'short': 'Магічны кубік і кубік-галаваломка: скануй і збірай у 3D. Таймер спідкуба!',
        'full': """Адскануйце кубік → глядзіце кожны паварот у 3D → сабраны за секунды.

Затрымаліся з перамяшаным кубікам? Навядзіце камеру, і CubeMentor пакажа, як сабраць кубік 3x3, паварот за паваротам.

ХУТКАЕ СКАНАВАННЕ КАМЕРАЙ
Пакажыце кожную грань сетцы на экране. Разумнае распазнаванне колераў працуе пры сапраўдным асвятленні, а любую наклейку можна выправіць дотыкам.

АД 2x2 ДА 6x6
Найкарацейшае магчымае рашэнне для 2x2, рашэнне 3x3 не больш чым на 20 хадоў за лічаныя секунды і метад рэдукцыі для вялікіх кубікаў 4x4, 5x5 і 6x6.

ПАКРОКАВЫ 3D-ПАМОЧНІК
Сачыце за кожным ходам на плаўным 3D-кубіку са стрэлкамі, паўзай, рэгуляваннем хуткасці і падсвечанымі дэталямі. Выбірайце метад для пачаткоўцаў слой за слоем або самае хуткае рашэнне.

АКАДЭМІЯ КУБІКА: 30 УРОКАЎ
Навучыцеся збіраць самастойна: кароткія інтэрактыўныя ўрокі ад белага крыжа да апошняга слоя, а далей хуткасны метад CFOP і парытэт вялікіх кубікаў. Кожны алгарытм аж да OLL і PLL растлумачаны простымі словамі, а рытм хадоў (уверх, улева, уніз, управа) дапамагае яго запомніць.

ВЫКЛІК ДНЯ
Новы скрамбл штодня, серыя дзён, якую варта берагчы, і ваш лепшы час дня. Усё захоўваецца на прыладзе.

ТАЙМЕР ДЛЯ СПІДКУБІНГУ
Агляд, +2/DNF, лепшы час і сярэднія ao5 / ao12 / ao100 для кожнага памеру.

БІБЛІЯТЭКА ЎЗОРАЎ І САКРЭТЫ КУБІКА
Шахматная дошка, кубік у кубіку і іншыя ўзоры на 3D-кубіку, а яшчэ дзіўныя факты пра сусветныя рэкорды, робатаў-зборшчыкаў і матэматыку галаваломкі.

29 МОЎ, ЗБОРКА БЕЗ ІНТЭРНЭТУ
Без акаўнта, без рэгістрацыі, інтэрнэт для сканавання і зборкі не патрэбны. Заходняя і японская схемы колераў.

Спампуйце CubeMentor проста цяпер, вазьміце кубік і збярыце яго ўжо сёння: да вашага першага сабранага кубіка засталося некалькі хвілін!""",
    },
    {
        'play': '(not offered by Play)', 'app': 'uz', 'name': 'Uzbek',
        'title': 'Kubik terish 3x3 – CubeMentor',
        'short': 'Sehrli kubik va boshqotirma kubik: skanerlang, 3D da tering. Spidkub taymeri!',
        'full': """Kubikni skanerlang → har bir burashni 3D da koʻring → bir necha soniyada terilgan.

Aralashgan kubikda toʻxtab qoldingizmi? Kamerani toʻgʻrilang, CubeMentor 3x3 kubikni qanday terishni burama-burama koʻrsatadi.

KAMERA BILAN TEZ SKANERLASH
Har bir tomonni ekrandagi toʻrga koʻrsating. Ranglarni aqlli aniqlash haqiqiy yorugʻlikda ishlaydi, istalgan stikerni esa bosib tuzatish mumkin.

2x2 DAN 6x6 GACHA
2x2 uchun eng qisqa yechim, 3x3 uchun bir necha soniyada 20 yurish yoki undan kam yechim va katta 4x4, 5x5 va 6x6 kubiklar uchun reduksiya usuli.

BOSQICHMA-BOSQICH 3D YOʻRIQNOMA
Har bir yurishni strelkali, pauzali, tezligi sozlanadigan va boʻlaklari ajratib koʻrsatiladigan silliq 3D kubikda kuzating. Boshlovchilar uchun qavatma-qavat usulni yoki eng tez yechimni tanlang.

KUBIK AKADEMIYASI: 30 TA DARS
Oʻzingiz terishni oʻrganing: oq xochdan oxirgi qavatgacha qisqa interaktiv darslar, keyin CFOP tezkor usuli va katta kubiklar pariteti. OLL va PLL gacha har bir algoritm sodda soʻzlar bilan tushuntirilgan, yurishlar ritmi (yuqoriga, chapga, pastga, oʻngga) esa uni eslab qolishga yordam beradi.

KUN SINOVI
Har kuni yangi skrambl, saqlab boriladigan seriya va kunning eng yaxshi vaqti qurilmangizda saqlanadi.

SPIDKUB TAYMERI
Koʻzdan kechirish, +2/DNF, eng yaxshi vaqt va har bir oʻlcham uchun ao5 / ao12 / ao100 oʻrtachalari.

NAQSHLAR VA KUBIK SIRLARI
Shaxmat taxtasi, kubik ichida kubik va boshqa naqshlar 3D kubikda, shuningdek, jahon rekordlari, robotlar va boshqotirma matematikasi haqida hayratli faktlar.

29 TIL, INTERNETSIZ TERISH
Hisob ham, roʻyxatdan oʻtish ham kerak emas, skanerlash va terish uchun internet shart emas. Gʻarbiy va yaponcha rang sxemalari.

CubeMentor ilovasini hoziroq yuklab oling, kubigingizni qoʻlga oling va bugunoq tering: birinchi terilgan kubigingizgacha bir necha daqiqa qoldi!""",
    },
    {
        'play': 'ur', 'app': 'ur', 'name': 'Urdu',
        'title': 'کیوب حل 3x3 – CubeMentor',
        'short': 'جادوئی کیوب اور پہیلی کیوب: اسکین کریں، 3D میں حل کریں۔ اسپیڈ کیوب ٹائمر!',
        'full': """اپنا کیوب اسکین کریں ← ہر گھماؤ 3D میں دیکھیں ← چند سیکنڈ میں حل۔

بکھرے ہوئے کیوب پر اٹک گئے؟ کیمرا سامنے کریں، CubeMentor گھماؤ بہ گھماؤ دکھائے گا کہ 3x3 کیوب کیسے حل ہوتا ہے۔

کیمرے سے تیز اسکین
ہر رخ کو اسکرین کے خانوں کے سامنے لائیں۔ رنگوں کی ذہین پہچان عام روشنی میں بھی کام کرتی ہے، اور کسی بھی اسٹیکر کو چھو کر درست کیا جا سکتا ہے۔

2x2 سے 6x6 تک
2x2 کے لیے سب سے چھوٹا ممکن حل، 3x3 کے لیے چند سیکنڈ میں 20 یا کم چالوں کا حل، اور بڑے کیوبز 4x4، 5x5 اور 6x6 کے لیے ریڈکشن طریقہ۔

قدم بہ قدم 3D رہنمائی
تیروں، پلے اور وقفے، رفتار کی تبدیلی اور نمایاں ٹکڑوں والے رواں 3D کیوب پر ہر چال دیکھیں۔ ابتدائی تہہ بہ تہہ طریقہ چنیں یا سب سے تیز حل۔

کیوب اکیڈمی: 30 سبق
خود حل کرنا سیکھیں: سفید کراس سے آخری تہہ تک مختصر انٹرایکٹو سبق، پھر تیز طریقہ CFOP اور بڑے کیوبز کی پیریٹی۔ OLL اور PLL تک ہر الگورتھم آسان لفظوں میں سمجھایا گیا ہے، اور چالوں کی تال (اوپر، بائیں، نیچے، دائیں) اسے یاد رکھنے میں مدد دیتی ہے۔

روزانہ چیلنج
ہر دن نیا اسکریمبل، برقرار رکھنے کے لیے دنوں کا سلسلہ اور دن کا آپ کا بہترین وقت، سب آپ کے فون میں محفوظ۔

اسپیڈ کیوب ٹائمر
معائنے کا وقت، ‎+2‎ اور DNF، بہترین وقت اور ہر سائز کے لیے ao5 / ao12 / ao100 اوسط۔

نمونے اور کیوب کے راز
شطرنج کی بساط، کیوب کے اندر کیوب اور مزید نمونے 3D کیوب پر، ساتھ ہی عالمی ریکارڈز، کیوب حل کرنے والے روبوٹس اور اس کے پیچھے کی ریاضی کے حیران کن حقائق۔

29 زبانیں، انٹرنیٹ کے بغیر حل
نہ اکاؤنٹ، نہ سائن اپ، اور اسکین اور حل کرنے کے لیے انٹرنیٹ کی ضرورت نہیں۔ مغربی اور جاپانی رنگوں کی ترتیب۔

ابھی CubeMentor ڈاؤن لوڈ کریں، اپنا کیوب اٹھائیں اور آج ہی حل کریں: آپ کا پہلا حل شدہ کیوب بس چند منٹ دور ہے!""",
    },
]
