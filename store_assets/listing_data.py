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
- Free with ads (a banner and, now and then, a short ad between lessons,
  patterns or solves); no ad-free-day claim; scanning, solving and
  lessons are never locked. The honest free / ads note closes every
  full description, which opens with the outcome line (scan -> 3D ->
  solved in seconds).
- Short descriptions carry the generic search phrases magic cube,
  puzzle cube and speed cube (translated), never a trademark.
- The daily challenge is personal: one shared scramble per day, a streak
  and the user's best time, all kept on the device (no leaderboard, no
  nicknames, no sign-in). Ads need a connection, so the copy says
  "offline-first" rather than "fully offline" for the app as a whole.
- 21 languages (22 app locales: Portuguese has Brazil and Portugal).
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
• Fast mode finds a short 3x3 solution in a split second, and the shortest possible solution for a 2x2
• 4x4 solver, 5x5 solver and 6x6 solver using the reduction method: centers, edge pairing, then the 3x3 stage, with parity fixes
• Standard notation (R, U', Rw, 2R...) for every turn

STEP-BY-STEP CUBE ACADEMY: 29 LESSONS
• Beginner 3x3 course, one lesson per step: white cross, white corners, middle layer, yellow cross, yellow edges, yellow corners and the final twist
• Each lesson shows the goal on a 3D cube, how to hold your cube and why every algorithm works, then lets you practice it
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

21 LANGUAGES
English, Hebrew, Arabic, Spanish, Portuguese (Brazil and Portugal), French, German, Russian, Polish, Turkish, Indonesian, Filipino, Hindi, Bengali, Japanese, Korean, Chinese (Simplified and Traditional), Vietnamese, Burmese and Tatar.

Whether you want to solve your very first 3x3 cube or speed up your 5x5, CubeMentor is the cube coach in your pocket.

CubeMentor is free with ads: a small banner and, now and then, a short ad between lessons, patterns or solves. Scanning, solving and lessons are never locked.""",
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
• מצב מהיר מוצא פתרון קצר ל־3x3 בשבריר שנייה, ואת הפתרון הקצר ביותר האפשרי ל־2x2
• פותר 4x4, פותר 5x5 ופותר 6x6 בשיטת הרדוקציה: מרכזים, חיבור צלעות ואז שלב ה־3x3, כולל תיקוני פריטי
• כתיב סטנדרטי (R, U', Rw, 2R...) לכל סיבוב

אקדמיית קובייה צעד אחר צעד: 29 שיעורים
• קורס מתחילים ל־3x3, שיעור לכל שלב: צלב לבן, פינות לבנות, שכבה אמצעית, צלב צהוב, צלעות צהובות, פינות צהובות והסיבוב האחרון
• כל שיעור מציג את המטרה על קובייה תלת־ממדית, איך להחזיק את הקובייה ולמה כל אלגוריתם עובד, ואז נותן לתרגל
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

21 שפות
עברית, אנגלית, ערבית, ספרדית, פורטוגזית (ברזיל ופורטוגל), צרפתית, גרמנית, רוסית, פולנית, טורקית, אינדונזית, פיליפינית, הינדי, בנגלית, יפנית, קוריאנית, סינית (מפושטת ומסורתית), וייטנאמית, בורמזית וטטרית.

בין אם אתם רוצים לפתור את קוביית ה־3x3 הראשונה שלכם ובין אם להאיץ את ה־5x5, CubeMentor היא מאמנת הקובייה שבכיס שלכם.

CubeMentor חינמית עם פרסומות: באנר קטן ומדי פעם פרסומת קצרה בין שיעורים, דוגמאות או פתרונות. סריקה, פתרון ושיעורים אף פעם לא נעולים.""",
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
• El modo rápido encuentra una solución corta para el 3x3 en una fracción de segundo, y la solución más corta posible para el 2x2
• Solucionador de 4x4, 5x5 y 6x6 con el método de reducción: centros, emparejar aristas y la etapa 3x3, con corrección de paridad
• Notación estándar (R, U', Rw, 2R...) en cada giro

ACADEMIA DEL CUBO PASO A PASO: 29 LECCIONES
• Curso principiante de 3x3, una lección por paso: cruz blanca, esquinas blancas, capa media, cruz amarilla, aristas amarillas, esquinas amarillas y el giro final
• Cada lección muestra el objetivo en un cubo 3D, cómo sujetar el cubo y por qué funciona cada algoritmo, y luego te deja practicarlo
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

21 IDIOMAS
Español, inglés, hebreo, árabe, portugués (Brasil y Portugal), francés, alemán, ruso, polaco, turco, indonesio, filipino, hindi, bengalí, japonés, coreano, chino (simplificado y tradicional), vietnamita, birmano y tártaro.

Tanto si quieres resolver tu primer cubo 3x3 como si buscas bajar tu tiempo en el 5x5, CubeMentor es el entrenador de cubos que llevas en el bolsillo.

CubeMentor es gratis con anuncios: un pequeño banner y, de vez en cuando, un anuncio breve entre lecciones, patrones o resoluciones. Escanear, resolver y aprender nunca se bloquea.""",
    },
    {
        'play': 'pt-PT', 'app': 'pt', 'name': 'Portuguese (Portugal)',
        'title': 'CubeMentor: Resolver o cubo',
        'short': 'Cubo mágico e cubo puzzle: digitaliza, resolve em 3D e aprende. Speed cube!',
        'full': """Digitaliza o teu cubo → vê cada rotação em 3D → resolvido em segundos.

Ficaste preso num cubo baralhado? Aponta a câmara e o CubeMentor mostra-te exatamente como o resolver, rotação a rotação.

DIGITALIZAÇÃO INSTANTÂNEA
Mostra cada face à grelha de leitura. A deteção inteligente de cores funciona com luz real e podes tocar em qualquer autocolante para o corrigir.

RESOLVE DO 2x2 AO 6x6
Soluções em frações de segundo para 2x2 e 3x3, e o método de redução para os cubos grandes 4x4, 5x5 e 6x6.

GUIA 3D PASSO A PASSO
Segue cada movimento num cubo 3D fluido com setas, reproduzir/pausa, controlo de velocidade e peças destacadas. Escolhe o método para principiantes camada a camada ou a solução mais rápida.

ACADEMIA DO CUBO
Aprende a resolver sozinho: lições interativas curtas da cruz branca à última camada, seguidas de truques avançados e paridade dos cubos grandes.

DESAFIO DIÁRIO
Uma nova mistura todos os dias, igual para todos, uma sequência para manter e o teu melhor tempo do dia guardado no dispositivo.

CRONÓMETRO
Inspeção, +2/DNF, melhor tempo e médias ao5 / ao12 / ao100 para cada tamanho.

BIBLIOTECA DE PADRÕES
Xadrez, cubo dentro do cubo e muito mais, no cubo 3D.

21 IDIOMAS, RESOLUÇÃO OFFLINE
Sem conta, sem registo e sem internet para digitalizar e resolver. Esquemas de cores ocidental e japonês.

O CubeMentor é gratuito com anúncios: um pequeno banner e, de vez em quando, um anúncio curto entre lições, padrões ou resoluções. A digitalização, a resolução e as lições nunca ficam bloqueadas.""",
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
• O modo rápido encontra uma solução curta para o 3x3 numa fração de segundo, e a solução mais curta possível para o 2x2
• Resolvedor de 4x4, 5x5 e 6x6 pelo método de redução: centros, pareamento de arestas e a etapa 3x3, com correção de paridade
• Notação padrão (R, U', Rw, 2R...) em cada giro

ACADEMIA DO CUBO PASSO A PASSO: 29 AULAS
• Curso iniciante de 3x3, uma aula por etapa: cruz branca, cantos brancos, camada do meio, cruz amarela, arestas amarelas, cantos amarelos e o giro final
• Cada aula mostra o objetivo num cubo 3D, como segurar o cubo e por que cada algoritmo funciona, e depois deixa você praticar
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

21 IDIOMAS
Português (Brasil e Portugal), inglês, espanhol, hebraico, árabe, francês, alemão, russo, polonês, turco, indonésio, filipino, hindi, bengali, japonês, coreano, chinês (simplificado e tradicional), vietnamita, birmanês e tártaro.

Seja para montar seu primeiro cubo 3x3 ou para baixar seu tempo no 5x5, o CubeMentor é o treinador de cubo no seu bolso.

O CubeMentor é gratuito com anúncios: um pequeno banner e, de vez em quando, um anúncio curto entre lições, padrões ou resoluções. Escanear, resolver e aprender nunca fica bloqueado.""",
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
• Mode cepat menemukan solusi singkat untuk 3x3 dalam sekejap, dan solusi terpendek yang mungkin untuk 2x2
• Pemecah 4x4, 5x5, dan 6x6 dengan metode reduksi: pusat, memasangkan tepi, lalu tahap 3x3, termasuk perbaikan paritas
• Notasi standar (R, U', Rw, 2R...) untuk setiap putaran

AKADEMI KUBUS LANGKAH DEMI LANGKAH: 29 PELAJARAN
• Kursus pemula 3x3, satu pelajaran per langkah: silang putih, sudut putih, lapisan tengah, silang kuning, tepi kuning, sudut kuning, dan putaran terakhir
• Setiap pelajaran menampilkan tujuannya di kubus 3D, cara memegang kubus, dan alasan setiap algoritma bekerja, lalu kamu bisa berlatih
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

21 BAHASA
Indonesia, Inggris, Ibrani, Arab, Spanyol, Portugis (Brasil dan Portugal), Prancis, Jerman, Rusia, Polandia, Turki, Filipino, Hindi, Bengali, Jepang, Korea, Mandarin (Sederhana dan Tradisional), Vietnam, Burma, dan Tatar.

Entah kamu ingin menyelesaikan kubus 3x3 pertamamu atau mempercepat waktu 5x5, CubeMentor adalah pelatih kubus di sakumu.

CubeMentor gratis dengan iklan: banner kecil dan sesekali iklan singkat di antara pelajaran, pola, atau penyelesaian. Memindai, menyelesaikan, dan pelajaran tidak pernah dikunci.""",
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
• फ़ास्ट मोड पल भर में 3x3 का छोटा हल ढूँढता है, और 2x2 का सबसे छोटा संभव हल
• 4x4, 5x5 और 6x6 सॉल्वर रिडक्शन विधि से: सेंटर, एज पेयरिंग, फिर 3x3 चरण, पैरिटी सुधार सहित
• हर घुमाव के लिए मानक नोटेशन (R, U', Rw, 2R...)

कदम-दर-कदम क्यूब अकादमी: 29 पाठ
• 3x3 शुरुआती कोर्स, हर चरण का एक पाठ: सफ़ेद क्रॉस, सफ़ेद कोने, बीच की परत, पीला क्रॉस, पीले किनारे, पीले कोने और आख़िरी घुमाव
• हर पाठ 3D क्यूब पर लक्ष्य, क्यूब पकड़ने का तरीका और हर एल्गोरिदम क्यों काम करता है, यह दिखाता है, फिर अभ्यास कराता है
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

21 भाषाएँ
हिन्दी, अंग्रेज़ी, बांग्ला, हिब्रू, अरबी, स्पेनिश, पुर्तगाली (ब्राज़ील और पुर्तगाल), फ़्रेंच, जर्मन, रूसी, पोलिश, तुर्की, इंडोनेशियाई, फ़िलिपिनो, जापानी, कोरियाई, चीनी (सरलीकृत और पारंपरिक), वियतनामी, बर्मी और तातार।

चाहे आप अपना पहला 3x3 क्यूब हल करना चाहते हों या 5x5 पर समय घटाना, CubeMentor आपकी जेब में आपका क्यूब कोच है।

CubeMentor विज्ञापनों के साथ मुफ़्त है: एक छोटा बैनर और कभी-कभी पाठों, पैटर्न या हल के बीच एक छोटा विज्ञापन। स्कैन करना, हल करना और पाठ कभी लॉक नहीं होते।""",
    },
    {
        'play': 'fil', 'app': 'fil', 'name': 'Filipino',
        'title': 'CubeMentor: Cube Solver',
        'short': 'Magic cube at puzzle cube solver: i-scan, lutasin sa 3D. May speed cube timer!',
        'full': """I-scan ang iyong cube → makita ang bawat ikot sa 3D → lutas sa ilang segundo.

Naiipit sa magulong cube? Itutok ang camera at ipapakita ng CubeMentor kung paano ito lutasin, isang ikot bawat hakbang.

MABILIS NA CAMERA SCAN
Itapat ang bawat mukha sa scan grid. Gumagana ang matalinong color detection kahit sa totoong ilaw, at puwede mong i-tap ang kahit anong sticker para itama.

LUTASIN ANG 2x2 HANGGANG 6x6
Mabilis na solusyon para sa 2x2 at 3x3 sa isang iglap, at reduction method para sa malalaking 4x4, 5x5 at 6x6.

3D NA GABAY, HAKBANG-HAKBANG
Sundan ang bawat galaw sa makinis na 3D cube na may mga arrow, play/pause, kontrol ng bilis at naka-highlight na piraso. Piliin ang beginner layer-by-layer o ang pinakamabilis na solusyon.

CUBE ACADEMY
Matutong lumutas nang mag-isa: maiikling interactive na aralin mula white cross hanggang huling layer, pagkatapos ay advanced na teknik at big-cube parity.

DAILY CHALLENGE
Bagong scramble araw-araw, pareho para sa lahat, streak na dapat panatilihin at ang pinakamabilis mong oras sa araw na naka-save sa device mo.

SPEED TIMER
Inspection, +2/DNF, best time at ao5 / ao12 / ao100 na average para sa bawat laki.

PATTERN LIBRARY
Checkerboard, cube-in-cube at iba pa, sa 3D cube.

21 WIKA, OFFLINE NA PAGLUTAS
Walang account, walang sign-up, walang internet na kailangan para mag-scan at lumutas. May Western at Japanese na color scheme.

Libre ang CubeMentor na may ads: isang maliit na banner at, paminsan-minsan, isang maikling ad sa pagitan ng mga aralin, pattern o paglutas. Hindi kailanman naka-lock ang pag-scan, paglutas at mga aralin.""",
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
• الوضع السريع يجد حلًا قصيرًا لمكعب 3x3 في جزء من الثانية، وأقصر حل ممكن لمكعب 2x2
• حلّال 4x4 و5x5 و6x6 بطريقة الاختزال: المراكز ثم تزويج الحواف ثم مرحلة 3x3، مع تصحيح التكافؤ (الباريتي)
• ترميز قياسي (R وU' وRw و2R...) لكل دورة

أكاديمية المكعب خطوة بخطوة: 29 درسًا
• دورة المبتدئين لمكعب 3x3، درس لكل خطوة: الصليب الأبيض، الزوايا البيضاء، الطبقة الوسطى، الصليب الأصفر، الحواف الصفراء، الزوايا الصفراء والدورة الأخيرة
• يعرض كل درس الهدف على مكعب ثلاثي الأبعاد، وكيف تمسك المكعب، ولماذا تعمل كل خوارزمية، ثم يتيح لك التدرّب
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

21 لغة
العربية، الإنجليزية، العبرية، الإسبانية، البرتغالية (البرازيل والبرتغال)، الفرنسية، الألمانية، الروسية، البولندية، التركية، الإندونيسية، الفلبينية، الهندية، البنغالية، اليابانية، الكورية، الصينية (المبسطة والتقليدية)، الفيتنامية، البورمية والتترية.

سواء أردت حل أول مكعب 3x3 أو تسريع زمنك على 5x5، فإن CubeMentor هو مدرّب المكعب في جيبك.

CubeMentor مجاني مع إعلانات: شريط إعلاني صغير، وإعلان قصير بين حين وآخر بين الدروس أو الأنماط أو الحلول. المسح والحل والدروس لا تُقفل أبدًا.""",
    },
    {
        'play': 'fr-FR', 'app': 'fr', 'name': 'French',
        'title': 'CubeMentor : Solveur de cube',
        'short': 'Cube magique, cube casse-tête : scannez, résolvez en 3D. Chrono speed cube !',
        'full': """Scannez votre cube → voyez chaque mouvement en 3D → résolu en quelques secondes.

Bloqué sur un cube mélangé ? Pointez la caméra et CubeMentor vous montre exactement comment le résoudre, mouvement par mouvement.

SCAN INSTANTANÉ À LA CAMÉRA
Présentez chaque face à la grille. La détection intelligente des couleurs fonctionne sous un vrai éclairage et vous pouvez toucher n'importe quel autocollant pour le corriger.

RÉSOUT DU 2x2 AU 6x6
Des solutions en une fraction de seconde pour le 2x2 et le 3x3, et la méthode de réduction pour les grands cubes 4x4, 5x5 et 6x6.

GUIDE 3D PAS À PAS
Suivez chaque mouvement sur un cube 3D fluide avec flèches, lecture/pause, réglage de la vitesse et pièces mises en évidence. Choisissez la méthode débutant couche par couche ou la solution la plus rapide.

ACADÉMIE DU CUBE
Apprenez à résoudre seul : de courtes leçons interactives de la croix blanche à la dernière couche, puis des techniques avancées et la parité des grands cubes.

DÉFI DU JOUR
Un nouveau mélange chaque jour, le même pour tous, une série à entretenir et votre meilleur temps du jour enregistré sur votre appareil.

CHRONOMÈTRE
Inspection, +2/DNF, meilleur temps et moyennes ao5 / ao12 / ao100 pour chaque taille.

BIBLIOTHÈQUE DE MOTIFS
Damier, cube dans le cube et bien d'autres, sur le cube 3D.

21 LANGUES, RÉSOLUTION HORS LIGNE
Aucun compte, aucune inscription, pas besoin d'internet pour scanner et résoudre. Schémas de couleurs occidental et japonais.

CubeMentor est gratuit avec publicités : une petite bannière et, de temps en temps, une courte publicité entre les leçons, les motifs ou les résolutions. Le scan, la résolution et les leçons ne sont jamais bloqués.""",
    },
    {
        'play': 'de-DE', 'app': 'de', 'name': 'German',
        'title': 'CubeMentor: Würfel-Löser',
        'short': 'Zauberwürfel & Puzzle-Würfel lösen: scannen, in 3D lösen. Speed-Cube-Timer!',
        'full': """Würfel scannen → jede Drehung in 3D sehen → in Sekunden gelöst.

Hängst du an einem verdrehten Würfel fest? Richte die Kamera darauf und CubeMentor zeigt dir genau, wie du ihn löst – Zug für Zug.

SOFORT-SCAN MIT DER KAMERA
Halte jede Seite vor das Scan-Raster. Die smarte Farberkennung funktioniert bei echtem Licht, und du kannst jeden Sticker antippen, um ihn zu korrigieren.

LÖST 2x2 BIS 6x6
Blitzschnelle Lösungen für 2x2 und 3x3 sowie die Reduktionsmethode für die großen Würfel 4x4, 5x5 und 6x6.

3D-ANLEITUNG SCHRITT FÜR SCHRITT
Verfolge jeden Zug auf einem flüssigen 3D-Würfel mit Pfeilen, Play/Pause, Tempo-Regler und hervorgehobenen Steinen. Wähle die Anfängermethode Schicht für Schicht oder die schnellste Lösung.

WÜRFEL-AKADEMIE
Lerne, selbst zu lösen: kurze interaktive Lektionen vom weißen Kreuz bis zur letzten Ebene, danach Profi-Tricks und Parität großer Würfel.

TAGES-CHALLENGE
Jeden Tag ein neuer Scramble, für alle derselbe, eine Serie zum Halten und deine Tagesbestzeit auf deinem Gerät gespeichert.

SPEED-TIMER
Inspektion, +2/DNF, Bestzeit und ao5- / ao12- / ao100-Schnitte für jede Würfelgröße.

MUSTER-BIBLIOTHEK
Schachbrett, Würfel im Würfel und mehr – auf dem 3D-Würfel.

21 SPRACHEN, LÖSEN OHNE INTERNET
Kein Konto, keine Anmeldung, kein Internet zum Scannen und Lösen nötig. Westliches und japanisches Farbschema.

CubeMentor ist kostenlos mit Werbung: ein kleines Banner und ab und zu eine kurze Anzeige zwischen Lektionen, Mustern oder Lösungen. Scannen, Lösen und Lektionen sind nie gesperrt.""",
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
• Быстрый режим за долю секунды находит короткое решение для 3x3 и самое короткое возможное решение для 2x2
• Решатель 4x4, 5x5 и 6x6 методом редукции: центры, сборка рёбер, затем этап 3x3 с исправлением паритета
• Стандартная нотация (R, U', Rw, 2R...) для каждого поворота

ПОШАГОВАЯ АКАДЕМИЯ КУБИКА: 29 УРОКОВ
• Курс 3x3 для начинающих, по уроку на этап: белый крест, белые углы, средний слой, жёлтый крест, жёлтые рёбра, жёлтые углы и финальный поворот
• Каждый урок показывает цель на 3D-кубике, как держать кубик и почему работает каждый алгоритм, а затем даёт потренироваться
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

21 ЯЗЫК
Русский, английский, иврит, арабский, испанский, португальский (Бразилия и Португалия), французский, немецкий, польский, турецкий, индонезийский, филиппинский, хинди, бенгальский, японский, корейский, китайский (упрощённый и традиционный), вьетнамский, бирманский и татарский.

Хотите собрать свой первый кубик 3x3 или ускорить сборку 5x5? CubeMentor — тренер по кубику у вас в кармане.

CubeMentor бесплатен и содержит рекламу: небольшой баннер и иногда короткая реклама между уроками, узорами или сборками. Сканирование, сборка и уроки никогда не блокируются.""",
    },
    {
        'play': 'pl-PL', 'app': 'pl', 'name': 'Polish',
        'title': 'CubeMentor: Układanie kostki',
        'short': 'Magiczna kostka i kostka logiczna: skanuj, układaj w 3D. Timer speed cube!',
        'full': """Zeskanuj kostkę → zobacz każdy ruch w 3D → ułożona w kilka sekund.

Utknąłeś na pomieszanej kostce? Skieruj na nią aparat, a CubeMentor pokaże ci dokładnie, jak ją ułożyć, ruch po ruchu.

BŁYSKAWICZNE SKANOWANIE
Pokaż każdą ściankę siatce skanera. Inteligentne rozpoznawanie kolorów działa przy zwykłym świetle, a każdą naklejkę możesz poprawić dotknięciem.

UKŁADA OD 2x2 DO 6x6
Błyskawiczne rozwiązania dla 2x2 i 3x3 oraz metoda redukcji dla dużych kostek 4x4, 5x5 i 6x6.

PRZEWODNIK 3D KROK PO KROKU
Śledź każdy ruch na płynnej kostce 3D ze strzałkami, odtwarzaniem/pauzą, regulacją tempa i podświetlonymi elementami. Wybierz metodę warstwową dla początkujących albo najszybsze rozwiązanie.

AKADEMIA KOSTKI
Naucz się układać samodzielnie: krótkie interaktywne lekcje od białego krzyża do ostatniej warstwy, potem zaawansowane triki i parzystość dużych kostek.

WYZWANIE DNIA
Nowy scramble każdego dnia, taki sam dla wszystkich, seria do utrzymania i Twój najlepszy czas dnia zapisany na urządzeniu.

STOPER
Inspekcja, +2/DNF, najlepszy czas i średnie ao5 / ao12 / ao100 dla każdego rozmiaru.

BIBLIOTEKA WZORÓW
Szachownica, kostka w kostce i wiele więcej na kostce 3D.

21 JĘZYKÓW, UKŁADANIE OFFLINE
Bez konta, bez rejestracji i bez internetu do skanowania i układania. Zachodni i japoński schemat kolorów.

CubeMentor jest darmowy z reklamami: mały baner i od czasu do czasu krótka reklama między lekcjami, wzorami lub ułożeniami. Skanowanie, układanie i lekcje nigdy nie są blokowane.""",
    },
    {
        'play': 'tr-TR', 'app': 'tr', 'name': 'Turkish',
        'title': 'CubeMentor: Küp Çözücü',
        'short': 'Sihirli küp ve zeka küpü çözücü: tara, 3D’de çöz. Hız küpü (speed cube) sayacı!',
        'full': """Küpünü tara → her hamleyi 3D’de gör → saniyeler içinde çözüldü.

Karışık bir küpte mi takıldın? Kamerayı tut, CubeMentor sana nasıl çözeceğini hamle hamle göstersin.

ANINDA KAMERA TARAMA
Her yüzü tarama ızgarasına göster. Akıllı renk algılama gerçek ışıkta çalışır, istediğin çıkartmaya dokunup düzeltebilirsin.

2x2'DEN 6x6'YA ÇÖZÜM
2x2 ve 3x3 için anında çözümler, 4x4, 5x5 ve 6x6 büyük küpler için indirgeme yöntemi.

ADIM ADIM 3D REHBER
Oklar, oynat/duraklat, hız ayarı ve vurgulanan parçalarla akıcı bir 3D küpte her hamleyi takip et. Katman katman başlangıç yöntemini ya da en hızlı çözümü seç.

KÜP AKADEMİSİ
Kendin çözmeyi öğren: beyaz artıdan son katmana kısa etkileşimli dersler, ardından ileri teknikler ve büyük küp paritesi.

GÜNLÜK GÖREV
Her gün herkes için aynı yeni bir karıştırma, korunacak bir seri ve cihazına kaydedilen günün en iyi süren.

HIZ SAYACI
İnceleme süresi, +2/DNF, en iyi süre ve her boyut için ao5 / ao12 / ao100 ortalamaları.

DESEN KÜTÜPHANESİ
Dama tahtası, küp içinde küp ve daha fazlası 3D küpte.

21 DİL, ÇEVRİMDIŞI ÇÖZÜM
Hesap yok, kayıt yok, taramak ve çözmek için internet gerekmez. Batı ve Japon renk şemaları desteklenir.

CubeMentor reklamlarla ücretsizdir: küçük bir banner ve ara sıra dersler, desenler ya da çözümler arasında kısa bir reklam. Tarama, çözme ve dersler hiçbir zaman kilitlenmez.""",
    },
    {
        'play': 'ja-JP', 'app': 'ja', 'name': 'Japanese',
        'title': 'CubeMentor: キューブ解法アプリ',
        'short': 'マジックキューブ・パズルキューブをスキャンして3Dで解く。スピードキューブ用タイマーも！',
        'full': """キューブをスキャン → すべての回転を3Dで確認 → 数秒で完成。

崩れたキューブが戻せない？カメラを向けるだけで、CubeMentor が一手ずつ解き方を教えます。

カメラで一瞬スキャン
各面をスキャン枠に合わせるだけ。賢い色認識が実際の照明でも働き、ステッカーをタップすれば修正もできます。

2×2〜6×6 に対応
2×2 と 3×3 は一瞬で解を表示、4×4・5×5・6×6 の大型キューブはリダクション法で解きます。

3D ステップガイド
矢印、再生/一時停止、速度調整、パーツのハイライト付きのなめらかな 3D キューブで一手ずつ確認。初心者向けの層ごとの解法か最速の解法を選べます。

キューブアカデミー
自力で解けるように：白い十字から最終層までの短いインタラクティブレッスン、さらに上級テクニックや大型キューブのパリティまで。

デイリーチャレンジ
毎日みんな同じ新しいスクランブル、続けたい連続記録、そしてその日のベストタイムを端末に保存。

スピードタイマー
インスペクション、+2/DNF、ベストタイム、各サイズの ao5 / ao12 / ao100 平均。

パターン集
チェッカーボード、キューブインキューブなどを 3D キューブで再現。

21 言語・オフラインで解ける
アカウント登録不要、スキャンと解法にインターネットは不要。西洋配色と日本配色に対応。

CubeMentor は広告付きの無料アプリです。小さなバナー広告と、レッスン・パターン・解法の合間にときどき短い広告が表示されます。スキャン、解法、レッスンはいつでも使えます。""",
    },
    {
        'play': 'ko-KR', 'app': 'ko', 'name': 'Korean',
        'title': 'CubeMentor: 큐브 풀이',
        'short': '매직큐브·퍼즐 큐브를 스캔하고 3D로 풀어요. 스피드 큐브 타이머까지!',
        'full': """큐브를 스캔 → 모든 회전을 3D로 확인 → 몇 초 만에 완성.

섞인 큐브가 막막한가요? 카메라를 비추면 CubeMentor가 한 수씩 정확한 풀이를 보여 줍니다.

카메라 즉시 스캔
각 면을 스캔 격자에 맞추세요. 똑똑한 색상 인식이 실제 조명에서도 작동하고, 스티커를 탭해 바로 고칠 수 있어요.

2×2부터 6×6까지
2×2와 3×3은 순식간에 풀이를 찾고, 4×4·5×5·6×6 대형 큐브는 리덕션 방식으로 풉니다.

3D 단계별 가이드
화살표, 재생/일시정지, 속도 조절, 조각 하이라이트가 있는 부드러운 3D 큐브로 모든 수를 따라가세요. 초보자용 층별 공식이나 가장 빠른 풀이를 고를 수 있어요.

큐브 아카데미
스스로 푸는 법을 배우세요: 흰색 십자부터 마지막 층까지 짧은 인터랙티브 레슨, 이어서 고급 기술과 대형 큐브 패리티까지.

데일리 챌린지
매일 모두에게 같은 새로운 스크램블, 이어 가는 연속 기록, 그리고 기기에 저장되는 오늘의 최고 기록.

스피드 타이머
인스펙션, +2/DNF, 최고 기록, 크기별 ao5 / ao12 / ao100 평균.

패턴 라이브러리
체커보드, 큐브 속 큐브 등 다양한 패턴을 3D 큐브로.

21개 언어, 오프라인 풀이
계정도 가입도 필요 없고, 스캔과 풀이에 인터넷이 필요 없어요. 서양식·일본식 색 배치를 지원합니다.

CubeMentor는 광고가 포함된 무료 앱입니다. 작은 배너와 함께, 레슨·패턴·풀이 사이에 가끔 짧은 광고가 나옵니다. 스캔, 풀이, 레슨은 언제나 열려 있습니다.""",
    },
    {
        'play': 'zh-CN', 'app': 'zh', 'name': 'Chinese (Simplified)',
        'title': 'CubeMentor：魔方还原助手',
        'short': '魔方、益智方块一扫即解，3D 逐步教学，还有速拧魔方计时器！',
        'full': """扫描魔方 → 3D 查看每一步转动 → 几秒内还原。

魔方打乱了还不回去？用相机对准它，CubeMentor 会一步一步告诉你怎么还原。

相机即时扫描
把每个面对准扫描网格即可。智能颜色识别适应真实光线，点一下任意色块就能修正。

支持 2×2 到 6×6
2×2 和 3×3 瞬间求解，4×4、5×5、6×6 高阶魔方采用降阶法。

3D 分步指导
在流畅的 3D 魔方上跟着每一步转动，带箭头、播放/暂停、速度调节和高亮块。可选新手层先法或最快解法。

魔方学院
学会自己还原：从白色十字到最后一层的简短互动课程，再到进阶技巧和高阶魔方的奇偶校验。

每日挑战
每天一个所有人相同的新打乱、需要保持的连续打卡，以及保存在设备上的当日最佳成绩。

计时器
观察时间、+2/DNF、最好成绩，以及各阶的 ao5 / ao12 / ao100 平均。

花式图案库
棋盘格、魔方中的魔方等，在 3D 魔方上演示。

21 种语言，离线扫描与还原
无需账号、无需注册，扫描和还原都不需要网络。支持西方配色和日本配色。

CubeMentor 免费使用，含广告：一个小横幅，以及在课程、图案或还原之间偶尔出现的短广告。扫描、还原和课程始终开放。""",
    },
    {
        'play': 'zh-TW', 'app': 'zh_TW', 'name': 'Chinese (Traditional)',
        'title': 'CubeMentor：魔術方塊解法',
        'short': '魔術方塊、益智方塊一掃即解，3D 逐步教學，還有競速方塊計時器！',
        'full': """掃描方塊 → 以 3D 查看每一步轉動 → 幾秒內完成還原。

魔術方塊轉亂了回不去？用相機對準它，CubeMentor 會一步一步告訴你怎麼還原。

相機即時掃描
把每一面對準掃描格線即可。智慧顏色辨識適應真實光線，點一下任何色塊就能修正。

支援 2×2 到 6×6
2×2 和 3×3 瞬間求解，4×4、5×5、6×6 高階方塊採用降階法。

3D 分步指導
在流暢的 3D 方塊上跟著每一步轉動，附箭頭、播放/暫停、速度調整與重點標示。可選新手層先法或最快解法。

魔術方塊學院
學會自己還原：從白色十字到最後一層的簡短互動課程，再到進階技巧與高階方塊的奇偶校驗。

每日挑戰
每天一個所有人相同的新打亂、需要保持的連續紀錄，以及儲存在裝置上的當日最佳成績。

計時器
觀察時間、+2/DNF、最佳成績，以及各階的 ao5 / ao12 / ao100 平均。

花式圖案庫
棋盤格、方塊中的方塊等，在 3D 方塊上示範。

21 種語言，離線掃描與還原
不需帳號、不需註冊，掃描和還原都不需要網路。支援西方配色與日本配色。

CubeMentor 免費使用，含廣告：一個小橫幅，以及在課程、圖案或還原之間偶爾出現的短廣告。掃描、還原和課程始終開放。""",
    },
    {
        'play': 'vi', 'app': 'vi', 'name': 'Vietnamese',
        'title': 'CubeMentor: Giải Khối 3D',
        'short': 'Giải khối ma thuật, khối xếp hình: quét, giải bằng 3D. Có đồng hồ speed cube!',
        'full': """Quét khối của bạn → xem từng bước xoay bằng 3D → giải xong trong vài giây.

Bí với khối lập phương bị xáo trộn? Hướng camera vào và CubeMentor sẽ chỉ cho bạn cách giải, từng bước xoay một.

QUÉT NGAY BẰNG CAMERA
Đưa từng mặt vào lưới quét. Nhận diện màu thông minh hoạt động dưới ánh sáng thực, chạm vào ô bất kỳ để sửa.

GIẢI TỪ 2x2 ĐẾN 6x6
Lời giải trong nháy mắt cho 2x2 và 3x3, phương pháp rút gọn cho các khối lớn 4x4, 5x5 và 6x6.

HƯỚNG DẪN 3D TỪNG BƯỚC
Theo dõi mọi bước xoay trên khối 3D mượt mà với mũi tên, phát/tạm dừng, chỉnh tốc độ và tô sáng các mảnh. Chọn cách giải từng tầng cho người mới hoặc lời giải nhanh nhất.

HỌC VIỆN KHỐI LẬP PHƯƠNG
Tự giải được: bài học tương tác ngắn từ dấu cộng trắng đến tầng cuối, rồi kỹ thuật nâng cao và lỗi chẵn lẻ của khối lớn.

THỬ THÁCH HẰNG NGÀY
Mỗi ngày một bài xáo mới, giống nhau cho mọi người, chuỗi ngày cần giữ và thời gian tốt nhất trong ngày được lưu trên thiết bị.

ĐỒNG HỒ BẤM GIỜ
Thời gian quan sát, +2/DNF, kỷ lục và trung bình ao5 / ao12 / ao100 cho mọi kích cỡ.

THƯ VIỆN HOA VĂN
Bàn cờ, khối trong khối và nhiều mẫu khác trên khối 3D.

21 NGÔN NGỮ, GIẢI NGOẠI TUYẾN
Không tài khoản, không đăng ký, không cần internet để quét và giải. Hỗ trợ phối màu phương Tây và Nhật Bản.

CubeMentor miễn phí và có quảng cáo: một banner nhỏ và thỉnh thoảng một quảng cáo ngắn giữa các bài học, họa tiết hoặc lần giải. Quét, giải và bài học không bao giờ bị khóa.""",
    },
    {
        'play': 'my-MM', 'app': 'my', 'name': 'Burmese',
        'title': 'CubeMentor: ကုဗ ဖြေရှင်းသူ',
        'short': 'မှော်ကုဗ၊ ပဟေဠိကုဗကို စကင်ဖတ်ပြီး 3D ဖြင့်ဖြေပါ။ speed cube အချိန်မှတ်စက်!',
        'full': """သင့်ကုဗကို စကင်ဖတ်ပါ → လှည့်ကွက်တိုင်းကို 3D ဖြင့်ကြည့်ပါ → စက္ကန့်ပိုင်းအတွင်း ပြီးပါပြီ။

ရောထွေးနေသော ကုဗကို မဖြေနိုင်ဖြစ်နေပါသလား။ ကင်မရာကို ချိန်လိုက်ရုံဖြင့် CubeMentor က လှည့်ကွက်တစ်ခုချင်း ဖြေရှင်းနည်းကို ပြပေးပါမည်။

ကင်မရာဖြင့် ချက်ချင်း စကင်ဖတ်ခြင်း
မျက်နှာပြင်တစ်ခုချင်းကို စကင်ကွက်ရှေ့တွင် ပြပါ။ စမတ်ကျသော အရောင်ခွဲခြားမှုသည် တကယ့်အလင်းရောင်တွင် အလုပ်လုပ်ပြီး စတစ်ကာမည်သည့်တစ်ခုကိုမဆို နှိပ်၍ ပြင်နိုင်သည်။

2x2 မှ 6x6 အထိ ဖြေရှင်း
2x2 နှင့် 3x3 အတွက် ချက်ချင်း အဖြေများ၊ ကုဗကြီး 4x4၊ 5x5၊ 6x6 အတွက် ရီဒက်ရှင်း နည်းလမ်း။

3D အဆင့်လိုက် လမ်းညွှန်
မြားများ၊ ဖွင့်/ခေတ္တရပ်၊ အမြန်နှုန်း ထိန်းချုပ်မှုနှင့် အလင်းပြထားသော အစိတ်အပိုင်းများပါသည့် 3D ကုဗပေါ်တွင် လှည့်ကွက်တိုင်းကို လိုက်ကြည့်ပါ။ အစပြုသူ အလွှာလိုက်နည်း သို့မဟုတ် အမြန်ဆုံးအဖြေကို ရွေးပါ။

ကုဗ အကယ်ဒမီ
ကိုယ်တိုင် ဖြေတတ်အောင် သင်ယူပါ- အဖြူကြက်ခြေခတ်မှ နောက်ဆုံးအလွှာအထိ တိုတောင်းသော အပြန်အလှန် သင်ခန်းစာများ၊ ထို့နောက် အဆင့်မြင့် နည်းလမ်းများ။

နေ့စဉ် စိန်ခေါ်မှု
နေ့တိုင်း လူတိုင်းအတွက် တူညီသော စကရမ်ဘယ်အသစ်၊ ဆက်တိုက်ရက်မှတ်တမ်းနှင့် ယနေ့ သင့်အကောင်းဆုံးအချိန်ကို စက်ထဲတွင် သိမ်းဆည်းထားသည်။

အမြန်နှုန်း တိုင်မာ
စစ်ဆေးချိန်၊ +2/DNF၊ အကောင်းဆုံးအချိန်နှင့် အရွယ်အစားတိုင်းအတွက် ao5 / ao12 / ao100 ပျမ်းမျှ။

ပုံစံ စာကြည့်တိုက်
စစ်တုရင်ကွက်၊ ကုဗထဲက ကုဗ စသည်တို့ကို 3D ကုဗပေါ်တွင်။

ဘာသာစကား 21 မျိုး၊ အော့ဖ်လိုင်းဖြင့် ဖြေရှင်း
အကောင့်မလို၊ စာရင်းသွင်းရန်မလို၊ စကင်ဖတ်ရန်နှင့် ဖြေရှင်းရန် အင်တာနက် မလိုပါ။

CubeMentor သည် ကြော်ငြာများပါဝင်ပြီး အခမဲ့ဖြစ်သည်- ဘန်နာအသေးတစ်ခုနှင့် သင်ခန်းစာ၊ ပုံစံ သို့မဟုတ် ဖြေရှင်းမှုများကြားတွင် ရံဖန်ရံခါ ကြော်ငြာတိုတစ်ခု။ စကင်ဖတ်ခြင်း၊ ဖြေရှင်းခြင်းနှင့် သင်ခန်းစာများကို ဘယ်တော့မှ မပိတ်ထားပါ။""",
    },
    {
        'play': 'bn-BD', 'app': 'bn', 'name': 'Bengali',
        'title': 'CubeMentor: কিউব সলভার',
        'short': 'ম্যাজিক কিউব ও পাজল কিউব: স্ক্যান করুন, 3D-তে সমাধান করুন। স্পিড কিউব টাইমার!',
        'full': """আপনার কিউব স্ক্যান করুন → প্রতিটি চাল 3D-তে দেখুন → কয়েক সেকেন্ডে সমাধান।

এলোমেলো কিউবে আটকে গেছেন? ক্যামেরা তাক করুন, CubeMentor প্রতিটি ঘোরানোর সাথে ঠিক কীভাবে সমাধান করবেন তা দেখাবে।

তাৎক্ষণিক ক্যামেরা স্ক্যান
প্রতিটি দিক স্ক্যান গ্রিডের সামনে ধরুন। স্মার্ট রং শনাক্তকরণ বাস্তব আলোতেও কাজ করে, আর যেকোনো স্টিকার ট্যাপ করে ঠিক করা যায়।

2x2 থেকে 6x6 সমাধান
2x2 ও 3x3-এর জন্য চোখের পলকে সমাধান, আর বড় 4x4, 5x5 ও 6x6 কিউবের জন্য রিডাকশন পদ্ধতি।

3D ধাপে ধাপে গাইড
তীর, প্লে/পজ, গতি নিয়ন্ত্রণ ও হাইলাইট করা অংশসহ মসৃণ 3D কিউবে প্রতিটি চাল অনুসরণ করুন। নতুনদের স্তরভিত্তিক পদ্ধতি বা দ্রুততম সমাধান বেছে নিন।

কিউব একাডেমি
নিজে সমাধান করতে শিখুন: সাদা ক্রস থেকে শেষ স্তর পর্যন্ত ছোট ইন্টারঅ্যাক্টিভ পাঠ, তারপর উন্নত কৌশল ও বড় কিউবের প্যারিটি।

দৈনিক চ্যালেঞ্জ
প্রতিদিন সবার জন্য একই নতুন স্ক্র্যাম্বল, ধরে রাখার মতো স্ট্রিক এবং আজকের আপনার সেরা সময় ডিভাইসে সংরক্ষিত।

স্পিড টাইমার
ইন্সপেকশন, +2/DNF, সেরা সময় এবং প্রতিটি সাইজের ao5 / ao12 / ao100 গড়।

প্যাটার্ন লাইব্রেরি
চেকারবোর্ড, কিউবের ভেতর কিউব ও আরও অনেক কিছু 3D কিউবে।

21টি ভাষা, অফলাইনে সমাধান
কোনো অ্যাকাউন্ট নেই, সাইন-আপ নেই, স্ক্যান ও সমাধানে ইন্টারনেট লাগে না। পশ্চিমা ও জাপানি রঙের বিন্যাস সমর্থিত।

CubeMentor বিজ্ঞাপনসহ বিনামূল্যে: একটি ছোট ব্যানার এবং মাঝে মাঝে পাঠ, প্যাটার্ন বা সমাধানের মাঝে একটি ছোট বিজ্ঞাপন। স্ক্যান, সমাধান ও পাঠ কখনো লক থাকে না।""",
    },
    {
        'play': '(not offered by Play)', 'app': 'tt', 'name': 'Tatar',
        'title': 'CubeMentor: кубик җыю',
        'short': 'Тылсымлы куб һәм башваткыч куб: сканерла, 3D-да җый. Спидкуб таймеры!',
        'full': """Кубыгызны сканерлагыз → һәр борылышны 3D-да карагыз → берничә секундта җыелган.

Буталган кубикта тукталып калдыгызмы? Камераны юнәлтегез, CubeMentor аны ничек җыярга икәнен әйләнеш саен күрсәтәчәк.

КАМЕРА БЕЛӘН ТИЗ СКАНЕРЛАУ
Һәр якны сканер челтәре алдына куегыз. Акыллы төс тану чын яктыртуда да эшли, теләсә кайсы стикерга басып төзәтә аласыз.

2×2 ДӘН 6×6 ГА КАДӘР
2×2 һәм 3×3 өчен бер мизгелдә чишелешләр, зур 4×4, 5×5 һәм 6×6 кубиклар өчен редукция ысулы.

АДЫМЛАП 3D-КҮРСӘТМӘ
Укларлы, туктатып-уйната торган, тизлекне көйли торган һәм өлешләрне яктырта торган шома 3D-кубикта һәр хәрәкәтне күзәтегез. Башлап җибәрүчеләр өчен катлам-катлам ысулын яки иң тиз чишелешне сайлагыз.

КУБИК АКАДЕМИЯСЕ
Үзегез җыярга өйрәнегез: ак хачтан соңгы катламга кадәр кыска интерактив дәресләр, аннары катлаулы алымнар һәм зур кубикларның паритеты.

КӨНЛЕК СЫНАУ
Көн саен барысы өчен дә бер үк яңа буталыш, саклыйсы серия һәм көннең иң яхшы вакытыгыз җайланмада саклана.

ТАЙМЕР
Инспекция, +2/DNF, иң яхшы вакыт һәм һәр зурлык өчен ao5 / ao12 / ao100 уртачалары.

ҮРНӘКЛӘР КИТАПХАНӘСЕ
Шахмат тактасы, кубик эчендә кубик һәм башкалар 3D-кубикта.

21 ТЕЛ, ОФЛАЙН ЧИШЕЛЕШ
Аккаунт та, теркәлү дә кирәкми, сканерлау һәм җыю өчен интернет кирәкми. Көнбатыш һәм япон төс схемалары.

CubeMentor реклама белән бушлай: кечкенә баннер һәм вакыт-вакыт дәресләр, үрнәкләр яки җыюлар арасында кыска реклама. Сканерлау, җыю һәм дәресләр беркайчан да бикләнми.""",
    },
]
