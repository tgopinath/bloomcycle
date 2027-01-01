// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class LId extends L {
  LId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'BloomCycle';

  @override
  String get tagline => 'Mekar dengan ritmemu sendiri.';

  @override
  String get byBanianTree => 'by BanianTree';

  @override
  String get onbWelcomeTitle => 'Selamat datang di BloomCycle';

  @override
  String get onbWelcomeBody => 'Sedikit perhatian untuk setiap fase Anda.';

  @override
  String get onbWelcomePrivacy =>
      'Tidak perlu akun. Semuanya tetap di ponsel ini.';

  @override
  String get onbStart => 'Mari mulai';

  @override
  String get onbLastTitle => 'Kapan menstruasi terakhir Anda dimulai?';

  @override
  String get onbLastHint => 'Ketuk sebuah hari. Perkiraan kasar tidak apa-apa.';

  @override
  String get onbLastDontRemember => 'Saya tidak ingat';

  @override
  String get onbLengthTitle =>
      'Berapa lama menstruasi Anda biasanya berlangsung?';

  @override
  String get onbCycleTitle =>
      'Berapa hari biasanya jarak antara menstruasi Anda?';

  @override
  String get onbCycleHint =>
      'Hitung dari hari pertama menstruasi satu ke hari pertama menstruasi berikutnya.';

  @override
  String get notSure => 'Saya tidak yakin';

  @override
  String daysCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String get onbRemindTitle => 'Bagaimana Anda ingin kami mengingatkan Anda?';

  @override
  String get onbRemindHint => 'Anda dapat mengubah ini kapan saja.';

  @override
  String get styleSound => 'Suara';

  @override
  String get styleVoice => 'Suara';

  @override
  String get styleVibration => 'Getaran';

  @override
  String get styleSilent => 'Notifikasi senyap';

  @override
  String get onbReadyTitle => 'Anda siap untuk berkembang!';

  @override
  String get onbReadyBody =>
      'Catat apa pun yang Anda suka, kapan pun Anda suka. Estimasi Anda akan semakin akurat seiring berjalannya waktu.';

  @override
  String get onbOpen => 'Buka BloomCycle';

  @override
  String get next => 'Berikutnya';

  @override
  String get skip => 'Lewati';

  @override
  String get back => 'Kembali';

  @override
  String get done => 'Selesai';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get edit => 'Edit';

  @override
  String get undo => 'Urungkan';

  @override
  String get close => 'Tutup';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get continueLabel => 'Lanjutkan';

  @override
  String get learnMore => 'Pelajari lebih lanjut';

  @override
  String get navToday => 'Hari ini';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navInsights => 'Wawasan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get askBloom => 'Tanya saja BloomCycle';

  @override
  String get voiceButtonLabel => 'Asisten suara';

  @override
  String get goodMorning => 'Selamat pagi';

  @override
  String get goodAfternoon => 'Selamat siang';

  @override
  String get goodEvening => 'Selamat malam';

  @override
  String greetingName(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String dayOfPeriod(int n) {
    return 'Ini hari ke-$n periode Anda.';
  }

  @override
  String cycleDayLine(int n) {
    return 'Hari ke $n siklus';
  }

  @override
  String get takeItEasy => 'Jalani hari ini sesuai ritme Anda.';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get nextExpectedIn => 'Perkiraan menstruasi berikutnya dalam';

  @override
  String get nextWindow => 'Periode berikutnya Anda mungkin dimulai antara';

  @override
  String nextAround(String date) {
    return 'Sekitar $date';
  }

  @override
  String rangeDates(String from, String to) {
    return '$from – $to';
  }

  @override
  String get expectedSoon => 'Periode Anda dapat dimulai kapan saja';

  @override
  String get maybeLate => 'Periode Anda mungkin sedikit terlambat';

  @override
  String lateBy(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari melewati estimasi',
      one: '1 hari melewati estimasi',
    );
    return '$_temp0';
  }

  @override
  String get lateGentle =>
      'Siklus berubah karena banyak alasan — stres, perjalanan, tidur. Jika Anda khawatir, dokter dapat membantu.';

  @override
  String onPeriodTitle(int n) {
    return 'Hari menstruasi $n';
  }

  @override
  String get logEndHint => 'Ketuk \"Periode berakhir\" setelah selesai.';

  @override
  String get noDataTitle => 'Mari mulai pelajari ritme Anda';

  @override
  String get noDataBody =>
      'Catat periode Anda saat datang dan BloomCycle akan mulai belajar.';

  @override
  String get pausedTitle => 'Prediksi dijeda';

  @override
  String get pausedBody =>
      'Anda tetap dapat mencatat apa pun. Aktifkan kembali prediksi di Pengaturan.';

  @override
  String get learningNote =>
      'Kami masih mempelajari ritme Anda. Estimasi Anda dapat berubah seiring Anda mencatat lebih banyak periode.';

  @override
  String get estimateNote =>
      'Estimasi berdasarkan periode yang Anda catat — bukan jaminan.';

  @override
  String get irregularNote =>
      'Siklus Anda bervariasi, jadi rentang ini lebih luas.';

  @override
  String get logPeriod => 'Catat menstruasi';

  @override
  String get periodEnded => 'Menstruasi selesai';

  @override
  String get phaseMenstrual => 'Menstruasi';

  @override
  String get phaseFollicular => 'Folikular';

  @override
  String get phaseOvulation => 'Ovulasi (estimasi)';

  @override
  String get phaseLuteal => 'Fase luteal';

  @override
  String get currentPhase => 'Fase saat ini';

  @override
  String get avgCycleShort => 'Siklus rata-rata';

  @override
  String get howFeeling => 'Bagaimana perasaan Anda hari ini?';

  @override
  String get logMore => 'Lainnya';

  @override
  String get upcomingReminder => 'Pengingat berikutnya';

  @override
  String get noReminders => 'Belum ada pengingat';

  @override
  String get addReminder => 'Tambah pengingat';

  @override
  String get water => 'Air';

  @override
  String get sleep => 'Tidur';

  @override
  String get energy => 'Energi';

  @override
  String glasses(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gelas',
      one: '1 gelas',
    );
    return '$_temp0';
  }

  @override
  String hoursShort(String h) {
    return '$h h';
  }

  @override
  String get tapToLog => 'Ketuk untuk mencatat';

  @override
  String get energyLow => 'Rendah';

  @override
  String get energyOk => 'Biasa';

  @override
  String get energyHigh => 'Tinggi';

  @override
  String get logPeriodTitle => 'Catat menstruasi';

  @override
  String get periodStartedOn => 'Mulai pada';

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Kemarin';

  @override
  String get pickDate => 'Pilih tanggal';

  @override
  String get flow => 'Aliran';

  @override
  String get flowLight => 'Ringan';

  @override
  String get flowMedium => 'Sedang';

  @override
  String get flowHeavy => 'Deras';

  @override
  String get flowVeryHeavy => 'Sangat deras';

  @override
  String get spotting => 'Flek';

  @override
  String get spottingHint => 'Flek ringan dicatat terpisah dari periode Anda.';

  @override
  String get periodLogged => 'Menstruasi tercatat. Jaga diri Anda hari ini.';

  @override
  String get periodEndedSaved => 'Akhir periode disimpan.';

  @override
  String alreadyOnPeriod(String date) {
    return 'Anda sudah mencatat periode yang dimulai pada $date.';
  }

  @override
  String get dateInFuture => 'Periode tidak dapat dicatat di masa mendatang.';

  @override
  String get heavyCare =>
      'Perdarahan yang sangat hebat (membasahi pembalut atau tampon setiap jam) atau merasa pusing adalah alasan untuk segera menemui dokter.';

  @override
  String get feelingsTitle => 'Bagaimana perasaanmu hari ini?';

  @override
  String get mood => 'Suasana hati';

  @override
  String get symptoms => 'Gejala';

  @override
  String get lifestyle => 'Gaya hidup';

  @override
  String get notes => 'Catatan pribadi';

  @override
  String get notesHint => 'Hanya Anda yang dapat melihat ini.';

  @override
  String get severity => 'Seberapa kuat?';

  @override
  String get mild => 'Ringan';

  @override
  String get moderate => 'Sedang';

  @override
  String get severe => 'Parah';

  @override
  String get addCustomSymptom => 'Tambah sendiri';

  @override
  String get customSymptomHint => 'misalnya: kaki pegal';

  @override
  String get saved => 'Tersimpan';

  @override
  String get severePainCare =>
      'Nyeri parah yang mengganggu aktivitas harian Anda perlu dikonsultasikan dengan dokter.';

  @override
  String get exercise => 'Olahraga';

  @override
  String get appetite => 'Nafsu makan';

  @override
  String get cravings => 'Ngidam';

  @override
  String minutes(int n) {
    return '$n menit';
  }

  @override
  String get moodHappy => 'Senang';

  @override
  String get moodCalm => 'Tenang';

  @override
  String get moodEnergetic => 'Berenergi';

  @override
  String get moodEmotional => 'Emosional';

  @override
  String get moodSad => 'Sedih';

  @override
  String get moodIrritated => 'Kesal';

  @override
  String get moodStressed => 'Stres';

  @override
  String get moodTired => 'Lelah';

  @override
  String get symCramps => 'Kram';

  @override
  String get symHeadache => 'Sakit kepala';

  @override
  String get symBackPain => 'Sakit punggung';

  @override
  String get symBloating => 'Perut kembung';

  @override
  String get symAcne => 'Jerawat';

  @override
  String get symFatigue => 'Keletihan';

  @override
  String get symNausea => 'Mual';

  @override
  String get symBreastTenderness => 'Payudara sensitif';

  @override
  String get symDizziness => 'Pusing';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get jumpToday => 'Hari ini';

  @override
  String get prevMonth => 'Bulan lalu';

  @override
  String get nextMonth => 'Bulan depan';

  @override
  String get legendRecorded => 'Menstruasi';

  @override
  String get legendPredicted => 'Estimasi';

  @override
  String get legendSpotting => 'Flek';

  @override
  String get legendSymptoms => 'Tercatat';

  @override
  String get legendReminder => 'Pengingat';

  @override
  String get legendFertile => 'Masa subur (estimasi)';

  @override
  String get daySummaryEmpty => 'Tidak ada catatan untuk hari ini.';

  @override
  String get logThisDay => 'Catat perasaan';

  @override
  String get startPeriodHere => 'Menstruasi dimulai hari ini';

  @override
  String get endPeriodHere => 'Menstruasi berakhir hari ini';

  @override
  String get predictedDay => 'Perkiraan hari menstruasi';

  @override
  String get fertileDay => 'Perkiraan hari subur — bukan untuk kontrasepsi';

  @override
  String get cellRecorded => 'menstruasi';

  @override
  String get cellPredicted => 'perkiraan menstruasi';

  @override
  String get cellSpotting => 'flek';

  @override
  String get cellLogged => 'ada catatan';

  @override
  String get cellToday => 'hari ini';

  @override
  String get insightsTitle => 'Wawasan';

  @override
  String get range3 => '3 bulan';

  @override
  String get range6 => '6 bulan';

  @override
  String get range12 => '1 tahun';

  @override
  String get rangeAll => 'Semua';

  @override
  String get avgCycle => 'Siklus rata-rata';

  @override
  String get avgPeriod => 'Rata-rata menstruasi';

  @override
  String get variability => 'Variasi';

  @override
  String variabilityValue(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '± $n hari',
      one: '± 1 hari',
    );
    return '$_temp0';
  }

  @override
  String insightAvgCycle(int n) {
    return 'Rata-rata siklus Anda adalah $n hari.';
  }

  @override
  String insightAvgPeriod(int n) {
    return 'Menstruasi Anda biasanya berlangsung sekitar $n hari.';
  }

  @override
  String insightSymptom(String symptom, int k, int n) {
    return 'Anda mencatat $symptom selama $k dari $n periode terakhir Anda.';
  }

  @override
  String insightVaries(int n) {
    return 'Durasi siklus Anda bervariasi hingga $n hari.';
  }

  @override
  String get insightUnusual =>
      'Siklus terbaru Anda berada di luar rentang 21–45 hari yang biasa. Hal ini bisa jadi normal bagi Anda — jika terus terjadi, sebaiknya konsultasikan dengan dokter.';

  @override
  String get insightsEmpty =>
      'Catat dua periode untuk melihat wawasan siklus pertama Anda.';

  @override
  String get recentCycles => 'Siklus terbaru';

  @override
  String cycleBarLabel(String date, int n) {
    return 'Siklus dimulai $date: $n hari';
  }

  @override
  String get currentCycle => 'Sekarang';

  @override
  String get commonSymptoms => 'Gejala umum';

  @override
  String get moodPatterns => 'Suasana hati';

  @override
  String get energyPatterns => 'Energi';

  @override
  String timesLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kali',
      one: 'sekali',
    );
    return '$_temp0';
  }

  @override
  String get listen => 'Dengarkan';

  @override
  String get cycleHistory => 'Riwayat siklus';

  @override
  String get notDiagnosis =>
      'Ini adalah pola dari apa yang Anda catat, bukan kesimpulan medis.';

  @override
  String periodLasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari menstruasi',
      one: '1 hari menstruasi',
    );
    return '$_temp0';
  }

  @override
  String get ongoing => 'Sedang berlangsung';

  @override
  String get deletePeriodQ => 'Hapus periode ini?';

  @override
  String get deletePeriodBody =>
      'Ini akan menghapus catatan dan memperbarui estimasi Anda.';

  @override
  String get periodDeleted => 'Periode dihapus';

  @override
  String get editPeriod => 'Edit periode';

  @override
  String get startDate => 'Mulai';

  @override
  String get endDate => 'Selesai';

  @override
  String get noEndYet => 'Belum berakhir';

  @override
  String get healthReport => 'Laporan kesehatan';

  @override
  String get voiceTitle => 'BloomCycle';

  @override
  String get voiceListening => 'Mendengarkan…';

  @override
  String get voiceTapToSpeak => 'Ketuk bunga dan bicara';

  @override
  String get voiceThinking => 'Tunggu sebentar…';

  @override
  String get voiceTypeInstead => 'Ketik saja';

  @override
  String get voiceTypeHint => 'misalnya: Menstruasi saya dimulai hari ini';

  @override
  String get voiceStop => 'Berhenti';

  @override
  String get voiceRepeat => 'Ulangi';

  @override
  String get voiceStopSpeaking => 'Berhenti bicara';

  @override
  String get voiceUnavailable =>
      'Suara tidak tersedia di perangkat ini saat ini. Anda dapat mengetik sebagai gantinya.';

  @override
  String get voiceMicDenied =>
      'Akses mikrofon dimatikan. Anda dapat mengetik sebagai gantinya, atau izinkan mikrofon di pengaturan ponsel Anda.';

  @override
  String get voiceOnDevice => 'Ucapan diproses di ponsel ini.';

  @override
  String get voiceProvider =>
      'Ucapan diproses oleh layanan suara ponsel Anda (Google atau Apple) dan mungkin menggunakan internet. BloomCycle tidak pernah menyimpan audio atau apa yang Anda katakan.';

  @override
  String get voiceExamples => 'Coba katakan';

  @override
  String get voiceEx1 => 'Menstruasi saya dimulai hari ini';

  @override
  String get voiceEx2 => 'Kapan haid saya berikutnya?';

  @override
  String get voiceEx3 => 'Saya kram perut';

  @override
  String get voiceEx4 => 'Ingatkan saya dua hari sebelumnya';

  @override
  String get rNotUnderstood =>
      'Maaf, saya tidak mengerti. Anda dapat mengatakan hal-hal seperti \"Menstruasi saya dimulai hari ini\" atau \"Kapan menstruasi saya berikutnya?\"';

  @override
  String rPeriodStarted(String when) {
    return 'Dimengerti. Saya telah mencatat periode Anda dimulai pada $when. Jaga diri Anda.';
  }

  @override
  String rPeriodEnded(String when) {
    return 'Oke, saya telah mencatat bahwa menstruasi Anda berakhir pada $when.';
  }

  @override
  String get rNoOpenPeriod =>
      'Saya tidak dapat menemukan periode yang sedang berlangsung. Apakah Anda ingin mencatatnya terlebih dahulu?';

  @override
  String rNextIn(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Perkiraan menstruasi Anda berikutnya akan dimulai dalam $n hari, sekitar $date.',
      one:
          'Perkiraan menstruasi Anda berikutnya akan dimulai dalam 1 hari, sekitar $date.',
      zero:
          'Perkiraan menstruasi Anda berikutnya akan dimulai hari ini, sekitar $date.',
    );
    return '$_temp0';
  }

  @override
  String rNextWindow(String from, String to) {
    return 'Menstruasi Anda berikutnya mungkin dimulai antara $from dan $to. Saya masih mempelajari ritme Anda.';
  }

  @override
  String rDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sekitar $n hari lagi.',
      one: 'Sekitar 1 hari lagi.',
      zero: 'Menstruasi Anda mungkin dimulai hari ini.',
    );
    return '$_temp0';
  }

  @override
  String rLate(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Menstruasi Anda mungkin sedikit terlambat — $n hari melewati perkiraan.',
      one: 'Menstruasi Anda mungkin sedikit terlambat — 1 hari melewati perkiraan.',
    );
    return '$_temp0';
  }

  @override
  String rOnPeriod(int n) {
    return 'Anda berada di hari ke-$n siklus menstruasi Anda.';
  }

  @override
  String get rNoData =>
      'Saya belum memiliki cukup informasi. Catat periode Anda saat datang dan saya akan mulai membuat estimasi.';

  @override
  String get rPaused => 'Prediksi sedang dijeda saat ini.';

  @override
  String get rDiscreet => 'Sudah saya tampilkan di layar.';

  @override
  String rLoggedSymptom(String what) {
    return 'Dicatat: $what hari ini. Semoga Anda segera merasa lebih baik.';
  }

  @override
  String rLoggedMood(String what) {
    return 'Dicatat bahwa Anda merasa $what.';
  }

  @override
  String rLoggedFlow(String what) {
    return 'Oke, aliran $what telah dicatat untuk hari ini.';
  }

  @override
  String get rLoggedSpotting => 'Spotting dicatat.';

  @override
  String get rAskTime => 'Jam berapa Anda ingin diingatkan?';

  @override
  String get rAskDays =>
      'Berapa hari sebelum periode Anda saya harus mengingatkan Anda?';

  @override
  String rReminderSet(String time, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Pengingat Anda diatur untuk $time, $n hari sebelum perkiraan periode Anda.',
      one:
          'Pengingat Anda diatur untuk $time, 1 hari sebelum perkiraan periode Anda.',
      zero:
          'Pengingat Anda diatur untuk $time, pada hari perkiraan periode Anda.',
    );
    return '$_temp0';
  }

  @override
  String rOpening(String screen) {
    return 'Membuka $screen.';
  }

  @override
  String get rPrivateOn =>
      'Mode pribadi aktif. Notifikasi dan pengingat suara tidak akan menyebutkan siklus Anda.';

  @override
  String get rUndone => 'Selesai — saya telah membatalkannya.';

  @override
  String get rNothingToUndo => 'Tidak ada yang perlu dibatalkan.';

  @override
  String get rCancelled => 'Oke, dibatalkan.';

  @override
  String get rSaved => 'Tersimpan.';

  @override
  String get rHelp =>
      'Anda dapat mencatat periode, menanyakan kapan jadwalnya, mencatat perasaan Anda, mengatur pengingat, atau membuka layar apa pun. Coba katakan \"Saya sakit kepala\" atau \"Tampilkan kalender saya\".';

  @override
  String get rReportIntro => 'Ini ringkasan Anda.';

  @override
  String get rChangeSound =>
      'Berikut adalah suara pengingat. Ketuk salah satu untuk mendengarkannya.';

  @override
  String get remindersTitle => 'Pengingat';

  @override
  String get remindersEmpty =>
      'Pengingat lembut, hanya saat Anda menginginkannya.';

  @override
  String get newReminder => 'Pengingat baru';

  @override
  String get editReminder => 'Edit pengingat';

  @override
  String get reminderType => 'Untuk apa?';

  @override
  String get kindUpcoming => 'Sebelum menstruasi';

  @override
  String get kindStart => 'Perkiraan hari menstruasi';

  @override
  String get kindEndCheckin => 'Selesai menstruasi';

  @override
  String get kindDailyLog => 'Catatan harian';

  @override
  String get kindHydration => 'Minum air';

  @override
  String get kindMedication => 'Minum obat';

  @override
  String get kindWellness => 'Waktu untuk diri sendiri';

  @override
  String get kindCustom => 'Kustom';

  @override
  String get kindFertile => 'Jendela subur (estimasi)';

  @override
  String get whenLabel => 'Kapan?';

  @override
  String daysBeforeLabel(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari sebelum',
      one: '1 hari sebelum',
      zero: 'Pada tanggal yang diperkirakan',
    );
    return '$_temp0';
  }

  @override
  String get everyDay => 'Setiap hari';

  @override
  String get onDate => 'Pada tanggal tertentu';

  @override
  String get timeLabel => 'Waktu';

  @override
  String get deliveryLabel => 'Bagaimana Anda ingin menerimanya?';

  @override
  String get soundLabel => 'Suara';

  @override
  String get labelLabel => 'Nama (opsional)';

  @override
  String get medicationHint => 'misal: Tablet zat besi';

  @override
  String get reminderSaved => 'Pengingat disimpan';

  @override
  String get reminderDeleted => 'Pengingat dihapus';

  @override
  String get deleteReminderQ => 'Hapus pengingat ini?';

  @override
  String get notifPermissionDenied =>
      'Notifikasi dimatikan untuk BloomCycle, sehingga pengingat tidak dapat muncul. Anda dapat menyalakannya di pengaturan ponsel Anda.';

  @override
  String get openPhoneSettings => 'Buka pengaturan ponsel';

  @override
  String get notificationHistory => 'Riwayat notifikasi';

  @override
  String get historyEmpty => 'Pengingat yang Anda terima akan muncul di sini.';

  @override
  String get histDelivered => 'Terkirim';

  @override
  String get histOpened => 'Dibuka';

  @override
  String get histSnoozed => 'Ditunda';

  @override
  String get histDismissed => 'Dibatalkan';

  @override
  String get diagnostics => 'Pengingat pemeriksaan';

  @override
  String get diagNotifications => 'Notifikasi diizinkan';

  @override
  String get diagExact => 'Waktu tepat (Alarm & pengingat)';

  @override
  String get diagExactHint =>
      'Tanpa ini, Android mungkin mengirimkan pengingat terlambat beberapa menit untuk menghemat baterai.';

  @override
  String get diagPending => 'Pengingat terjadwal';

  @override
  String get diagTimezone => 'Zona waktu';

  @override
  String get diagBattery =>
      'Jika pengingat datang terlambat, atur penggunaan baterai BloomCycle ke \"Tidak Dibatasi\" di pengaturan ponsel Anda.';

  @override
  String get diagIosFocus =>
      'Di iPhone, mode Fokus dan mode senyap dapat menyembunyikan atau membisukan pengingat. Anda dapat mengizinkan BloomCycle di pengaturan Fokus.';

  @override
  String get sendTest => 'Kirim pengingat uji coba';

  @override
  String get testSent => 'Tes pengingat terkirim';

  @override
  String get allow => 'Izinkan';

  @override
  String get on => 'Aktif';

  @override
  String get off => 'Nonaktif';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String get quietHours => 'Jam tenang';

  @override
  String get quietHoursHint =>
      'Pengingat yang jatuh pada jam tenang akan tiba setelah jam tersebut berakhir.';

  @override
  String get from => 'Dari';

  @override
  String get to => 'Sampai';

  @override
  String get snooze => 'Tunda 1 jam';

  @override
  String get dismiss => 'Abaikan';

  @override
  String get soundsTitle => 'Suara pengingat';

  @override
  String get sndGentleBell => 'Lonceng Lembut';

  @override
  String get sndFlowerChime => 'Dentang Bunga';

  @override
  String get sndMorningBirds => 'Burung Pagi';

  @override
  String get sndSoftPiano => 'Piano Lembut';

  @override
  String get sndWaterDrops => 'Tetesan Air';

  @override
  String get sndRain => 'Hujan';

  @override
  String get sndOceanWaves => 'Ombak Laut';

  @override
  String get sndBambooChime => 'Dentang Bambu';

  @override
  String get sndGardenBreeze => 'Semilir Taman';

  @override
  String get sndCalmMelody => 'Melodi Tenang';

  @override
  String get sndStandardAlert => 'Peringatan Standar';

  @override
  String get preview => 'Putar';

  @override
  String get nDiscreet => 'Sedikit pengingat untukmu.';

  @override
  String get nVoiceDiscreet => 'Hai, Anda memiliki pengingat BloomCycle.';

  @override
  String nUpcomingExplicit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Periode berikutnya diperkirakan dalam $n hari.',
      one: 'Periode berikutnya diperkirakan besok.',
      zero: 'Menstruasi Anda mungkin dimulai hari ini.',
    );
    return '$_temp0';
  }

  @override
  String get nEndCheckin =>
      'Apakah periode Anda sudah berakhir? Ketuk untuk memperbarui.';

  @override
  String get nDailyLog => 'Bagaimana perasaan Anda hari ini?';

  @override
  String get nHydration => 'Waktunya minum segelas air 💧';

  @override
  String get nWellness => 'Luangkan waktu sejenak untuk dirimu sendiri.';

  @override
  String get nFertileExplicit =>
      'Jendela subur Anda diperkirakan akan segera dimulai.';

  @override
  String get nTestBody => 'Seperti ini tampilan pengingat Anda.';

  @override
  String channelName(String sound) {
    return '$sound pengingat';
  }

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get secCycle => 'Siklus Anda';

  @override
  String get secReminders => 'Pengingat';

  @override
  String get secVoice => 'Suara';

  @override
  String get secLook => 'Tampilan & nuansa';

  @override
  String get secPrivacy => 'Privasi & data';

  @override
  String get secLearn => 'Pelajari';

  @override
  String get secAbout => 'Tentang';

  @override
  String get cycleSettings => 'Pengaturan siklus';

  @override
  String get nickname => 'Siapa nama Anda?';

  @override
  String get nicknameHint => 'Opsional';

  @override
  String get usualPeriodLength => 'Durasi haid biasanya';

  @override
  String get usualCycleLength => 'Durasi siklus biasanya';

  @override
  String get pausePredictions => 'Jeda prediksi';

  @override
  String get pausePredictionsHint =>
      'Untuk kehamilan, setelah melahirkan, perubahan hormon, atau kapan pun Anda tidak ingin melihat estimasi.';

  @override
  String get pauseReason => 'Alasan (opsional, pribadi)';

  @override
  String get reasonPregnancy => 'Kehamilan';

  @override
  String get reasonPostpartum => 'Setelah melahirkan';

  @override
  String get reasonHormonal => 'Perubahan hormon';

  @override
  String get reasonOther => 'Lainnya';

  @override
  String get showPhases => 'Tampilkan fase siklus';

  @override
  String get fertileWindow => 'Tampilkan estimasi jendela subur';

  @override
  String get fertileWindowHint =>
      'Nonaktif secara default. Estimasi kalender tidak dapat diandalkan untuk kontrasepsi dan tidak mengonfirmasi ovulasi.';

  @override
  String get fertileConsentTitle => 'Tentang estimasi masa subur';

  @override
  String get fertileConsentBody =>
      'Ini adalah estimasi berbasis kalender dari siklus Anda sebelumnya. Estimasi ini bisa meleset beberapa hari dan tidak boleh digunakan sebagai alat kontrasepsi atau untuk mengonfirmasi ovulasi.';

  @override
  String get iUnderstand => 'Saya mengerti';

  @override
  String get voiceSettings => 'Pengaturan suara';

  @override
  String get voiceFeedback => 'Jawaban suara';

  @override
  String get voiceSpeed => 'Kecepatan bicara';

  @override
  String get voiceSlow => 'Lebih lambat';

  @override
  String get voiceFast => 'Lebih cepat';

  @override
  String get voicePick => 'Suara';

  @override
  String get voiceDefault => 'Default ponsel';

  @override
  String get voiceTest =>
      'Hai! Saya BloomCycle. Bagaimana perasaanmu hari ini?';

  @override
  String get voiceOnDeviceOnly => 'Hanya gunakan ucapan di perangkat';

  @override
  String get voiceOnDeviceOnlyHint =>
      'Jika ponsel Anda tidak dapat mengenali ucapan secara offline, suara akan dimatikan alih-alih menggunakan layanan online.';

  @override
  String get voiceLangNote =>
      'Suara berfungsi dalam bahasa aplikasi jika ponsel Anda mendukungnya.';

  @override
  String get appearance => 'Tampilan';

  @override
  String get theme => 'Tema';

  @override
  String get thCherry => 'Bunga Sakura';

  @override
  String get thLavender => 'Lavender Dream';

  @override
  String get thPeach => 'Peach Bloom';

  @override
  String get thMint => 'Kebun Mint';

  @override
  String get thOcean => 'Angin Laut';

  @override
  String get thCream => 'Minimal Cream';

  @override
  String get thMidnight => 'Midnight Bloom';

  @override
  String get darkMode => 'Mode gelap';

  @override
  String get modeSystem => 'Sesuaikan ponsel';

  @override
  String get modeLight => 'Ringan';

  @override
  String get modeDark => 'Gelap';

  @override
  String get highContrast => 'Kontras tinggi';

  @override
  String get reduceMotion => 'Kurangi gerakan';

  @override
  String get handedness => 'Sisi tombol mikrofon';

  @override
  String get rightHand => 'Kanan';

  @override
  String get leftHand => 'Kiri';

  @override
  String get textSizeNote =>
      'Teks mengikuti pengaturan ukuran font ponsel Anda.';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Sesuaikan ponsel';

  @override
  String get translationNote =>
      'Terjemahan selain bahasa Inggris sedang menunggu peninjauan profesional.';

  @override
  String get privacySecurity => 'Privasi & keamanan';

  @override
  String get privateMode => 'Pengingat pribadi';

  @override
  String get privateModeHint =>
      'Notifikasi akan berbunyi \"Pengingat kecil untuk Anda\" dan tidak pernah menyebutkan siklus Anda.';

  @override
  String get explicitConsentTitle => 'Tampilkan detail siklus di notifikasi?';

  @override
  String get explicitConsentBody =>
      'Siapa pun yang melihat layar kunci Anda dapat membaca pesan seperti \"Periode berikutnya Anda diperkirakan dalam tiga hari.\"';

  @override
  String get speakSensitive => 'Baca detail siklus dengan lantang';

  @override
  String get speakSensitiveHint =>
      'Saat nonaktif, BloomCycle menampilkan detail siklus di layar tetapi tidak mengucapkannya dengan lantang.';

  @override
  String get speakConsentTitle => 'Ucapkan detail siklus dengan lantang?';

  @override
  String get speakConsentBody =>
      'Orang di sekitar Anda dapat mendengar hal-hal seperti \"Periode berikutnya Anda diperkirakan akan dimulai dalam tiga hari.\"';

  @override
  String get appLock => 'Kunci aplikasi';

  @override
  String get lockNone => 'Nonaktif';

  @override
  String get lockBiometric => 'Sidik jari / wajah';

  @override
  String get lockPin => 'PIN';

  @override
  String get lockTimeout => 'Kunci setelah';

  @override
  String get immediately => 'Segera';

  @override
  String afterMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n menit',
      one: '1 menit',
    );
    return '$_temp0';
  }

  @override
  String get hidePreview =>
      'Sembunyikan pratinjau aplikasi di aplikasi terbaru';

  @override
  String get biometricUnavailable =>
      'Sidik jari atau buka kunci wajah belum diatur di ponsel ini.';

  @override
  String get setPin => 'Atur PIN 4–6 digit';

  @override
  String get confirmPin => 'Masukkan lagi';

  @override
  String get pinMismatch => 'PIN tidak cocok. Coba lagi.';

  @override
  String get enterPin => 'Masukkan PIN Anda';

  @override
  String get wrongPin => 'PIN tidak benar.';

  @override
  String get unlock => 'Buka kunci';

  @override
  String get unlockReason => 'Buka kunci BloomCycle';

  @override
  String get lockedTitle => 'BloomCycle terkunci';

  @override
  String get forgotPin => 'Lupa PIN Anda?';

  @override
  String get forgotPinBody =>
      'Demi privasi Anda, PIN yang terlupa tidak dapat dipulihkan. Anda dapat menghapus data BloomCycle di ponsel ini dan mulai dari awal.';

  @override
  String get eraseAndReset => 'Hapus dan mulai dari awal';

  @override
  String get consentHistory => 'Pilihan Anda';

  @override
  String get consentGranted => 'Diizinkan';

  @override
  String get consentWithdrawn => 'Nonaktif';

  @override
  String get conSpoken => 'Detail siklus suara';

  @override
  String get conExplicit => 'Notifikasi detail';

  @override
  String get conFertility => 'Estimasi masa subur';

  @override
  String get conExport => 'Ekspor dibagikan';

  @override
  String get voiceProcessing => 'Pemrosesan suara';

  @override
  String get dataStaysHere =>
      'Data Anda dienkripsi dan hanya disimpan di ponsel ini. BloomCycle tidak memiliki akun, iklan, analitik, atau server yang menyimpan data Anda.';

  @override
  String get yourData => 'Data Anda';

  @override
  String get exportTitle => 'Ekspor & laporan';

  @override
  String get exportFormat => 'Format';

  @override
  String get fmtPdf => 'Laporan PDF';

  @override
  String get fmtCsv => 'Spreadsheet (CSV)';

  @override
  String get fmtJson => 'File cadangan (JSON)';

  @override
  String get exportRange => 'Rentang tanggal';

  @override
  String get rangeEverything => 'Semua';

  @override
  String get exportInclude => 'Sertakan';

  @override
  String get incPeriods => 'Riwayat menstruasi';

  @override
  String get incCycles => 'Durasi siklus dan menstruasi';

  @override
  String get incFlow => 'Aliran';

  @override
  String get incSymptoms => 'Gejala dan suasana hati';

  @override
  String get incNotes => 'Catatan pribadi';

  @override
  String get exportButton => 'Buat dan bagikan';

  @override
  String get exportConfirmTitle => 'Bagikan laporan ini?';

  @override
  String get exportConfirmBody =>
      'Berisi catatan kesehatan pribadi Anda. Berkas ini hanya akan dikirim ke tempat yang Anda pilih pada langkah berikutnya.';

  @override
  String get reportTitle => 'Laporan kesehatan BloomCycle';

  @override
  String get reportDisclaimer =>
      'Observasi dan estimasi yang dicatat pengguna. Bukan diagnosis medis.';

  @override
  String reportGenerated(String date) {
    return 'Dibuat $date';
  }

  @override
  String reportPeriod(String from, String to) {
    return 'Mencakup $from – $to';
  }

  @override
  String get colStart => 'Mulai';

  @override
  String get colEnd => 'Selesai';

  @override
  String get colDays => 'Hari menstruasi';

  @override
  String get colCycle => 'Panjang siklus';

  @override
  String get colFlow => 'Aliran terberat';

  @override
  String get backupRestore => 'Cadangkan & pulihkan';

  @override
  String get backupHint =>
      'Buat cadangan terenkripsi yang dapat Anda simpan di tempat yang aman, seperti drive cloud Anda sendiri.';

  @override
  String get backupPassphrase => 'Kata sandi cadangan';

  @override
  String get backupPassphraseHint =>
      'Minimal 8 karakter. Anda akan membutuhkannya untuk memulihkan — ini tidak dapat dipulihkan.';

  @override
  String get createBackup => 'Buat cadangan terenkripsi';

  @override
  String get restoreBackup => 'Pulihkan dari cadangan';

  @override
  String get restoreConfirmTitle => 'Pulihkan cadangan ini?';

  @override
  String get restoreConfirmBody =>
      'Ini akan mengganti catatan di ponsel ini dengan catatan di cadangan.';

  @override
  String restoreDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n menstruasi dipulihkan',
      one: '1 menstruasi dipulihkan',
    );
    return '$_temp0';
  }

  @override
  String get restoreFailed =>
      'File tidak dapat dipulihkan. Periksa kata sandi dan pastikan itu adalah cadangan BloomCycle.';

  @override
  String get passwordTooShort => 'Gunakan setidaknya 8 karakter.';

  @override
  String get deleteAll => 'Hapus semua data saya';

  @override
  String get deleteAllHint =>
      'Menghapus setiap catatan, pengingat, dan pengaturan dari ponsel ini.';

  @override
  String get deleteAllTitle => 'Hapus semua?';

  @override
  String get deleteAllBody =>
      'Semua periode, log, catatan, pengingat, dan pengaturan akan dihapus dari ponsel ini. Ini tidak dapat dibatalkan. Cadangan yang Anda simpan di tempat lain tidak akan terpengaruh.';

  @override
  String get deleteAllType => 'Ketik DELETE untuk mengonfirmasi';

  @override
  String get deleteAllDone => 'Semuanya telah dihapus.';

  @override
  String get learnTitle => 'Pelajari';

  @override
  String get reviewPending =>
      'Konten edukasi — menunggu tinjauan medis. Bukan saran medis.';

  @override
  String get seeDoctorTitle => 'Kapan harus ke dokter';

  @override
  String get help => 'Bantuan & dukungan';

  @override
  String get helpBody =>
      'BloomCycle bekerja secara offline. Jika pengingat tidak muncul, buka Pemeriksaan Pengingat. Untuk hal lainnya, tulis ke support@baniantreee.com.';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get terms => 'Ketentuan penggunaan';

  @override
  String get medicalDisclaimer => 'Penafian medis';

  @override
  String version(String v) {
    return 'Versi $v';
  }

  @override
  String get shortcutLog => 'Catat menstruasi';

  @override
  String get shortcutAsk => 'Tanya BloomCycle';

  @override
  String get errorGeneric => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get lockScreenCover => 'BloomCycle';

  @override
  String get centerHand => 'Pusat';
}
