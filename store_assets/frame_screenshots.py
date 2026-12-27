"""Wraps raw phone screenshots in CubeMentor store frames with a localized
marketing caption, ready for Google Play (1080 x 1920 portrait, 9:16).

Layout: brand gradient background, caption (1-2 lines) on top, the
screenshot inside a rounded phone bezel below, with a soft glow.

Usage (from the repository root):

    python store_assets/frame_screenshots.py \\
        --in store_assets/raw/en --out store_assets/framed/en --locale en

Raw screenshots are matched to captions by file name order: the first file
(sorted by name) gets caption 1, and so on. Name them e.g.
01_solve.png (3D solver mid-solution: arrow and "Move 1 / 17"),
02_solved.png ("Solved in N moves!"), 03_scan.png, 04_academy.png,
05_timer.png.

Capturing 03_scan.png: the scanner is full screen (the camera covers the
whole display, the face indicator / flashlight float along the top edge and
the face strip / shutter along the bottom). Take an uncropped, full-height
screenshot (adb exec-out screencap -p > 01_scan.png) with a cube filling the
large center grid, so the live grid colors show; the frame keeps the phone's
own tall aspect ratio, and a scan shot that looks cropped is flagged below.

Captions live in CAPTIONS below (one list per locale; English fallback).
Non-Latin scripts need a font that covers them: pass --font with a TTF
(e.g. Noto Sans CJK for ja/ko/zh, Noto Sans Hebrew/Arabic, Noto Sans
Devanagari/Bengali/Myanmar/Thai/Lao). Right-to-left captions (he, ar, ur) need
`pip install python-bidi` (and arabic-reshaper for Arabic and Urdu) to render in
visual order; the script uses them when installed.

Requires Pillow (pip install pillow).
"""
import argparse
import glob
import os
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                '..', 'tool'))
try:
    from brand_art import ACCENT, SCAN, background  # noqa: E402
except ImportError:  # standalone copy of this script
    ACCENT, SCAN = (110, 139, 255), (62, 230, 176)

    def background(w, h, **_):
        top, bottom = (14, 20, 40), (4, 6, 12)
        img = Image.new('RGB', (w, h))
        d = ImageDraw.Draw(img)
        for y in range(h):
            t = y / h
            d.line([(0, y), (w, y)], fill=tuple(
                round(a + (b - a) * t) for a, b in zip(top, bottom)))
        return img.convert('RGBA')

OUT_W, OUT_H = 1080, 1920

