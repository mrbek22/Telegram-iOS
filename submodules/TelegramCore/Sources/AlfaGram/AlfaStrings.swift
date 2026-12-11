import Foundation

/// AlfaGram's own texts follow the Telegram in-app language (not the iOS system language).
/// The source strings are Uzbek (Latin); English and Russian translations are looked up here.
/// Any other language falls back to English; Uzbek keeps the source (Cyrillic when `cyrillicUi`).
public enum AlfaStrings {
    public enum Lang {
        case uz
        case en
        case ru
    }

    private static let lock = NSLock()
    private static var _languageCode: String = "en"

    /// Set from the presentation strings whenever the Telegram language changes.
    public static var languageCode: String {
        get {
            lock.lock()
            defer { lock.unlock() }
            return _languageCode
        }
        set {
            lock.lock()
            _languageCode = newValue
            lock.unlock()
        }
    }

    public static var lang: Lang {
        let code = languageCode.lowercased()
        if code.hasPrefix("uz") {
            return .uz
        }
        for prefix in ["ru", "uk", "be", "kk", "ky", "tg"] {
            if code.hasPrefix(prefix) {
                return .ru
            }
        }
        return .en
    }

    /// Translation only (no Cyrillic conversion). Unknown strings are returned unchanged.
    public static func tr(_ uz: String) -> String {
        switch lang {
        case .uz:
            return uz
        case .en:
            return table[uz]?.0 ?? uz
        case .ru:
            return table[uz]?.1 ?? uz
        }
    }

    /// Picks one of three explicit variants (for texts built from parts).
    public static func pick(uz: String, en: String, ru: String) -> String {
        switch lang {
        case .uz:
            return uz
        case .en:
            return en
        case .ru:
            return ru
        }
    }

    /// `tr` + replaces `{0}`, `{1}`… with the arguments.
    public static func f(_ uz: String, _ args: String...) -> String {
        var result = tr(uz)
        for (i, arg) in args.enumerated() {
            result = result.replacingOccurrences(of: "{\(i)}", with: arg)
        }
        return result
    }

