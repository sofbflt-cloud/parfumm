class ScentFamily {
  const ScentFamily({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.description,
    required this.notes,
    required this.colorValue,
  });

  final String id;
  final String label;
  final String shortLabel;
  final String description;
  final List<String> notes;
  final int colorValue;
}

const List<ScentFamily> scentFamilies = [
  ScentFamily(
    id: 'citrus', label: 'حمضية', shortLabel: 'حمضيات',
    description: 'قشور الحمضيات والانتعاش واللمعان الخفيف. غالباً ما تمنح العطر افتتاحية مشرقة.',
    notes: ['برغموت', 'ليمون', 'يوسفي', 'برتقال مر', 'جريب فروت'],
    colorValue: 0xFFD5A83C,
  ),
  ScentFamily(
    id: 'floral', label: 'زهرية', shortLabel: 'زهور',
    description: 'من البتلات الشفافة إلى الباقات البيضاء الكثيفة والورد المخملي.',
    notes: ['ورد', 'ياسمين', 'نيرولي', 'فاوانيا', 'سوسن', 'لافندر'],
    colorValue: 0xFFC77D8A,
  ),
  ScentFamily(
    id: 'green', label: 'خضراء', shortLabel: 'خضراء',
    description: 'أوراق مسحوقة وشاي وتين وأعشاب. إحساس طبيعي ونظيف.',
    notes: ['تين', 'شاي أخضر', 'ريحان', 'مريمية', 'طحلب البلوط'],
    colorValue: 0xFF78916D,
  ),
  ScentFamily(
    id: 'aquatic', label: 'مائية', shortLabel: 'مائية',
    description: 'هواء البحر والملح والماء والحجر المبتل والمسك النظيف.',
    notes: ['ملح البحر', 'مسك أبيض', 'نفحات بحرية', 'مطر', 'هواء الأوزون'],
    colorValue: 0xFF6694A8,
  ),
  ScentFamily(
    id: 'woody', label: 'خشبية', shortLabel: 'أخشاب',
    description: 'أرز جاف وصندل كريمي وعود وفيتيفر وجذور ترابية.',
    notes: ['عود', 'صندل', 'أرز', 'فيتيفر', 'سرو', 'خشب الكشمير'],
    colorValue: 0xFF927052,
  ),
  ScentFamily(
    id: 'amber', label: 'عنبرية', shortLabel: 'عنبر',
    description: 'راتنجات وتوابل دافئة ولمسات ذهبية تلتصق بالبشرة.',
    notes: ['عنبر', 'لبان', 'لابدانوم', 'هيل', 'زعفران', 'قرفة'],
    colorValue: 0xFFB57445,
  ),
  ScentFamily(
    id: 'gourmand', label: 'حلوة / غورماند', shortLabel: 'حلوة',
    description: 'مكونات تذكّر بالقهوة والفانيليا واللوز والكاكاو وحبوب التونكا.',
    notes: ['فانيليا', 'قهوة', 'تونكا', 'كاكاو', 'عسل', 'لوز'],
    colorValue: 0xFF9B704F,
  ),
  ScentFamily(
    id: 'smoky', label: 'مدخنة', shortLabel: 'دخان',
    description: 'بخور وجلود وقطران وخشب محترق ونفحات عميقة ذات طابع ليلي.',
    notes: ['بخور', 'جلد', 'خشب البتولا', 'تبغ', 'دخان'],
    colorValue: 0xFF625C5A,
  ),
];

ScentFamily familyById(String id) =>
    scentFamilies.firstWhere((family) => family.id == id);

class ScentMoment {
  const ScentMoment({
    required this.id,
    required this.title,
    required this.description,
    required this.familyWeights,
    required this.symbol,
  });

  final String id;
  final String title;
  final String description;
  final Map<String, double> familyWeights;
  final String symbol;
}

const List<ScentMoment> scentMoments = [
  ScentMoment(
    id: 'sea', title: 'نسيم البحر عند الفجر',
    description: 'هواء مالح ورمال رطبة وهدوء قبل بداية اليوم.',
    familyWeights: {'aquatic': 1, 'citrus': .25}, symbol: '≈',
  ),
  ScentMoment(
    id: 'citrus', title: 'تقشير برتقالة طازجة',
    description: 'رذاذ القشرة الحمضي على أطراف الأصابع.',
    familyWeights: {'citrus': 1, 'green': .2}, symbol: '✳',
  ),
  ScentMoment(
    id: 'flowers', title: 'باقة ورود ناعمة',
    description: 'بتلات رطبة ورائحة زهرية واضحة.',
    familyWeights: {'floral': 1}, symbol: '✿',
  ),
  ScentMoment(
    id: 'garden', title: 'حديقة بعد المطر',
    description: 'أوراق خضراء وتربة رطبة وهواء نقي.',
    familyWeights: {'green': 1, 'aquatic': .2}, symbol: '❋',
  ),
  ScentMoment(
    id: 'wood', title: 'خشب الصندل الدافئ',
    description: 'خشب ناعم وجاف مع لمسة كريمية.',
    familyWeights: {'woody': 1}, symbol: '⌁',
  ),
  ScentMoment(
    id: 'resin', title: 'راتنج العنبر',
    description: 'دفء ذهبي وتوابل ناعمة ورائحة غنية.',
    familyWeights: {'amber': 1, 'gourmand': .2}, symbol: '◉',
  ),
  ScentMoment(
    id: 'coffee', title: 'قهوة محمّصة',
    description: 'حبوب داكنة ورائحة دافئة حلوة قليلاً.',
    familyWeights: {'gourmand': 1, 'smoky': .2}, symbol: '☕',
  ),
  ScentMoment(
    id: 'incense', title: 'بخور في مساء هادئ',
    description: 'دخان خفيف وراتنجات وأخشاب عميقة.',
    familyWeights: {'smoky': 1, 'woody': .3}, symbol: '〰',
  ),
];