# Five captions per locale, in screenshot order: the 3D solver with its
# arrows and live move count, the "Solved in N moves!" result, the camera
# scan, the academy, then the daily challenge and speed timer.
CAPTIONS = {
    'en': [
        'Follow the 3D arrows, turn by turn',
        'Solved! See your move count',
        'Scan your cube with the camera',
        'Learn from beginner to pro',
        'Daily challenge & streak · Speed timer with ao5 / ao12',
    ],
    'he': [
        'עוקבים אחרי החצים בתלת־ממד',
        'נפתרה! עם מונה מהלכים',
        'סורקים את הקובייה במצלמה',
        'לומדים ממתחילים ועד מקצוענים',
        'אתגר יומי ורצף ימים · טיימר מהירות עם ממוצעים',
    ],
    'es': [
        'Sigue las flechas 3D, giro a giro',
        '¡Resuelto! Mira tus movimientos',
        'Escanea tu cubo con la cámara',
        'Aprende de principiante a experto',
        'Reto diario y racha · Cronómetro con ao5 / ao12',
    ],
    'pt': [
        'Segue as setas 3D, rotação a rotação',
        'Resolvido! Vê quantos movimentos',
        'Digitaliza o cubo com a câmara',
        'Aprende do básico ao avançado',
        'Desafio diário e sequência · Cronómetro com ao5 / ao12',
    ],
    'pt_BR': [
        'Siga as setas 3D, giro a giro',
        'Resolvido! Veja quantos movimentos',
        'Escaneie o cubo com a câmera',
        'Aprenda do iniciante ao avançado',
        'Desafio diário e sequência · Cronômetro com ao5 / ao12',
    ],
    'id': [
        'Ikuti panah 3D, putaran demi putaran',
        'Selesai! Lihat jumlah gerakanmu',
        'Pindai kubusmu dengan kamera',
        'Belajar dari pemula hingga mahir',
        'Tantangan harian & streak · Timer cepat dengan ao5 / ao12',
    ],
    'hi': [
        '3D तीरों के साथ हर घुमाव',
        'हल हो गया! चालों की गिनती देखें',
        'कैमरे से अपना क्यूब स्कैन करें',
        'शुरुआती से प्रो तक सीखें',
        'दैनिक चुनौती और स्ट्रीक · ao5 / ao12 के साथ स्पीड टाइमर',
    ],
    'fil': [
        'Sundan ang 3D na arrow, bawat ikot',
        'Lutas na! Tingnan ang bilang ng galaw',
        'I-scan ang cube gamit ang camera',
        'Matuto mula baguhan hanggang pro',
        'Daily challenge at streak · Speed timer na may ao5 / ao12',
    ],
    'ar': [
        'اتبع الأسهم ثلاثية الأبعاد',
        'تم الحل! مع عدد الحركات',
        'امسح مكعبك بالكاميرا',
        'تعلّم من المبتدئ إلى المحترف',
        'تحدٍّ يومي وسلسلة أيام · مؤقت سرعة مع ao5 / ao12',
    ],
    'fr': [
        'Suivez les flèches 3D, tour par tour',
        'Résolu ! Voyez le nombre de coups',
        'Scannez votre cube avec la caméra',
        'Du débutant au pro',
        'Défi du jour et série · Chrono avec ao5 / ao12',
    ],
    'de': [
        'Folge den 3D-Pfeilen, Zug für Zug',
        'Gelöst! Mit Zugzähler',
        'Scanne deinen Würfel mit der Kamera',
        'Vom Anfänger zum Profi',
        'Tages-Challenge & Serie · Speed-Timer mit ao5 / ao12',
    ],
    'ru': [
        'Следуйте 3D-стрелкам, ход за ходом',
        'Собрано! Со счётчиком ходов',
        'Сканируйте кубик камерой',
        'От новичка до профи',
        'Испытание дня и серия · Таймер со средними ao5 / ao12',
    ],
    'pl': [
        'Podążaj za strzałkami 3D',
        'Ułożone! Z licznikiem ruchów',
        'Zeskanuj kostkę aparatem',
        'Od początkującego do mistrza',
        'Wyzwanie dnia i seria · Stoper z ao5 / ao12',
    ],
    'tr': [
        '3D okları adım adım takip et',
        'Çözüldü! Hamle sayını gör',
        'Küpünü kamerayla tara',
        'Başlangıçtan ustalığa öğren',
        'Günlük görev ve seri · ao5 / ao12 ile hız sayacı',
    ],
    'ja': [
        '3D の矢印で一手ずつ',
        '完成！手数もひと目で',
        'カメラでキューブをスキャン',
        '初心者から上級者まで学べる',
        'デイリーチャレンジと連続記録 · ao5 / ao12 対応タイマー',
    ],
    'ko': [
        '3D 화살표로 한 수씩',
        '완성! 이동 횟수까지 한눈에',
        '카메라로 큐브 스캔',
        '초보부터 고수까지',
        '데일리 챌린지와 연속 기록 · ao5 / ao12 스피드 타이머',
    ],
    'zh': [
        '跟着 3D 箭头一步步转',
        '还原成功！步数一目了然',
        '用相机扫描魔方',
        '从入门到高手',
        '每日挑战与连续打卡 · 支持 ao5 / ao12 的计时器',
    ],
    'zh_TW': [
        '跟著 3D 箭頭一步步轉',
        '還原成功！步數一目了然',
        '用相機掃描魔術方塊',
        '從入門到高手',
        '每日挑戰與連續紀錄 · 支援 ao5 / ao12 的計時器',
    ],
    'vi': [
        'Theo mũi tên 3D từng bước xoay',
        'Đã giải! Xem số bước của bạn',
        'Quét khối của bạn bằng camera',
        'Học từ cơ bản đến nâng cao',
        'Thử thách hằng ngày & chuỗi ngày · Đồng hồ bấm giờ ao5 / ao12',
    ],
    'my': [
        '3D မြားများအတိုင်း တစ်လှည့်ချင်း',
        'ဖြေရှင်းပြီး! လှည့်ကွက်အရေအတွက်ကို ကြည့်ပါ',
        'ကင်မရာဖြင့် ကုဗကို စကင်ဖတ်ပါ',
        'အစပြုသူမှ ကျွမ်းကျင်သူအထိ',
        'နေ့စဉ် စိန်ခေါ်မှုနှင့် ဆက်တိုက်ရက် · ao5 / ao12 ပါ အမြန်နှုန်း တိုင်မာ',
    ],
    'bn': [
        '3D তীর ধরে প্রতিটি ঘোরানো',
        'সমাধান! চালের সংখ্যা দেখুন',
        'ক্যামেরা দিয়ে কিউব স্ক্যান করুন',
        'শুরু থেকে প্রো পর্যন্ত শিখুন',
        'দৈনিক চ্যালেঞ্জ ও স্ট্রিক · ao5 / ao12 সহ স্পিড টাইমার',
    ],
    'tt': [
        '3D-укларга иярегез, адымлап',
        'Җыелды! Хәрәкәтләр саны белән',
        'Кубикны камера белән сканерлагыз',
        'Башлап җибәрүчедән осталыкка',
        'Көнлек сынау һәм серия · ao5 / ao12 белән таймер',
    ],
    'ms': [
        'Ikut anak panah 3D, satu demi satu',
        'Selesai! Lihat bilangan gerakan',
        'Imbas kiub anda dengan kamera',
        'Belajar dari pemula hingga mahir',
        'Cabaran harian & rentetan · Pemasa dengan ao5 / ao12',
    ],
    'th': [
        'หมุนตามลูกศร 3D ทีละท่า',
        'แก้สำเร็จ! ดูจำนวนท่าของคุณ',
        'สแกนคิวบ์ด้วยกล้อง',
        'เรียนรู้จากมือใหม่สู่มือโปร',
        'ความท้าทายประจำวัน · นาฬิกาจับเวลา ao5 / ao12',
    ],
    'lo': [
        'ໝຸນຕາມລູກສອນ 3D ເທື່ອລະທ່າ',
        'ແກ້ສຳເລັດ! ເບິ່ງຈຳນວນທ່າ',
        'ສະແກນລູກບາດດ້ວຍກ້ອງ',
        'ຮຽນຈາກມືໃໝ່ຈົນເປັນມືໂປຣ',
        'ສິ່ງທ້າທາຍປະຈຳວັນ · ໂມງຈັບເວລາ ao5 / ao12',
    ],
    'uk': [
        'Стежте за 3D-стрілками, хід за ходом',
        'Зібрано! З лічильником ходів',
        'Скануйте кубик камерою',
        'Від новачка до профі',
        'Виклик дня та серія · Таймер із ao5 / ao12',
    ],
    'be': [
        'Сачыце за 3D-стрэлкамі, ход за ходам',
        'Сабрана! З лічыльнікам хадоў',
        'Скануйце кубік камерай',
        'Ад пачаткоўца да профі',
        'Выклік дня і серыя · Таймер з ao5 / ao12',
    ],
    'uz': [
        '3D strelkalarga qarab, birma-bir',
        'Terildi! Yurishlar sonini koʻring',
        'Kubikni kamera bilan skanerlang',
        'Boshlovchidan ustagacha oʻrganing',
        'Kun sinovi va seriya · ao5 / ao12 li taymer',
    ],
    'ur': [
        '3D تیروں کے ساتھ ہر گھماؤ',
        'حل ہو گیا! چالوں کی گنتی دیکھیں',
        'کیمرے سے اپنا کیوب اسکین کریں',
        'ابتدائی سے ماہر تک سیکھیں',
        'روزانہ چیلنج اور سلسلہ · ao5 / ao12 والا ٹائمر',
    ],
}

