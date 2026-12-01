# -*- coding: utf-8 -*-
"""Writes the Cube Secrets strings into every ARB file and regenerates
`lib/core/secrets/secret_texts.dart`.

The album's UI strings are translated into all 22 locales. The 100 facts
themselves ship in English and Hebrew; every other locale carries the
English text as its fallback.

Usage (from the repository root):
    python tool/gen_cube_secrets.py
    flutter gen-l10n
"""

import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(__file__))
from cube_secrets_facts import FACTS  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ARB_DIR = os.path.join(ROOT, "lib", "core", "l10n")
DART_OUT = os.path.join(ROOT, "lib", "core", "secrets", "secret_texts.dart")
PREFIX = "cubeSecret"

UI_KEYS = [
    "cubeSecretsTitle",
    "cubeSecretsDiscovered",
    "cubeSecretsExplainer",
    "cubeSecretsNumber",
    "cubeSecretsNextTitle",
    "cubeSecretsNextBody",
    "cubeSecretsWatch",
    "cubeSecretsUnlocked",
    "cubeSecretsAwesome",
    "cubeSecretsNoVideo",
    "cubeSecretsAllFound",
]

META = {
    "cubeSecretsTitle": "Name of the Cube Secrets album (home card and album screen title).",
    "cubeSecretsDiscovered": "How many cube secrets the user has revealed so far. Never mention a total.",
    "cubeSecretsExplainer": "Banner at the top of the Cube Secrets album explaining that every ad unlocks the next secret.",
    "cubeSecretsNumber": "Label of one revealed secret card, e.g. 'Secret #3'.",
    "cubeSecretsNextTitle": "Title of the mystery card for the next secret still hidden.",
    "cubeSecretsNextBody": "Body of the mystery card for the next hidden secret.",
    "cubeSecretsWatch": "Button: watch a rewarded video to reveal the next secret right now.",
    "cubeSecretsUnlocked": "Title of the sheet shown after an ad revealed a new secret.",
    "cubeSecretsAwesome": "Button closing the 'Secret Unlocked' sheet.",
    "cubeSecretsNoVideo": "Snack bar when no rewarded video could be loaded for the album.",
    "cubeSecretsAllFound": "Shown in place of the mystery card once every secret has been revealed; never mention a total.",
}

PLACEHOLDERS = {
    "cubeSecretsDiscovered": "count",
    "cubeSecretsNumber": "number",
    "cubeSecretsNextTitle": "number",
    "cubeSecretsWatch": "number",
    "cubeSecretsUnlocked": "number",
}

NB = " "  # French spacing before ? and !

