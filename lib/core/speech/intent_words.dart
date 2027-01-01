/// Turns what was said in one of the app's other languages into the English key words that `IntentParser` knows.
/// Plain word lists on the device, like the parser itself. "word*" also matches longer forms of the word.
library;

const _words = <String, Map<String, String>>{
  'es': {
    'period': 'periodo|período|regla|menstruación|menstruacion', 'started': 'empezó|empezo|comenzó|comenzo|empezado|inició|me vino|me bajó|me bajo|llegó|ha llegado',
    'ended': 'terminó|termino|terminado|acabó|acabo|se fue', 'yesterday': 'ayer|anoche', 'day before yesterday': 'anteayer|antier|antes de ayer', 'when': 'cuándo|cuando', 'next': 'próxima|próximo|proxima|proximo|siguiente',
    'how many days': 'cuántos días|cuantos dias|cuántos dias', 'remind': 'recuérdame|recuerdame|recordar*|avísame|avisame|recordatorio', 'sound': 'sonido|tono', 'private mode': 'modo privado', 'report': 'informe|resumen|reporte',
    'spotting': 'manchado', 'flow': 'flujo|sangrado', 'very heavy': 'muy abundante', 'heavy': 'abundante|fuerte', 'medium': 'medio|moderado|normal', 'light': 'ligero|leve|poco',
    'cramps': 'cólico*|colico*|calambre*', 'headache': 'dolor de cabeza|me duele la cabeza|migraña', 'back pain': 'dolor de espalda|me duele la espalda', 'bloating': 'hinchazón|hinchada', 'acne': 'acné|granos', 'fatigue': 'fatiga|agotada', 'nausea': 'náusea*|nausea*', 'breast': 'pechos|senos', 'dizzy': 'maread*|mareo*',
    'feel happy': 'feliz|contenta|contento', 'feel calm': 'tranquil*|calmad*', 'feel energetic': 'con energía|enérgic*', 'feel emotional': 'sensible|emotiv*', 'feel sad': 'triste', 'feel angry': 'irritad*|enojad*|enfadad*', 'feel stressed': 'estresad*|ansios*|estrés', 'feel tired': 'cansad*|sueño',
    'open': 'abre|abrir|muestra|muéstrame|mostrar|ver', 'calendar': 'calendario', 'insights': 'estadística*|análisis', 'settings': 'ajustes|configuración', 'reminders': 'recordatorios', 'home': 'inicio', 'today': 'hoy',
    'undo': 'deshacer|deshaz', 'cancel': 'cancelar|cancela', 'save': 'guardar|guarda', 'repeat': 'repite|repetir', 'help': 'ayuda', 'go back': 'atrás|volver', 'stop speaking': 'silencio|cállate|deja de hablar', 'yes': 'sí|si|vale|claro',
    'days': 'días|dias', 'day': 'día|dia', 'before': 'antes', 'morning': 'de la mañana', 'afternoon': 'de la tarde', 'at night': 'de la noche', 'at': 'a las|a la',
    '1': 'un|una|uno', '2': 'dos', '3': 'tres', '4': 'cuatro', '5': 'cinco', '6': 'seis', '7': 'siete', '8': 'ocho', '9': 'nueve', '10': 'diez',
  },
  'fr': {
    'period': 'règles|regles|menstruations', 'started': 'commencé|commence|débuté|arrivées|sont arrivées|eu mes', 'ended': 'terminé*|fini*|sont finies|arrêtées', 'yesterday': 'hier|hier soir', 'day before yesterday': 'avant hier|avant-hier',
    'when': 'quand', 'next': 'prochaines|prochaine|prochain', 'how many days': 'combien de jours', 'remind': 'rappelle*|rappel|préviens*', 'sound': 'son|sonnerie', 'private mode': 'mode privé', 'report': 'rapport|résumé|bilan',
    'spotting': 'spotting|pertes légères', 'flow': 'flux|saignement*', 'very heavy': 'très abondant*', 'heavy': 'abondant*', 'medium': 'moyen*|modéré*|normal', 'light': 'léger|légers|faible',
    'cramps': 'crampe*|mal au ventre', 'headache': 'mal à la tête|mal de tête|migraine', 'back pain': 'mal au dos|mal de dos', 'bloating': 'ballonné*|ballonnement*', 'acne': 'acné|boutons', 'fatigue': 'épuisé*', 'nausea': 'nausée*', 'breast': 'seins|poitrine', 'dizzy': 'vertige*|tête qui tourne',
    'feel happy': 'heureuse|heureux|contente|content', 'feel calm': 'calme|détendue|détendu', 'feel energetic': 'énergique|pleine d énergie|en forme', 'feel emotional': 'émotive|sensible', 'feel sad': 'triste', 'feel angry': 'irritée|énervée|en colère', 'feel stressed': 'stressée|stressé|anxieuse|stress', 'feel tired': 'fatiguée|fatigué|sommeil',
    'open': 'ouvre|ouvrir|montre|montre moi|affiche', 'calendar': 'calendrier', 'insights': 'statistiques|analyses', 'settings': 'paramètres|réglages', 'reminders': 'rappels', 'home': 'accueil', 'today': 'aujourd hui',
    'undo': 'annule ça|défaire', 'cancel': 'annuler|annule', 'save': 'enregistrer|enregistre', 'repeat': 'répète|répéter', 'help': 'aide', 'go back': 'retour|reviens', 'stop speaking': 'silence|arrête de parler|tais toi', 'yes': 'oui|d accord', 'no': 'non',
    'days': 'jours', 'day': 'jour', 'before': 'avant', 'morning': 'du matin', 'afternoon': 'de l après midi|de l après-midi', 'evening': 'du soir', 'at': 'à', 'o clock': 'heures|heure|h',
    '1': 'un|une', '2': 'deux', '3': 'trois', '4': 'quatre', '5': 'cinq', '6': 'six', '7': 'sept', '8': 'huit', '9': 'neuf', '10': 'dix',
  },
  'de': {
    'period': 'periode|regelblutung|regel|tage bekommen|menstruation', 'started': 'begonnen|angefangen|gekommen|bekommen|fing an|begann|hat gestartet', 'ended': 'beendet|vorbei|zu ende|aufgehört', 'yesterday': 'gestern|gestern abend', 'day before yesterday': 'vorgestern',
    'when': 'wann', 'next': 'nächste*', 'how many days': 'wie viele tage', 'remind': 'erinner*|erinnerung', 'sound': 'ton|klang|klingelton', 'private mode': 'privatmodus|privater modus', 'report': 'bericht|zusammenfassung',
    'spotting': 'schmierblutung*', 'flow': 'blutung*|blutfluss', 'very heavy': 'sehr stark*', 'heavy': 'stark*', 'medium': 'mittel*|normal', 'light': 'leicht*|schwach*',
    'cramps': 'krämpfe|krampf|bauchschmerzen|unterleibsschmerzen', 'headache': 'kopfschmerz*|kopfweh|migräne', 'back pain': 'rückenschmerz*', 'bloating': 'blähbauch|aufgebläht|blähungen', 'acne': 'akne|pickel', 'fatigue': 'erschöpft|erschöpfung', 'nausea': 'übelkeit|mir ist übel|schlecht', 'breast': 'brust|brüste', 'dizzy': 'schwindel*|schwindlig',
    'feel happy': 'glücklich|fröhlich', 'feel calm': 'ruhig|entspannt|gelassen', 'feel energetic': 'energiegeladen|voller energie', 'feel emotional': 'emotional|sensibel', 'feel sad': 'traurig', 'feel angry': 'gereizt|wütend|genervt', 'feel stressed': 'gestresst|stress|ängstlich', 'feel tired': 'müde',
    'open': 'öffne|öffnen|zeige|zeig', 'calendar': 'kalender', 'insights': 'statistik*|auswertung*|einblicke', 'settings': 'einstellungen', 'reminders': 'erinnerungen', 'home': 'startseite', 'today': 'heute',
    'undo': 'rückgängig', 'cancel': 'abbrechen', 'save': 'speichern', 'repeat': 'wiederhol*|noch einmal|nochmal', 'help': 'hilfe', 'go back': 'zurück', 'stop speaking': 'sei still|hör auf zu reden|ruhe', 'yes': 'ja', 'no': 'nein',
    'days': 'tage|tagen', 'day': 'tag', 'before': 'vorher|davor', 'morning': 'morgens|morgen früh|früh', 'afternoon': 'nachmittags', 'evening': 'abends|am abend', 'at': 'um', 'o clock': 'uhr',
    '1': 'ein|eine|einen|einem|eins', '2': 'zwei', '3': 'drei', '4': 'vier', '5': 'fünf', '6': 'sechs', '7': 'sieben', '8': 'acht', '9': 'neun', '10': 'zehn',
  },
  'pt': {
    'period': 'menstruação|menstruacao|período|periodo|regra', 'started': 'começou|comecou|iniciou|desceu|chegou|veio|menstruei', 'ended': 'terminou|acabou|parou', 'yesterday': 'ontem|ontem à noite', 'day before yesterday': 'anteontem|antes de ontem',
    'when': 'quando', 'next': 'próxima|próximo|proxima', 'how many days': 'quantos dias', 'remind': 'lembre*|lembra*|me avise|lembrete', 'sound': 'som|toque', 'private mode': 'modo privado', 'report': 'relatório|resumo',
    'spotting': 'escape|sangramento de escape', 'flow': 'fluxo|sangramento', 'very heavy': 'muito intenso|muito forte', 'heavy': 'intenso|forte', 'medium': 'médio|moderado|normal', 'light': 'leve|fraco|pouco',
    'cramps': 'cólica*|colica*', 'headache': 'dor de cabeça|enxaqueca', 'back pain': 'dor nas costas', 'bloating': 'inchaço|inchada', 'acne': 'acne|espinha*', 'fatigue': 'fadiga|exausta', 'nausea': 'náusea*|enjoo|enjoada', 'breast': 'seios|mamas', 'dizzy': 'tont*|tontura*',
    'feel happy': 'feliz|contente', 'feel calm': 'calm*|tranquil*', 'feel energetic': 'com energia|energétic*', 'feel emotional': 'emotiva|sensível', 'feel sad': 'triste', 'feel angry': 'irritad*|com raiva', 'feel stressed': 'estressad*|ansios*|estresse', 'feel tired': 'cansad*|com sono',
    'open': 'abra|abre|abrir|mostre|mostrar|mostra', 'calendar': 'calendário', 'insights': 'estatística*|análises', 'settings': 'configurações|ajustes', 'reminders': 'lembretes', 'home': 'início', 'today': 'hoje',
    'undo': 'desfazer|desfaça', 'cancel': 'cancelar|cancela', 'save': 'salvar|salva', 'repeat': 'repita|repetir|repete', 'help': 'ajuda', 'go back': 'voltar|volta', 'stop speaking': 'silêncio|pare de falar', 'yes': 'sim|claro', 'no': 'não',
    'days': 'dias', 'day': 'dia', 'before': 'antes', 'morning': 'da manhã', 'afternoon': 'da tarde', 'at night': 'da noite', 'at': 'às|as|à', 'o clock': 'horas',
    '1': 'um|uma', '2': 'dois|duas', '3': 'três|tres', '4': 'quatro', '5': 'cinco', '6': 'seis', '7': 'sete', '8': 'oito', '9': 'nove', '10': 'dez',
  },
  'id': {
    'period': 'haid|menstruasi|datang bulan|mens', 'started': 'mulai|dimulai|datang|dapat', 'ended': 'selesai|berakhir|berhenti', 'yesterday': 'kemarin|tadi malam', 'day before yesterday': 'kemarin lusa', 'when': 'kapan', 'next': 'berikutnya|selanjutnya',
    'how many days': 'berapa hari', 'remind': 'ingatkan|pengingat', 'sound': 'suara|nada', 'private mode': 'mode pribadi|mode privat', 'report': 'laporan|ringkasan', 'spotting': 'bercak|flek', 'flow': 'aliran|pendarahan|perdarahan',
    'very heavy': 'sangat deras|sangat banyak', 'heavy': 'deras|banyak', 'medium': 'sedang|normal', 'light': 'ringan|sedikit',
    'cramps': 'kram|sakit perut', 'headache': 'sakit kepala|pusing kepala|migrain', 'back pain': 'sakit punggung|nyeri punggung|sakit pinggang', 'bloating': 'kembung', 'acne': 'jerawat*', 'fatigue': 'kelelahan', 'nausea': 'mual', 'breast': 'payudara', 'dizzy': 'pusing',
    'feel happy': 'senang|bahagia', 'feel calm': 'tenang', 'feel energetic': 'bersemangat|berenergi', 'feel emotional': 'emosional|sensitif', 'feel sad': 'sedih', 'feel angry': 'kesal|marah', 'feel stressed': 'stres|cemas', 'feel tired': 'lelah|capek|mengantuk',
    'open': 'buka|tampilkan|lihat', 'calendar': 'kalender', 'insights': 'wawasan|statistik', 'settings': 'pengaturan|setelan', 'reminders': 'daftar pengingat', 'home': 'beranda', 'today': 'hari ini',
    'undo': 'urungkan', 'cancel': 'batal|batalkan', 'save': 'simpan', 'repeat': 'ulangi', 'help': 'bantuan|tolong', 'go back': 'kembali', 'stop speaking': 'diam|berhenti bicara', 'yes': 'ya|iya|oke', 'no': 'tidak|nggak',
    'days': 'hari', 'before': 'sebelum|sebelumnya', 'ago': 'yang lalu|lalu', 'morning': 'pagi', 'afternoon': 'siang|sore', 'at night': 'malam', 'at': 'jam|pukul',
    '1': 'satu|sehari', '2': 'dua', '3': 'tiga', '4': 'empat', '5': 'lima', '6': 'enam', '7': 'tujuh', '8': 'delapan', '9': 'sembilan', '10': 'sepuluh',
  },
  'ru': {
    'period': 'месячн*|менструац*', 'started': 'начал*|пришл*|пошл*', 'ended': 'закончил*|кончил*|прошл*', 'yesterday': 'вчера', 'day before yesterday': 'позавчера', 'when': 'когда', 'next': 'следующ*', 'how many days': 'сколько дней',
    'remind': 'напомн*|напомин*', 'sound': 'звук*|мелоди*', 'private mode': 'приватный режим|скрытый режим', 'report': 'отчёт|отчет|сводк*', 'spotting': 'мажущ*|мазня', 'flow': 'выделени*|кровотечени*', 'very heavy': 'очень обильн*|очень сильн*', 'heavy': 'обильн*|сильн*', 'medium': 'умеренн*|средн*|нормальн*', 'light': 'скудн*|слаб*|лёгк*|легк*',
    'cramps': 'спазм*|болит живот|боль в животе', 'headache': 'головная боль|головную боль|болит голова|мигрен*', 'back pain': 'болит спина|боль в спине|болит поясница', 'bloating': 'вздути*', 'acne': 'акне|прыщ*', 'fatigue': 'истощени*|изнемога*', 'nausea': 'тошнот*|тошнит', 'breast': 'груд*', 'dizzy': 'головокружени*|кружится голова',
    'feel happy': 'счастлив*|радост*', 'feel calm': 'спокойн*', 'feel energetic': 'энергичн*|бодр*', 'feel emotional': 'эмоциональн*|чувствительн*', 'feel sad': 'грустн*|печальн*', 'feel angry': 'раздраж*|злюсь|злая', 'feel stressed': 'стресс*|тревожн*', 'feel tired': 'устал*|сонн*',
    'open': 'открой|открыть|покажи|показать', 'calendar': 'календар*', 'insights': 'статистик*|аналитик*', 'settings': 'настройк*', 'reminders': 'список напоминаний', 'home': 'главн*', 'today': 'сегодня',
    'undo': 'верни как было|отменить действие', 'cancel': 'отмена|отмени|отменить', 'save': 'сохрани|сохранить', 'repeat': 'повтори*', 'help': 'помощь|помоги', 'go back': 'назад', 'stop speaking': 'замолчи|тихо', 'yes': 'да|хорошо', 'no': 'нет',
    'days': 'дня|дней|дни', 'day': 'день', 'ago': 'назад', 'morning': 'утра|утром', 'afternoon': 'дня днём|днём|днем', 'evening': 'вечера|вечером', 'at': 'в', 'o clock': 'часов|часа|час',
    '1': 'один|одну', '2': 'два|две', '3': 'три', '4': 'четыре', '5': 'пять', '6': 'шесть', '7': 'семь', '8': 'восемь', '9': 'девять', '10': 'десять',
  },
  'ar': {
    'period': 'الدورة|دورتي|دورة|الحيض|الدورة الشهرية|دورتي الشهرية|حيض', 'started': 'بدأت|بدات|بدأ|جاءت|أتت|نزلت', 'ended': 'انتهت|إنتهت|خلصت|توقفت', 'yesterday': 'أمس|امس|البارحة', 'day before yesterday': 'أول أمس|اول امس|قبل أمس', 'when': 'متى', 'next': 'القادمة|التالية|المقبلة|الجاية',
    'how many days': 'كم يوم|كم يوما|كم يومًا', 'remind': 'ذكرني|ذكريني|ذكّريني|ذكّرني|تذكير', 'sound': 'صوت|نغمة', 'private mode': 'الوضع الخاص|وضع خاص', 'report': 'تقرير|التقرير|ملخص', 'spotting': 'تبقيع|بقع دم', 'flow': 'تدفق|نزيف|النزيف|التدفق', 'very heavy': 'غزير جدا|غزير جدًا', 'heavy': 'غزير', 'medium': 'متوسط|عادي', 'light': 'خفيف',
    'cramps': 'تقلصات|تشنجات|مغص|ألم في البطن|وجع بطن', 'headache': 'صداع', 'back pain': 'ألم في الظهر|ألم الظهر|وجع ظهر', 'bloating': 'انتفاخ', 'acne': 'حب شباب|حبوب', 'fatigue': 'إرهاق|ارهاق', 'nausea': 'غثيان', 'breast': 'الثدي|الصدر', 'dizzy': 'دوخة|دوار',
    'feel happy': 'سعيدة|سعيد', 'feel calm': 'هادئة|هادئ', 'feel energetic': 'نشيطة|نشيط', 'feel emotional': 'حساسة|عاطفية', 'feel sad': 'حزينة|حزين', 'feel angry': 'غاضبة|منزعجة|عصبية', 'feel stressed': 'متوترة|متوتر|قلقة', 'feel tired': 'متعبة|متعب|تعبانة|تعبان',
    'open': 'افتح|افتحي|أظهر|اعرض|أرني', 'calendar': 'التقويم|تقويم', 'insights': 'الإحصاءات|إحصائيات|الرؤى', 'settings': 'الإعدادات|إعدادات', 'reminders': 'التذكيرات|تذكيرات', 'home': 'الرئيسية', 'today': 'اليوم',
    'undo': 'تراجع', 'cancel': 'إلغاء|الغاء', 'save': 'حفظ|احفظ', 'repeat': 'كرر|أعد|كرري', 'help': 'مساعدة|ساعدني', 'go back': 'رجوع|ارجع', 'stop speaking': 'اسكت|توقف عن الكلام', 'yes': 'نعم|أيوه|حسنا', 'no': 'لا',
    '2 days before': 'قبل يومين|بيومين', '2 days ago': 'منذ يومين', '1 days before': 'قبل يوم|بيوم', '1 days ago': 'منذ يوم', 'morning': 'صباحا|صباحًا|الصباح', 'evening': 'مساء|مساءً|المساء', 'at night': 'ليلا|ليلًا', 'at': 'الساعة|في الساعة',
    '3': 'ثلاثة|ثلاث', '4': 'أربعة|أربع', '5': 'خمسة|خمس', '6': 'ستة|ست', '7': 'سبعة|سبع', '8': 'ثمانية|ثمان', '9': 'تسعة|تسع', '10': 'عشرة|عشر',
  },
  'zh': {
    'period': '月经|月經|生理期|大姨妈|例假|经期', 'started': '开始|来了|來了', 'ended': '结束|完了|走了|停了', 'yesterday': '昨天|昨晚', 'day before yesterday': '前天', 'when': '什么时候|何时|几时|哪天', 'next': '下次|下一次|下个',
    'how many days': '几天|多少天', 'remind': '提醒', 'sound': '声音|铃声|提示音', 'private mode': '隐私模式|私密模式', 'report': '报告|总结', 'spotting': '点滴出血|少量出血', 'flow': '流量|经量|出血', 'very heavy': '非常多|很多', 'heavy': '量多|较多|大', 'medium': '中等|适中|正常', 'light': '量少|较少|少',
    'cramps': '痉挛|痛经|肚子疼|肚子痛|腹痛|抽筋', 'headache': '头痛|头疼', 'back pain': '背痛|腰痛|腰疼|腰酸', 'bloating': '腹胀|胀气', 'acne': '痘痘|长痘|痤疮', 'fatigue': '疲惫|乏力', 'nausea': '恶心|想吐', 'breast': '乳房|胸部', 'dizzy': '头晕',
    'feel happy': '开心|高兴|快乐', 'feel calm': '平静|放松', 'feel energetic': '精力充沛|有精神', 'feel emotional': '情绪化|敏感', 'feel sad': '难过|伤心', 'feel angry': '烦躁|生气', 'feel stressed': '压力|焦虑', 'feel tired': '累|困',
    'open': '打开|显示|查看', 'calendar': '日历', 'insights': '分析|统计|洞察', 'settings': '设置', 'reminders': '提醒列表', 'home': '首页|主页', 'today': '今天',
    'undo': '撤销|撤回', 'cancel': '取消', 'save': '保存', 'repeat': '再说一遍|重复', 'help': '帮助|帮忙', 'go back': '返回|后退', 'stop speaking': '别说了|安静|停止说话', 'yes': '是的|好的|是|好', 'no': '不要|不是|不',
    'days ago': '天前|天之前|天以前', 'days before': '提前', 'morning': '早上|上午|早晨', 'afternoon': '下午|中午', 'evening': '晚上|傍晚', 'o clock': '点钟|点',
  },
  'ja': {
    'period': '生理|月経', 'started': '始まりました|始まった|始まりまし|来た|来ました|なった|なりました|開始', 'ended': '終わりました|終わった|終わり|終了', 'yesterday': '昨日|きのう|昨夜', 'day before yesterday': '一昨日|おととい', 'when': 'いつ', 'next': '次の|次回|次は',
    'how many days': '何日|あと何日', 'remind': '知らせて|リマインド|リマインダー|通知して|教えて', 'sound': '音を|通知音|サウンド', 'private mode': 'プライベートモード|プライベート', 'report': 'レポート|まとめ', 'spotting': '少量の出血|おりもの|不正出血', 'flow': '経血|出血|量', 'very heavy': 'とても多い|すごく多い|非常に多い', 'heavy': '多い|多め', 'medium': '普通|ふつう', 'light': '少ない|少なめ',
    'cramps': '生理痛|腹痛|お腹が痛い|おなかが痛い|けいれん', 'headache': '頭痛|頭が痛い', 'back pain': '腰痛|腰が痛い|背中が痛い', 'bloating': 'お腹の張り|張り|むくみ', 'acne': 'ニキビ|にきび', 'fatigue': 'だるい|倦怠感', 'nausea': '吐き気|気持ち悪い', 'breast': '胸の張り|胸が', 'dizzy': 'めまい|ふらふら',
    'feel happy': '嬉しい|うれしい|幸せ', 'feel calm': '穏やか|落ち着いて', 'feel energetic': '元気', 'feel emotional': '感情的|涙もろい', 'feel sad': '悲しい', 'feel angry': 'イライラ|いらいら', 'feel stressed': 'ストレス|不安', 'feel tired': '疲れ|眠い',
    'open': '開いて|開く|見せて|表示', 'calendar': 'カレンダー', 'insights': '分析|統計', 'settings': '設定', 'reminders': 'リマインダー一覧', 'home': 'ホーム', 'today': '今日',
    'undo': '元に戻して|取り消し', 'cancel': 'キャンセル|やめて', 'save': '保存', 'repeat': 'もう一度|もう一回', 'help': 'ヘルプ|助けて|使い方', 'go back': '戻って|戻る', 'stop speaking': '静かに|話すのをやめて', 'yes': 'はい|うん', 'no': 'いいえ|いらない',
    'days ago': '日前', 'morning': '朝|午前', 'afternoon': '午後|昼', 'evening': '夕方|夜', 'o clock': '時',
  },
  'ko': {
    'period': '생리|월경', 'started': '시작했|시작됐|시작되었|시작|터졌', 'ended': '끝났|끝나|종료', 'yesterday': '어제|어젯밤', 'day before yesterday': '그저께|그제', 'when': '언제', 'next': '다음', 'how many days': '며칠',
    'remind': '알려줘|알려 줘|알려주세요|알림|리마인드', 'sound': '소리|알림음', 'private mode': '비공개 모드|프라이빗 모드', 'report': '보고서|리포트|요약', 'spotting': '점상 출혈|부정출혈|부정 출혈|소량 출혈', 'flow': '생리량|출혈|양이', 'very heavy': '아주 많|매우 많|너무 많', 'heavy': '많', 'medium': '보통', 'light': '적',
    'cramps': '생리통|복통|배가 아파|배 아파|경련', 'headache': '두통|머리가 아파|머리 아파', 'back pain': '요통|허리가 아파|허리 아파|허리 통증', 'bloating': '복부 팽만|더부룩|붓기', 'acne': '여드름', 'fatigue': '피로', 'nausea': '메스꺼|구역질|토할', 'breast': '가슴', 'dizzy': '어지러|현기증',
    'feel happy': '행복|기뻐|기분 좋', 'feel calm': '평온|차분|편안', 'feel energetic': '활기|기운이 넘', 'feel emotional': '감정적|예민', 'feel sad': '슬퍼|슬프|우울', 'feel angry': '짜증|화가', 'feel stressed': '스트레스|불안', 'feel tired': '피곤|졸려',
    'open': '열어|보여', 'calendar': '캘린더|달력', 'insights': '통계|인사이트|분석', 'settings': '설정', 'reminders': '알림 목록', 'home': '홈', 'today': '오늘',
    'undo': '실행 취소|되돌려', 'cancel': '취소', 'save': '저장', 'repeat': '다시 말해|반복', 'help': '도움말|도와', 'go back': '뒤로', 'stop speaking': '조용히|그만 말해', 'yes': '네|예|응', 'no': '아니요|아니',
    'days ago': '일 전', '1 days ago': '하루 전', '2 days ago': '이틀 전', '3 days ago': '사흘 전|삼일 전', 'morning': '아침|오전', 'afternoon': '오후|낮', 'evening': '저녁|밤', 'o clock': '시에|시',
  },
};