RTL = {'he', 'ar', 'ur'}

FONTS = ['C:/Windows/Fonts/segoeuib.ttf', 'C:/Windows/Fonts/arialbd.ttf',
         '/System/Library/Fonts/Supplemental/Arial Bold.ttf',
         '/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf']


def load_font(size, override=None):
    for path in ([override] if override else []) + FONTS:
        if path and os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()


def visual(text, locale):
    """Right-to-left captions in visual order when python-bidi is present."""
    if locale.split('_')[0] not in RTL:
        return text
    try:
        if locale.split('_')[0] in ('ar', 'ur'):
            import arabic_reshaper
            text = arabic_reshaper.reshape(text)
        from bidi.algorithm import get_display
        return get_display(text)
    except ImportError:
        print('warning: install python-bidi (and arabic-reshaper) for RTL')
        return text


def wrap(draw, text, font, max_width):
    """Greedy word wrap; scripts without spaces fall back to characters."""
    words = text.split(' ') if ' ' in text else list(text)
    joiner = ' ' if ' ' in text else ''
    lines, line = [], ''
    for w in words:
        probe = (line + joiner + w) if line else w
        if draw.textlength(probe, font=font) <= max_width:
            line = probe
        else:
            if line:
                lines.append(line)
            line = w
    if line:
        lines.append(line)
    return lines