UI = {
    "en": [
        "Cube Secrets",
        "{count, plural, =1{1 discovered} other{{count} discovered}}",
        "Every video you watch in CubeMentor levels you up and reveals the next cube secret. How many can you collect?",
        "Secret #{number}",
        "Next secret: #{number}",
        "A new secret is hiding here, waiting to be revealed.",
        "Watch a video to reveal Secret #{number}",
        "Secret Unlocked! (#{number})",
        "Awesome!",
        "No video available right now. Try again in a little while!",
        "You've uncovered every secret for now. Keep cubing!",
    ],
    "he": [
        "סודות הקובייה",
        "{count, plural, =1{סוד אחד נחשף} other{{count} נחשפו}}",
        "כל סרטון שאתם צופים בו ב־CubeMentor מעלה אתכם רמה וחושף את הסוד הבא של הקובייה. כמה סודות תצליחו לאסוף?",
        "סוד #{number}",
        "הסוד הבא: #{number}",
        "סוד חדש מסתתר כאן ומחכה להיחשף.",
        "צפה בסרטון לחשיפת סוד #{number}",
        "נחשף סוד חדש! (#{number})",
        "מגניב!",
        "אין סרטון זמין כרגע. נסו שוב בעוד כמה רגעים!",
        "חשפתם את כל הסודות בינתיים. המשיכו לסובב!",
    ],
    "es": [
        "Secretos del cubo",
        "{count, plural, =1{1 descubierto} other{{count} descubiertos}}",
        "Cada vídeo que ves en CubeMentor te sube de nivel y revela el siguiente secreto del cubo. ¿Cuántos podrás coleccionar?",
        "Secreto #{number}",
        "Próximo secreto: #{number}",
        "Aquí se esconde un secreto nuevo, esperando a ser revelado.",
        "Mira un vídeo para revelar el secreto #{number}",
        "¡Secreto desbloqueado! (#{number})",
        "¡Genial!",
        "Ahora mismo no hay ningún vídeo disponible. ¡Vuelve a intentarlo en un rato!",
        "Por ahora has descubierto todos los secretos. ¡Sigue girando!",
    ],
    "pt": [
        "Segredos do cubo",
        "{count, plural, =1{1 descoberto} other{{count} descobertos}}",
        "Cada vídeo que vê no CubeMentor faz subir o seu nível e revela o próximo segredo do cubo. Quantos consegue colecionar?",
        "Segredo #{number}",
        "Próximo segredo: #{number}",
        "Há um segredo novo escondido aqui, à espera de ser revelado.",
        "Veja um vídeo para revelar o segredo #{number}",
        "Segredo desbloqueado! (#{number})",
        "Fantástico!",
        "De momento não há nenhum vídeo disponível. Tente novamente daqui a pouco!",
        "Por agora já descobriu todos os segredos. Continue a rodar!",
    ],
    "pt_BR": [
        "Segredos do cubo",
        "{count, plural, =1{1 descoberto} other{{count} descobertos}}",
        "Cada vídeo que você assiste no CubeMentor faz você subir de nível e revela o próximo segredo do cubo. Quantos você consegue colecionar?",
        "Segredo #{number}",
        "Próximo segredo: #{number}",
        "Tem um segredo novo escondido aqui, esperando para ser revelado.",
        "Assista a um vídeo para revelar o segredo #{number}",
        "Segredo desbloqueado! (#{number})",
        "Incrível!",
        "Nenhum vídeo disponível agora. Tente de novo daqui a pouco!",
        "Por enquanto você descobriu todos os segredos. Continue girando!",
    ],
    "id": [
        "Rahasia Kubus",
        "{count, plural, other{{count} ditemukan}}",
        "Setiap video yang kamu tonton di CubeMentor menaikkan levelmu dan membuka rahasia kubus berikutnya. Berapa banyak yang bisa kamu kumpulkan?",
        "Rahasia #{number}",
        "Rahasia berikutnya: #{number}",
        "Ada rahasia baru yang tersembunyi di sini, menunggu untuk dibuka.",
        "Tonton video untuk membuka Rahasia #{number}",
        "Rahasia Terbuka! (#{number})",
        "Keren!",
        "Belum ada video yang tersedia. Coba lagi sebentar lagi!",
        "Untuk saat ini kamu sudah menemukan semua rahasia. Terus putar kubusmu!",
    ],
    "hi": [
        "क्यूब के राज़",
        "{count, plural, =1{1 खोजा गया} other{{count} खोजे गए}}",
        "CubeMentor में आप जो भी वीडियो देखते हैं, उससे आपका लेवल बढ़ता है और क्यूब का अगला राज़ खुलता है। आप कितने जमा कर सकते हैं?",
        "राज़ #{number}",
        "अगला राज़: #{number}",
        "यहाँ एक नया राज़ छिपा है, जो खुलने का इंतज़ार कर रहा है।",
        "राज़ #{number} खोलने के लिए एक वीडियो देखें",
        "राज़ खुल गया! (#{number})",
        "बहुत बढ़िया!",
        "अभी कोई वीडियो उपलब्ध नहीं है। थोड़ी देर बाद फिर कोशिश करें!",
        "फ़िलहाल आपने सारे राज़ खोज लिए हैं। क्यूब घुमाते रहें!",
    ],
    "fil": [
        "Mga Sikreto ng Cube",
        "{count, plural, one{{count} natuklasan} other{{count} natuklasan}}",
        "Bawat video na pinapanood mo sa CubeMentor ay nagpapataas ng level mo at nagbubukas ng susunod na sikreto ng cube. Ilan ang kaya mong kolektahin?",
        "Sikreto #{number}",
        "Susunod na sikreto: #{number}",
        "May bagong sikretong nakatago rito, naghihintay na mabunyag.",
        "Manood ng video para buksan ang Sikreto #{number}",
        "Nabuksan ang Sikreto! (#{number})",
        "Astig!",
        "Walang available na video ngayon. Subukan ulit mamaya!",
        "Natuklasan mo na ang lahat ng sikreto sa ngayon. Ituloy lang ang pag-cube!",
    ],
    "ar": [
        "أسرار المكعب",
        "{count, plural, zero{لم يُكتشف أي سرّ بعد} one{سرّ واحد مكتشف} two{سرّان مكتشفان} few{{count} أسرار مكتشفة} many{{count} سرًّا مكتشفًا} other{{count} سرّ مكتشف}}",
        "كل فيديو تشاهده في CubeMentor يرفع مستواك ويكشف السرّ التالي للمكعب. كم سرًّا يمكنك أن تجمع؟",
        "السرّ #{number}",
        "السرّ التالي: #{number}",
        "هنا يختبئ سرّ جديد ينتظر أن يُكشف.",
        "شاهد فيديو لتكشف السرّ #{number}",
        "انكشف سرّ جديد! (#{number})",
        "رائع!",
        "لا يوجد فيديو متاح الآن. حاول مرة أخرى بعد قليل!",
        "لقد اكتشفت كل الأسرار حتى الآن. واصل تدوير المكعب!",
    ],
    "fr": [
        "Secrets du cube",
        "{count, plural, =1{1 découvert} other{{count} découverts}}",
        f"Chaque vidéo que vous regardez dans CubeMentor vous fait monter de niveau et révèle le prochain secret du cube. Combien pourrez-vous en collectionner{NB}?",
        "Secret #{number}",
        f"Prochain secret{NB}: #{{number}}",
        "Un nouveau secret se cache ici, prêt à être révélé.",
        "Regardez une vidéo pour révéler le secret #{number}",
        f"Secret débloqué{NB}! (#{{number}})",
        f"Génial{NB}!",
        f"Aucune vidéo disponible pour le moment. Réessayez dans un petit moment{NB}!",
        f"Vous avez découvert tous les secrets pour l'instant. Continuez à tourner{NB}!",
    ],
    "de": [
        "Würfel-Geheimnisse",
        "{count, plural, =1{1 entdeckt} other{{count} entdeckt}}",
        "Jedes Video, das du in CubeMentor schaust, bringt dich ein Level weiter und enthüllt das nächste Würfel-Geheimnis. Wie viele kannst du sammeln?",
        "Geheimnis #{number}",
        "Nächstes Geheimnis: #{number}",
        "Hier versteckt sich ein neues Geheimnis und wartet darauf, enthüllt zu werden.",
        "Schau ein Video, um Geheimnis #{number} zu enthüllen",
        "Geheimnis enthüllt! (#{number})",
        "Super!",
        "Gerade ist kein Video verfügbar. Versuch es gleich noch einmal!",
        "Du hast vorerst alle Geheimnisse entdeckt. Dreh weiter!",
    ],
    "ru": [
        "Секреты кубика",
        "{count, plural, one{{count} секрет открыт} few{{count} секрета открыто} many{{count} секретов открыто} other{{count} секрета открыто}}",
        "Каждое видео, которое вы смотрите в CubeMentor, повышает ваш уровень и открывает следующий секрет кубика. Сколько вы сможете собрать?",
        "Секрет #{number}",
        "Следующий секрет: #{number}",
        "Здесь спрятан новый секрет, и он ждёт, когда его откроют.",
        "Посмотрите видео, чтобы открыть секрет #{number}",
        "Секрет открыт! (#{number})",
        "Круто!",
        "Сейчас нет доступных видео. Попробуйте чуть позже!",
        "Пока что все секреты открыты. Крутите дальше!",
    ],
    "pl": [
        "Sekrety kostki",
        "{count, plural, one{{count} odkryty} few{{count} odkryte} many{{count} odkrytych} other{{count} odkrytego}}",
        "Każdy film obejrzany w CubeMentor podnosi twój poziom i odkrywa kolejny sekret kostki. Ile uda ci się zebrać?",
        "Sekret #{number}",
        "Następny sekret: #{number}",
        "Tu ukrywa się nowy sekret, który czeka na odkrycie.",
        "Obejrzyj film, aby odkryć sekret #{number}",
        "Sekret odkryty! (#{number})",
        "Super!",
        "Teraz nie ma dostępnego filmu. Spróbuj ponownie za chwilę!",
        "Na razie wszystkie sekrety są odkryte. Kręć dalej!",
    ],
    "tr": [
        "Küp Sırları",
        "{count, plural, one{{count} keşfedildi} other{{count} keşfedildi}}",
        "CubeMentor'da izlediğin her video seviyeni yükseltir ve küpün bir sonraki sırrını açığa çıkarır. Kaç tane toplayabilirsin?",
        "Sır #{number}",
        "Sıradaki sır: #{number}",
        "Burada yeni bir sır saklanıyor ve açığa çıkmayı bekliyor.",
        "#{number} numaralı sırrı açmak için bir video izle",
        "Sır açığa çıktı! (#{number})",
        "Harika!",
        "Şu anda video yok. Biraz sonra tekrar dene!",
        "Şimdilik tüm sırları keşfettin. Çevirmeye devam!",
    ],
    "ja": [
        "キューブのひみつ",
        "{count, plural, other{{count}個発見}}",
        "CubeMentorで動画を見るたびにレベルアップして、キューブの次のひみつが明らかになります。いくつ集められるかな？",
        "ひみつ #{number}",
        "次のひみつ：#{number}",
        "新しいひみつがここに隠れていて、明かされるのを待っています。",
        "動画を見てひみつ #{number} を明かす",
        "ひみつ解放！（#{number}）",
        "すごい！",
        "今は見られる動画がありません。少したってからもう一度試してね！",
        "今のところ、すべてのひみつを見つけました。どんどん回そう！",
    ],
    "ko": [
        "큐브의 비밀",
        "{count, plural, other{{count}개 발견}}",
        "CubeMentor에서 동영상을 볼 때마다 레벨이 오르고 큐브의 다음 비밀이 공개돼요. 몇 개나 모을 수 있을까요?",
        "비밀 #{number}",
        "다음 비밀: #{number}",
        "새로운 비밀이 여기 숨어서 공개되기를 기다리고 있어요.",
        "동영상을 보고 비밀 #{number} 공개하기",
        "비밀 공개! (#{number})",
        "멋져요!",
        "지금은 볼 수 있는 동영상이 없어요. 잠시 후 다시 시도해 주세요!",
        "지금까지의 비밀을 모두 찾았어요. 계속 돌려 보세요!",
    ],
    "zh": [
        "魔方秘密",
        "{count, plural, other{已发现 {count} 个}}",
        "在 CubeMentor 中每观看一个视频，你就会升一级，并揭开魔方的下一个秘密。你能收集多少个？",
        "秘密 #{number}",
        "下一个秘密：#{number}",
        "这里藏着一个新秘密，正等着被揭开。",
        "观看视频，揭开秘密 #{number}",
        "秘密已解锁！（#{number}）",
        "太棒了！",
        "现在没有可用的视频，请稍后再试！",
        "你已经发现了目前所有的秘密。继续转起来吧！",
    ],
    "zh_TW": [
        "魔術方塊祕密",
        "{count, plural, other{已發現 {count} 個}}",
        "在 CubeMentor 中每觀看一部影片，你就會升一級，並揭開魔術方塊的下一個祕密。你能收集多少個？",
        "祕密 #{number}",
        "下一個祕密：#{number}",
        "這裡藏著一個新祕密，正等著被揭開。",
        "觀看影片，揭開祕密 #{number}",
        "祕密已解鎖！（#{number}）",
        "太棒了！",
        "目前沒有可用的影片，請稍後再試！",
        "你已經發現了目前所有的祕密。繼續轉起來吧！",
    ],
    "vi": [
        "Bí mật khối lập phương",
        "{count, plural, other{Đã khám phá {count}}}",
        "Mỗi video bạn xem trong CubeMentor giúp bạn lên cấp và hé lộ bí mật tiếp theo của khối lập phương. Bạn sưu tầm được bao nhiêu?",
        "Bí mật #{number}",
        "Bí mật tiếp theo: #{number}",
        "Một bí mật mới đang ẩn ở đây, chờ được hé lộ.",
        "Xem video để hé lộ Bí mật #{number}",
        "Đã mở khóa bí mật! (#{number})",
        "Tuyệt vời!",
        "Hiện chưa có video nào. Hãy thử lại sau ít phút nhé!",
        "Bạn đã khám phá tất cả bí mật hiện có. Tiếp tục xoay nào!",
    ],
    "my": [
        "ကုဗ လျှို့ဝှက်ချက်များ",
        "{count, plural, other{{count} ခု တွေ့ပြီး}}",
        "CubeMentor မှာ ဗီဒီယိုတစ်ခု ကြည့်တိုင်း သင့်အဆင့် တက်ပြီး ကုဗရဲ့ နောက်ထပ် လျှို့ဝှက်ချက်တစ်ခု ပေါ်လာပါမယ်။ ဘယ်နှစ်ခု စုဆောင်းနိုင်မလဲ။",
        "လျှို့ဝှက်ချက် #{number}",
        "နောက်လျှို့ဝှက်ချက်: #{number}",
        "လျှို့ဝှက်ချက်အသစ်တစ်ခု ဒီမှာ ပုန်းနေပြီး ဖော်ထုတ်ခံရဖို့ စောင့်နေပါတယ်။",
        "လျှို့ဝှက်ချက် #{number} ကို ဖော်ထုတ်ရန် ဗီဒီယိုကြည့်ပါ",
        "လျှို့ဝှက်ချက် ပွင့်သွားပြီ! (#{number})",
        "အရမ်းမိုက်တယ်!",
        "လောလောဆယ် ဗီဒီယို မရနိုင်သေးပါ။ ခဏနေမှ ပြန်ကြိုးစားပါ!",
        "လောလောဆယ် လျှို့ဝှက်ချက်အားလုံးကို ရှာတွေ့ပြီးပါပြီ။ ဆက်လှည့်ပါ!",
    ],
    "bn": [
        "কিউবের রহস্য",
        "{count, plural, one{{count}টি আবিষ্কৃত} other{{count}টি আবিষ্কৃত}}",
        "CubeMentor-এ আপনি যে ভিডিওই দেখেন, প্রতিটিতে আপনার লেভেল বাড়ে আর কিউবের পরের রহস্য খুলে যায়। আপনি কতগুলো জমাতে পারবেন?",
        "রহস্য #{number}",
        "পরের রহস্য: #{number}",
        "এখানে একটি নতুন রহস্য লুকিয়ে আছে, প্রকাশের অপেক্ষায়।",
        "রহস্য #{number} খুলতে একটি ভিডিও দেখুন",
        "রহস্য খুলে গেছে! (#{number})",
        "দারুণ!",
        "এখন কোনো ভিডিও নেই। একটু পরে আবার চেষ্টা করুন!",
        "আপাতত আপনি সব রহস্য খুঁজে পেয়েছেন। ঘোরাতে থাকুন!",
    ],
    "tt": [
        "Куб серләре",
        "{count, plural, other{{count} ачылды}}",
        "CubeMentor-да караган һәр видео сезне яңа дәрәҗәгә күтәрә һәм кубның чираттагы серен ача. Сез ничәсен җыя алырсыз?",
        "Сер #{number}",
        "Киләсе сер: #{number}",
        "Монда яңа сер яшеренгән, ул ачылуын көтә.",
        "Сер #{number} ачу өчен видео карагыз",
        "Сер ачылды! (#{number})",
        "Шәп!",
        "Хәзергә видео юк. Бераздан тагын тырышып карагыз!",
        "Әлегә барлык серләр дә ачылды. Әйләндерүне дәвам итегез!",
    ],
}