/// "3 days ago" said the other way round.
final _ago = <String, RegExp>{
  'es': RegExp(r'hace (\S+) (?:días|dias|día|dia)'), 'fr': RegExp(r'il y a (\S+) jours?'), 'de': RegExp(r'vor (\S+) tag(?:en)?'), 'pt': RegExp(r'(?:há|faz) (\S+) dias?'), 'ar': RegExp(r'منذ (\S+) (?:أيام|ايام)'),
};
final _before = <String, RegExp>{'ru': RegExp(r'за (\S+) (?:дня|дней|день)'), 'zh': RegExp(r'提前\s?(\d+)\s?天'), 'ar': RegExp(r'(?:قبل|ب)\s?(\S+) (?:أيام|ايام)')};

const _noSpaces = {'zh', 'ja', 'ko'};
const _eastNumbers = {'一': '1', '二': '2', '两': '2', '兩': '2', '三': '3', '四': '4', '五': '5', '六': '6', '七': '7', '八': '8', '九': '9', '十': '10'};

final _tables = <String, List<(RegExp, String)>>{};

List<(RegExp, String)> _table(String lang) => _tables[lang] ??= () {
      final all = [for (final e in (_words[lang] ?? const <String, String>{}).entries) for (final w in e.value.split('|')) (w, e.key)]..sort((a, b) => b.$1.length.compareTo(a.$1.length));
      return [
        for (final (w, en) in all)
          (RegExp(_noSpaces.contains(lang) ? RegExp.escape(w) : '(?<= )${RegExp.escape(w.replaceAll('*', ''))}${w.endsWith('*') ? r'\S*' : ''}(?= )'), ' $en '),
      ];
    }();

/// [said] is already lower case and without punctuation.
String toEnglish(String said, String lang) {
  if (!_words.containsKey(lang)) return said;
  var t = ' $said ';
  if (_noSpaces.contains(lang)) {
    t = t.replaceAllMapped(RegExp('([一二两兩三四五六七八九十])(?=[天日点點時时])'), (m) => _eastNumbers[m[1]!]!);
  }
  t = t.replaceAllMapped(_ago[lang] ?? RegExp(r'(?!)'), (m) => '${m[1]} days ago').replaceAllMapped(_before[lang] ?? RegExp(r'(?!)'), (m) => '${m[1]} days before');
  for (final (re, en) in _table(lang)) {
    t = t.replaceAll(re, en);
  }
  t = t.replaceAll(RegExp(r'\s+'), ' ').trim();
  // "Two days before" and "two days ago" are the same words in several languages; a reminder is always before.
  if (t.contains('remind') || RegExp(r'^\S+ days ago$').hasMatch(t)) t = t.replaceAll('days ago', 'days before');
  return t;
}