    private static let table: [String: (String, String)] = [
        // Settings screen
        "XABARLAR": ("MESSAGES", "СООБЩЕНИЯ"),
        "O'chirilgan xabarlarni saqlash": ("Keep deleted messages", "Сохранять удалённые сообщения"),
        "Tahrir tarixini saqlash": ("Keep edit history", "Сохранять историю правок"),
        "Xabar menyusida «ID nusxalash»": ("«Copy ID» in message menu", "«Копировать ID» в меню сообщения"),
        "GHOST REJIM": ("GHOST MODE", "РЕЖИМ ПРИЗРАКА"),
        "Onlayn ko'rinmaslik": ("Hide online status", "Не показывать «в сети»"),
        "«Yozyapti...» ni yubormaslik": ("Don't send «typing…»", "Не отправлять «печатает…»"),
        "O'qilganini bildirmaslik": ("Don't send read receipts", "Не отмечать прочитанным"),
        "XAVFSIZLIK": ("SECURITY", "БЕЗОПАСНОСТЬ"),
        "Shubhali havolalardan ogohlantirish": ("Warn about suspicious links", "Предупреждать о подозрительных ссылках"),
        "Soxta bank, Click, Payme yoki Telegram saytlari, APK yuklovchi va «sovg'a» va'da qiluvchi havolalarni ochishdan oldin ogohlantiradi.": ("Warns before opening fake bank, Click, Payme or Telegram sites, APK downloads and links promising «gifts».", "Предупреждает перед открытием поддельных сайтов банков, Click, Payme или Telegram, загрузок APK и ссылок с обещанием «подарков»."),
        "CHATLAR": ("CHATS", "ЧАТЫ"),
        "Story'lar qatorini yashirish": ("Hide stories row", "Скрыть ряд историй"),
        "Hammasini ovozsiz yuborish": ("Send everything silently", "Отправлять всё без звука"),
        "Dumaloq video qaysi kamerada yozilsin?": ("Which camera for the round video?", "Какой камерой снимать видеосообщение?"),
        "Old kamera (selfi)": ("Front camera (selfie)", "Фронтальная камера (селфи)"),
        "Orqa kamera": ("Back camera", "Основная камера"),

        // Chat lock
        "MAXFIYLIK": ("PRIVACY", "КОНФИДЕНЦИАЛЬНОСТЬ"),
        "Chatni qulflash: chatlar ro'yxatida chatni bosib turing → «Chatni qulflash». Qulflangan chat Face ID yoki telefon paroli bilan ochiladi va xabarlari ro'yxatda ko'rinmaydi.": ("Chat lock: in the chat list, press and hold a chat → «Lock chat». A locked chat opens with Face ID or the phone passcode, and its messages are hidden in the list.", "Блокировка чата: в списке чатов удерживайте чат → «Заблокировать чат». Заблокированный чат открывается по Face ID или коду телефона, а его сообщения скрыты в списке."),
        "Qulflangan chatni ochish": ("Open the locked chat", "Открыть заблокированный чат"),
        "🔒 Qulflangan chat": ("🔒 Locked chat", "🔒 Заблокированный чат"),
        "Chatni qulflash": ("Lock chat", "Заблокировать чат"),
        "Qulfni olib tashlash": ("Unlock chat", "Снять блокировку"),
        "Chat qulfini olib tashlash": ("Remove the chat lock", "Снять блокировку чата"),
        "Chat qulfdan chiqarildi": ("Chat unlocked", "Блокировка чата снята"),
        "Chat qulflandi: ochish uchun Face ID yoki parol so'raladi": ("Chat locked: Face ID or the passcode is needed to open it", "Чат заблокирован: для открытия нужен Face ID или код"),
        "Hammasini belgilash": ("Select all", "Выбрать все"),
        "Yangi xabar": ("New message", "Новое сообщение"),
        "AlfaGram haqida": ("About AlfaGram", "Об AlfaGram"),
        "Chatni eksport qilish": ("Export chat", "Экспорт чата"),
        "Boshiga o'tish": ("Go to the beginning", "В начало чата"),
        "Rasmlar": ("Photos", "Фото"),
        "Qo'ng'iroq qilinsinmi?": ("Call?", "Позвонить?"),
        "Video qo'ng'iroq qilinsinmi?": ("Video call?", "Видеозвонок?"),
        "Qo'ng'iroq qilish": ("Call", "Позвонить"),
        "Qo'ng'iroqdan oldin so'rash": ("Confirm before calling", "Подтверждать звонок"),
        "Tasodifan bosib, qo'ng'iroq qilib yubormaysiz": ("No more accidental calls", "Больше никаких случайных звонков"),
        "Galereyadan video": ("Video from gallery", "Видео из галереи"),
        "Videolar": ("Videos", "Видео"),
        "Chatni eksport qilish: oxirgi 5000 tagacha xabar. Formatni tanlang.": ("Export chat: up to the latest 5000 messages. Choose a format.", "Экспорт чата: до 5000 последних сообщений. Выберите формат."),
        "HTML sahifa": ("HTML page", "HTML-страница"),
        "Matn fayl (TXT)": ("Text file (TXT)", "Текстовый файл (TXT)"),
        "Eksport qilish uchun xabar topilmadi.": ("No messages to export.", "Нет сообщений для экспорта."),
        "AlfaGram eksporti": ("AlfaGram export", "Экспорт AlfaGram"),
        "[Rasm]": ("[Photo]", "[Фото]"),
        "[Video]": ("[Video]", "[Видео]"),
        "[Ovozli xabar]": ("[Voice message]", "[Голосовое сообщение]"),
        "[Dumaloq video]": ("[Video message]", "[Видеосообщение]"),
        "[Stiker]": ("[Sticker]", "[Стикер]"),
        "[Fayl]": ("[File]", "[Файл]"),
        "[Xizmat xabari]": ("[Service message]", "[Служебное сообщение]"),
        "[Media]": ("[Media]", "[Медиа]"),
        "Vaqtincha to'xtatish": ("Pause", "Приостановить"),
        "Qayta yoqish": ("Resume", "Возобновить"),
        "Bildirishnoma kelmaydi": ("No notifications", "Без уведомлений"),
        "Bildirishnomalar o'chiq": ("Notifications are off", "Уведомления выключены"),
        "Har safar so'rash": ("Ask every time", "Спрашивать каждый раз"),
        "Doim old": ("Always front", "Всегда фронтальная"),
        "Doim orqa": ("Always back", "Всегда основная"),
        "Doim old kamera": ("Always the front camera", "Всегда фронтальная камера"),
        "Doim orqa kamera": ("Always the back camera", "Всегда основная камера"),
        "Dumaloq video qaysi kamerada boshlansin?": ("Which camera should round videos start with?", "С какой камеры начинать видеосообщения?"),
        "Hikoya qo'shish": ("Add story", "Добавить историю"),
        "QR kodni skanerlash": ("Scan QR code", "Сканировать QR-код"),
        "Asboblar": ("Tools", "Инструменты"),
        "Ko'rinish": ("Appearance", "Оформление"),
        "Keshni tozalash": ("Clear cache", "Очистить кэш"),
        "Ro'yxatning oxiriga o'tish": ("Go to the end of the list", "В конец списка"),

        // AlfaGram settings: one-line explanations under the switches
        "Suhbatdosh o'chirgan xabar sizda 🗑 belgisi bilan qoladi": ("A message the other person deletes stays with you, marked 🗑", "Удалённое собеседником сообщение останется у вас с отметкой 🗑"),
        "Tahrirlangan xabarni bosib turing → «Tahrir tarixi»": ("Press and hold an edited message → «Edit history»", "Удерживайте изменённое сообщение → «История правок»"),
        "Xabarni bosib turganda ID'ni nusxalash bandi": ("A «Copy ID» item when you press and hold a message", "Пункт «Копировать ID» при удержании сообщения"),
        "Hech kim sizni onlayn holatda ko'rmaydi": ("No one sees you online", "Никто не видит вас в сети"),
        "Suhbatdosh siz yozayotganingizni ko'rmaydi": ("Others don't see that you're typing", "Собеседник не видит, что вы печатаете"),
        "Xabarni o'qiganingiz yuboruvchiga bildirilmaydi": ("The sender isn't told you read the message", "Отправитель не узнает, что вы прочитали"),
        "Chatlar ro'yxati tepasidagi ko'z belgisi uchala Ghost sozlamasini bir bosishda yoqadi.": ("The eye at the top of the chat list turns all three Ghost settings on with one tap.", "Глаз вверху списка чатов включает все три настройки призрака одним нажатием."),
        "Soxta bank, Click, Payme, Telegram saytlari va APK havolalari": ("Fake bank, Click, Payme, Telegram sites and APK links", "Поддельные сайты банков, Click, Payme, Telegram и ссылки на APK"),
        "Chatlar ro'yxati tepasidagi story qatori": ("The stories row above the chat list", "Ряд историй над списком чатов"),
        "Xabarlaringiz qabul qiluvchida tovushsiz keladi": ("Your messages arrive without a sound", "Ваши сообщения приходят без звука"),
        "O'zbek tili tanlanganda ilova kirillda": ("With Uzbek selected, the app is in Cyrillic", "При выбранном узбекском — интерфейс на кириллице"),
        "Lotincha matn kirillga o'girib yuboriladi": ("Latin text is sent converted to Cyrillic", "Текст латиницей отправляется кириллицей"),

        // What AlfaGram can do (first-launch list)
        "AlfaGram imkoniyatlari": ("What AlfaGram can do", "Возможности AlfaGram"),
        "Tushunarli!": ("Got it!", "Понятно!"),
        "Onlayn ko'rinmasdan o'qing: «yozyapti» va «o'qildi» yuborilmaydi. Chatlar ro'yxati tepasidagi ko'z belgisi bilan bir bosishda yoqing.": ("Read without appearing online: no «typing…» and no read receipts. Turn it on with one tap on the eye at the top of the chat list.", "Читайте, не появляясь в сети: «печатает…» и отметки о прочтении не отправляются. Включается одним нажатием на глаз вверху списка чатов."),
        "Tahrirlangan xabarni bosib turing → «Tahrir tarixi» — barcha oldingi matnlarni ko'rasiz.": ("Press and hold an edited message → «Edit history» to see every earlier version.", "Удерживайте изменённое сообщение → «История правок» — увидите все прежние версии."),
        "Chat qulfi": ("Chat lock", "Блокировка чатов"),
        "Chatni bosib turing → «Chatni qulflash». U Face ID yoki parol bilan ochiladi, xabarlari ro'yxatda va bildirishnomada ko'rinmaydi.": ("Press and hold a chat → «Lock chat». It opens with Face ID or the passcode, and its messages are hidden in the list and notifications.", "Удерживайте чат → «Заблокировать чат». Он открывается по Face ID или коду, а его сообщения скрыты в списке и уведомлениях."),
        "10 ta akkaunt": ("10 accounts", "10 аккаунтов"),
        "Dumaloq video kamerasi": ("Round video camera", "Камера для видеосообщений"),
        "Dumaloq video tugmasini bosib turing — old yoki orqa kamerani tanlaysiz, yozuv qo'lsiz davom etadi.": ("Hold the round video button to pick the front or back camera; recording then continues hands-free.", "Удерживайте кнопку видеосообщения — выберите фронтальную или основную камеру, запись продолжится без рук."),
        "Soxta bank, Click, Payme yoki Telegram saytlari va «sovg'a» va'da qiluvchi havolalarni ochishdan oldin ogohlantiramiz.": ("We warn you before opening fake bank, Click, Payme or Telegram sites and links that promise a «gift».", "Предупреждаем перед открытием поддельных сайтов банков, Click, Payme, Telegram и ссылок с «подарками»."),
        "O'zbekcha va kirillcha": ("Uzbek, Latin and Cyrillic", "Узбекский: латиница и кириллица"),
        "Ilova o'zbek tilida, xohlasangiz kirillda. Lotincha yozganingizni kirillda yuborish ham mumkin.": ("The app speaks Uzbek, in Cyrillic too if you like. Text typed in Latin can be sent in Cyrillic.", "Приложение на узбекском, по желанию — кириллицей. Набранное латиницей можно отправлять кириллицей."),
        "Hammasi bir joyda": ("All in one place", "Всё в одном месте"),
        "Barcha imkoniyatlarni Sozlamalar → AlfaGram bo'limida yoqib-o'chirasiz.": ("Turn every feature on or off in Settings → AlfaGram.", "Все функции включаются и выключаются в Настройках → AlfaGram."),
        "Bot token bilan kirish": ("Log in with a bot token", "Войти по токену бота"),
        "Orqaga": ("Back", "Назад"),
        "Dumaloq video": ("Round video", "Видеосообщение"),

        "Yangi alifbo (Ş Ç Ö Ğ)": ("New Uzbek alphabet (Ş Ç Ö Ğ)", "Новый узбекский алфавит (Ş Ç Ö Ğ)"),
        "O'zbek tili tanlanganda ilova yangi lotin alifbosida": ("With Uzbek selected, the app uses the new Latin alphabet", "При узбекском языке приложение на новой латинице"),
        "Yangi alifboda yuborilsin": ("Send in the new alphabet", "Отправлять на новом алфавите"),
        "sh, ch, o', g' → ş, ç, ö, ğ bo'lib ketadi": ("sh, ch, o', g' are sent as ş, ç, ö, ğ", "sh, ch, o', g' отправляются как ş, ç, ö, ğ"),
        "Video 1 daqiqadan uzun. Dumaloq video faqat 1 daqiqagacha bo'lgan videodan qilinadi.": ("The video is longer than 1 minute. A round video can only be made from a video up to 1 minute long.", "Видео длиннее 1 минуты. Видеосообщение можно сделать только из видео до 1 минуты."),
        "Tizimga kirish": ("Log In", "Войти"),
        "Bot rejimi cheklangan: chatlar ro'yxati va eski xabarlar ko'rinmaydi": ("Bot mode is limited: the chat list and history are not shown", "Режим бота ограничен: список чатов и история не показываются"),
        "Tokenni @BotFather beradi: /newbot yoki /token buyrug'i.": ("@BotFather gives the token: the /newbot or /token command.", "Токен выдаёт @BotFather: команда /newbot или /token."),
        "Serverga ulanish hali tayyor emas. Birozdan keyin qayta urinib ko'ring.": ("Not connected to the server yet. Try again in a moment.", "Подключение к серверу ещё не готово. Попробуйте чуть позже."),
        "Token noto'g'ri. U 123456789:ABCdef... ko'rinishida bo'ladi.": ("Invalid token. It looks like 123456789:ABCdef...", "Неверный токен. Он выглядит как 123456789:ABCdef..."),
        "Token noto'g'ri yoki bekor qilingan.": ("The token is invalid or revoked.", "Токен неверный или отозван."),
        "Urinishlar juda ko'p. Birozdan keyin qayta urinib ko'ring.": ("Too many attempts. Try again later.", "Слишком много попыток. Попробуйте позже."),
        "Kirib bo'lmadi": ("Couldn't log in", "Не удалось войти"),
        "Hammasi": ("All", "Все"),
        "Belgilarni olib tashlash": ("Deselect all", "Снять выделение"),
        "TIL": ("LANGUAGE", "ЯЗЫК"),
        "Kirill alifbosi (Ўзбекча)": ("Cyrillic script (Ўзбекча)", "Кириллица (Ўзбекча)"),
        "Lotincha yozsam, kirillda yuborilsin": ("Send Uzbek Latin text as Cyrillic", "Отправлять узбекскую латиницу кириллицей"),
        "O'zbek tili tanlangan bo'lsa, ilova kirillda ko'rinadi. Tilni Sozlamalar → Til bo'limidan tanlang.": ("With Uzbek selected, the app is shown in Cyrillic. Choose the language in Settings → Language.", "Если выбран узбекский, приложение отображается кириллицей. Язык выбирается в Настройки → Язык."),
        "Hisoblar": ("Accounts", "Аккаунты"),

        // Settings / profile entries
        "Mening AlfaGram havolam": ("My AlfaGram link", "Моя ссылка AlfaGram"),
        "Havolani nusxalash": ("Copy link", "Копировать ссылку"),
        "Ulashish": ("Share", "Поделиться"),
        "Kartochka sifatida ulashish": ("Share as a card", "Поделиться карточкой"),
        "QR'ni rasmlarga saqlash": ("Save QR to Photos", "Сохранить QR в Фото"),
        "Shaxsiy havola uchun avval username qo'ying.": ("Set a username first to get your personal link.", "Чтобы получить личную ссылку, сначала задайте имя пользователя."),
        "Username qo'yish": ("Set username", "Задать имя пользователя"),
        "Havola nusxalandi": ("Link copied", "Ссылка скопирована"),
        "Ghost rejim yoqildi: onlayn, «yozyapti» va «o'qildi» yashirin": ("Ghost mode on: online, «typing» and «read» are hidden", "Режим призрака включён: «в сети», «печатает» и «прочитано» скрыты"),
        "Ghost rejim o'chirildi": ("Ghost mode off", "Режим призрака выключен"),
        "Rasmlarga saqlandi": ("Saved to Photos", "Сохранено в Фото"),
        "Yordam guruhi": ("Help group", "Группа поддержки"),
        "Ro'yxatdan o'tgan": ("Registered", "Регистрация"),

        // Chat list tabs
        "Shaxsiy": ("Personal", "Личные"),
        "Guruhlar": ("Groups", "Группы"),
        "Kanallar": ("Channels", "Каналы"),
        "Botlar": ("Bots", "Боты"),
        "O'qilmagan": ("Unread", "Непрочитанные"),

        // Greeting
        "Xayrli tong": ("Good morning", "Доброе утро"),
        "Xayrli kun": ("Good afternoon", "Добрый день"),
        "Xayrli kech": ("Good evening", "Добрый вечер"),
        "Xayrli tun": ("Good night", "Доброй ночи"),

        // Onboarding
        "Ghost rejim": ("Ghost mode", "Режим призрака"),
        "Havola himoyasi": ("Link protection", "Защита от ссылок"),

        // Logs

        // Message menu
        "ID nusxalash": ("Copy ID", "Копировать ID"),
        "Lotinga o'girish": ("Convert to Latin", "В латиницу"),
        "Kirillga o'girish": ("Convert to Cyrillic", "В кириллицу"),
        "Lotin alifbosida": ("In Latin script", "Латиницей"),
        "Kirill alifbosida": ("In Cyrillic script", "Кириллицей"),
        "Nusxalash": ("Copy", "Копировать"),
        "Tahrir tarixi": ("Edit history", "История правок"),
        "Hozirgi:": ("Current:", "Сейчас:"),
        "{0} gacha:": ("Before {0}:", "До {0}:"),

        // Link guard
        "⚠️ Shubhali havola": ("⚠️ Suspicious link", "⚠️ Подозрительная ссылка"),
        "Ochmaslik": ("Don't open", "Не открывать"),
        "Baribir ochish": ("Open anyway", "Всё равно открыть"),
        "Havola dastur (APK) yuklab beradi": ("The link downloads an app (APK)", "Ссылка скачивает приложение (APK)"),
        "Manzil boshqa alifbo harflari bilan niqoblangan ({0})": ("The address is disguised with letters from another alphabet ({0})", "Адрес замаскирован буквами другого алфавита ({0})"),
        "Manzil sayt nomi emas, raqamli IP": ("The address is a numeric IP, not a site name", "Адрес — числовой IP, а не имя сайта"),
        "Sayt o'zini «{0}» qilib ko'rsatyapti, lekin rasmiy manzil emas ({1})": ("The site pretends to be «{0}» but isn't its official address ({1})", "Сайт выдаёт себя за «{0}», но это не официальный адрес ({1})"),
        "Sovg'a/bonus/premium va'da qiluvchi shubhali sayt": ("Suspicious site promising a gift/bonus/premium", "Подозрительный сайт, обещающий подарок/бонус/премиум"),
        "\nBunday saytlar Telegram akkauntingiz, karta ma'lumotlaringiz yoki SMS kodingizni o'g'irlashi mumkin. Kodni hech kimga bermang.": ("\nSuch sites can steal your Telegram account, card details or SMS code. Never share your code with anyone.", "\nТакие сайты могут украсть ваш аккаунт Telegram, данные карты или SMS-код. Никому не сообщайте код."),
    ]
}
