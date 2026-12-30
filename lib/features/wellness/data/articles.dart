/// Short educational articles. Status: drafted Dec 2026, awaiting medical review and translation.
/// Sources are public health bodies; every article must be reviewed before store release.
class Article {
  const Article(this.id, this.emoji, this.title, this.body, this.sources);
  final String id, emoji, title;
  final List<String> body;
  final List<String> sources;
}

const reviewStatus = 'Drafted December 2026 · awaiting medical review';

const articles = <Article>[
  Article('understanding', '🌸', 'Understanding your period', [
    'A period is when the lining of the uterus leaves the body as blood through the vagina. It is a normal, healthy part of the menstrual cycle.',
    'A cycle is counted from the first day of one period to the first day of the next. Cycles commonly last 21 to 35 days in adults and can be longer or less regular in the first few years after periods start.',
    'Bleeding usually lasts 2 to 7 days. Every body has its own rhythm, and it can change with stress, sleep, illness, travel or growing up.',
  ], ['NHS: Periods', 'WHO: Menstrual health']),
  Article('first', '🌱', 'Your first period', [
    'First periods often start between ages 10 and 16. Signs that one may come soon include breast growth and white discharge in your underwear.',
    'The first period is often light and brown or red. It is normal for the next few periods to be irregular while your body settles.',
    'Keep a pad in your bag, and talk to someone you trust — a parent, carer, teacher or school nurse. There is nothing to be embarrassed about.',
  ], ['NHS: Starting your periods', 'UNICEF: Menstrual hygiene']),
  Article('hygiene', '🧼', 'Menstrual hygiene', [
    'Change pads every 4–6 hours, or sooner if they feel full. Change tampons at least every 4–8 hours and never leave one in overnight for longer than recommended on the pack.',
    'Wash your hands before and after changing a product. Warm water is enough for washing the outside of the vulva; you do not need scented products.',
    'Reusable cloth pads and cups should be cleaned and dried as their instructions say.',
  ], ['WHO: Menstrual health', 'UNICEF: Guidance on menstrual health']),
  Article('comfort', '🛋️', 'Everyday comfort', [
    'A warm (not hot) water bottle on your tummy or lower back can ease cramps.',
    'Gentle movement like walking, stretching or yoga can help some people feel better.',
    'Rest when you need to. If pain stops you from doing your usual day, talk to a doctor — painful periods can be treated.',
  ], ['NHS: Period pain']),
  Article('sleep', '😴', 'Sleep', [
    'Some people sleep less well just before and during their period. A regular bedtime, a cool dark room and less screen time before bed can help.',
    'A short rest during the day is fine — it can be part of a productive day.',
  ], ['NHS: Sleep and tiredness']),
  Article('hydration', '💧', 'Hydration', [
    'Drinking water through the day helps you feel more comfortable and can ease headaches and tiredness.',
    'A simple guide: drink when you feel thirsty, and a little more when it is hot or you are active. Pale yellow urine usually means you are drinking enough.',
  ], ['NHS: Water, drinks and your health']),
  Article('nutrition', '🥗', 'Nutrition', [
    'Iron helps replace what you lose during a period. Foods like lentils, beans, leafy greens, eggs, meat and fortified cereals are good sources.',
    'Vitamin C (fruit, tomatoes, peppers) helps your body take in iron.',
    'Cravings are common and okay. There is no "perfect" diet for periods — regular, balanced meals help most.',
  ], ['NHS: Iron', 'WHO: Healthy diet']),
  Article('exercise', '🧘', 'Exercise', [
    'You can exercise during your period. Many people find it eases cramps and lifts their mood.',
    'Choose what feels right that day — a walk is just as valid as a workout.',
  ], ['NHS: Period pain']),
  Article('emotions', '💜', 'Emotional wellness', [
    'Mood changes around periods are common. Being kind to yourself, rest, time outside and talking with someone can help.',
    'If low mood, anxiety or irritability before your period feel very strong or affect daily life, a doctor can help.',
  ], ['NHS: PMS']),
  Article('irregular', '🔄', 'Irregular periods', [
    'Cycles can vary — especially in the first years after periods start, after childbirth, while breastfeeding, near menopause, or with stress, weight changes or travel.',
    'BloomCycle shows a wider range when your cycles vary, so estimates stay honest.',
    'Talk to a doctor if periods stop for more than 3 months (and you are not pregnant), come more often than every 21 days, or change suddenly.',
  ], ['NHS: Irregular periods']),
  Article('products', '🩲', 'Menstrual products', [
    'Pads, period underwear, tampons and menstrual cups are all safe when used as directed. The best one is the one that feels right for you.',
    'Try different products and sizes; it is common to use more than one type.',
  ], ['NHS: Periods', 'UNICEF: Menstrual hygiene']),
  Article('doctor', '🩺', 'When to see a doctor', [
    'Please get medical help soon if you have: severe pain that stops your usual day or does not improve with simple pain relief; fainting or feeling very dizzy; bleeding that soaks a pad or tampon every hour for several hours, or large clots; bleeding during pregnancy or if you might be pregnant; bleeding after sex or between periods; periods that stop for more than 3 months.',
    'If you feel very unwell, have a high fever with a tampon in, or have heavy bleeding with dizziness, seek urgent care.',
    'BloomCycle cannot diagnose anything — it only shows what you logged.',
  ], ['NHS: Heavy periods', 'NHS: Period pain', 'ACOG: Abnormal uterine bleeding']),
];