def frame(shot_path, caption, locale, font_override=None):
    img = background(OUT_W, OUT_H, glow_center=(0.5, 0.62), glow_radius=0.6)
    d = ImageDraw.Draw(img)

    # Caption: up to two lines, shrinking until it fits.
    size = 82
    while True:
        font = load_font(size, font_override)
        lines = wrap(d, caption, font, OUT_W - 140)
        if len(lines) <= 2 or size <= 44:
            break
        size -= 4
    y = 120
    for line in lines:
        shown = visual(line, locale)
        w = d.textlength(shown, font=font)
        d.text(((OUT_W - w) / 2, y), shown, font=font, fill=(244, 247, 255))
        y += int(size * 1.22)
    d.rounded_rectangle([OUT_W / 2 - 48, y + 14, OUT_W / 2 + 48, y + 24],
                        radius=5, fill=SCAN)

    # Phone: the screenshot scaled into a rounded bezel.
    shot = Image.open(shot_path).convert('RGB')
    top = y + 70
    max_h = OUT_H - top - 60
    max_w = OUT_W - 220
    scale = min(max_w / shot.width, max_h / shot.height)
    sw, sh = int(shot.width * scale), int(shot.height * scale)
    shot = shot.resize((sw, sh), Image.LANCZOS)
    bezel = 18
    px = (OUT_W - sw) // 2
    py = top + (max_h - sh) // 2
    radius = int(sw * 0.075)

    glow = Image.new('L', (OUT_W, OUT_H), 0)
    ImageDraw.Draw(glow).rounded_rectangle(
        [px - bezel, py - bezel, px + sw + bezel, py + sh + bezel],
        radius=radius + bezel, fill=150)
    glow = glow.filter(ImageFilter.GaussianBlur(46))
    img.paste(Image.new('RGBA', (OUT_W, OUT_H), ACCENT + (255,)), (0, 0), glow)

    d = ImageDraw.Draw(img)
    d.rounded_rectangle(
        [px - bezel, py - bezel, px + sw + bezel, py + sh + bezel],
        radius=radius + bezel, fill=(10, 12, 18), outline=(70, 80, 110), width=3)
    mask = Image.new('L', (sw, sh), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, sw, sh], radius=radius,
                                           fill=255)
    img.paste(shot, (px, py), mask)
    return img.convert('RGB')


def check_full_screen_scan(path):
    """The full-screen scanner only reads right uncropped: phone screens are
    at least 16:9 tall, so a squatter scan shot was probably cut down to the
    old boxed preview."""
    with Image.open(path) as shot:
        ratio = shot.height / shot.width
    if ratio < 16 / 9 - 0.01:
        print(f'warning: {os.path.basename(path)} is {ratio:.2f}:1; capture '
              'the full-screen scanner uncropped (top bar to shutter)')


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--in', dest='src', required=True,
                    help='folder of raw screenshots (png/jpg)')
    ap.add_argument('--out', required=True, help='output folder')
    ap.add_argument('--locale', default='en', help=', '.join(CAPTIONS))
    ap.add_argument('--font', default=None, help='TTF covering the script')
    ap.add_argument('--captions', default=None,
                    help='override: captions separated by "|"')
    args = ap.parse_args()

    captions = (args.captions.split('|') if args.captions
                else CAPTIONS.get(args.locale, CAPTIONS['en']))
    shots = sorted(p for ext in ('png', 'jpg', 'jpeg')
                   for p in glob.glob(os.path.join(args.src, f'*.{ext}')))
    if not shots:
        sys.exit(f'no screenshots in {args.src}')
    os.makedirs(args.out, exist_ok=True)
    for i, path in enumerate(shots):
        if i == 0:
            check_full_screen_scan(path)
        caption = captions[i % len(captions)]
        out = os.path.join(args.out, os.path.basename(path).rsplit('.', 1)[0]
                           + '.png')
        frame(path, caption, args.locale, args.font).save(out)
        print('framed', out)


if __name__ == '__main__':
    main()