def update_arb(tag):
    path = os.path.join(ARB_DIR, f"app_{tag}.arb")
    with open(path, encoding="utf-8") as f:
        arb = json.load(f)
    for key in [k for k in arb if k.lstrip("@").startswith(PREFIX)]:
        del arb[key]
    ui = UI[tag]
    assert len(ui) == len(UI_KEYS), tag
    for key, text in zip(UI_KEYS, ui):
        arb[key] = text
        if tag == "en":
            meta = {"description": META[key]}
            if key in PLACEHOLDERS:
                meta["placeholders"] = {PLACEHOLDERS[key]: {"type": "int"}}
            arb[f"@{key}"] = meta
    for i, (en, he) in enumerate(FACTS, start=1):
        key = f"{PREFIX}{i}"
        arb[key] = he if tag == "he" else en
        if tag == "en":
            arb[f"@{key}"] = {
                "description": f"Cube Secret #{i} of the ranked fun-facts album (1 = most mind-blowing)."
            }
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(json.dumps(arb, ensure_ascii=False, indent=2))
        f.write("\n")


def write_dart():
    cases = "\n".join(
        f"    {i} => l10n.{PREFIX}{i}," for i in range(1, len(FACTS) + 1)
    )
    code = f"""// GENERATED by tool/gen_cube_secrets.py. Do not edit by hand.

import '../l10n/generated/app_localizations.dart';

/// How many cube secrets exist. Never shown to the user: the album only
/// shows what was revealed so far plus the next mystery card.
const int kCubeSecretCount = {len(FACTS)};

/// The text of cube secret [number] (1-based; #1 is the most
/// mind-blowing) in the current language.
String cubeSecretText(AppLocalizations l10n, int number) => switch (number) {{
{cases}
    _ => throw RangeError.range(number, 1, kCubeSecretCount, 'number'),
  }};
"""
    os.makedirs(os.path.dirname(DART_OUT), exist_ok=True)
    with open(DART_OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write(code)
    subprocess.run(["dart", "format", DART_OUT], check=True, shell=os.name == "nt")


def main():
    tags = sorted(
        f[4:-4] for f in os.listdir(ARB_DIR) if f.startswith("app_") and f.endswith(".arb")
    )
    missing = set(tags) - set(UI)
    assert not missing, f"no UI translations for {missing}"
    for tag in tags:
        update_arb(tag)
    write_dart()
    print(f"Updated {len(tags)} ARB files with {len(FACTS)} secrets.")


if __name__ == "__main__":
    main()
