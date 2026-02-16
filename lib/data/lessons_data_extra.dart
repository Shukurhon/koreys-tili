import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../models/exercise.dart';
import '../models/teaching_card.dart';

class LessonsDataExtra {
  static List<Lesson> get lessons => [
    // ===== 11. Qo'sh unlilar =====
    Lesson(
      id: 11,
      title: 'Qo\'sh unlilar',
      subtitle: 'ㅐ, ㅔ, ㅘ, ㅙ, ㅚ, ㅝ, ㅞ, ㅟ, ㅢ',
      icon: Icons.volume_up,
      teachingCards: _lesson11Teaching,
      exercises: _lesson11Exercises,
    ),
    // ===== 12. Qo'sh undoshlar =====
    Lesson(
      id: 12,
      title: 'Qo\'sh undoshlar',
      subtitle: 'ㄲ, ㄸ, ㅃ, ㅆ, ㅉ',
      icon: Icons.text_fields,
      teachingCards: _lesson12Teaching,
      exercises: _lesson12Exercises,
    ),
    // ===== 13. Bo'g'in tuzilishi =====
    Lesson(
      id: 13,
      title: 'Bo\'g\'in tuzilishi',
      subtitle: 'CV, CVC tuzilishi',
      icon: Icons.grid_view,
      teachingCards: _lesson13Teaching,
      exercises: _lesson13Exercises,
    ),
    // ===== 14. Tanishuv iboralari =====
    Lesson(
      id: 14,
      title: 'Tanishuv iboralari',
      subtitle: 'O\'zingizni tanishtiring',
      icon: Icons.handshake,
      teachingCards: _lesson14Teaching,
      exercises: _lesson14Exercises,
    ),
    // ===== 15. Meva va sabzavotlar =====
    Lesson(
      id: 15,
      title: 'Meva va sabzavotlar',
      subtitle: 'Mevalar va sabzavotlar',
      icon: Icons.eco,
      teachingCards: _lesson15Teaching,
      exercises: _lesson15Exercises,
    ),
    // ===== 16. Hayvonlar =====
    Lesson(
      id: 16,
      title: 'Hayvonlar',
      subtitle: 'Uy va yovvoyi hayvonlar',
      icon: Icons.pets,
      teachingCards: _lesson16Teaching,
      exercises: _lesson16Exercises,
    ),
    // ===== 17. Tana a'zolari =====
    Lesson(
      id: 17,
      title: 'Tana a\'zolari',
      subtitle: 'Bosh, qo\'l, oyoq...',
      icon: Icons.accessibility_new,
      teachingCards: _lesson17Teaching,
      exercises: _lesson17Exercises,
    ),
    // ===== 18. Kiyimlar =====
    Lesson(
      id: 18,
      title: 'Kiyimlar',
      subtitle: 'Kiyim-kechak so\'zlari',
      icon: Icons.checkroom,
      teachingCards: _lesson18Teaching,
      exercises: _lesson18Exercises,
    ),
    // ===== 19. Transport =====
    Lesson(
      id: 19,
      title: 'Transport',
      subtitle: 'Transport turlari',
      icon: Icons.directions_bus,
      teachingCards: _lesson19Teaching,
      exercises: _lesson19Exercises,
    ),
    // ===== 20. Kasb va ish joyi =====
    Lesson(
      id: 20,
      title: 'Kasb va ish joyi',
      subtitle: 'Kasblar haqida',
      icon: Icons.work,
      teachingCards: _lesson20Teaching,
      exercises: _lesson20Exercises,
    ),
    // ===== 21. Maktab va ta'lim =====
    Lesson(
      id: 21,
      title: 'Maktab va ta\'lim',
      subtitle: 'Ta\'lim so\'zlari',
      icon: Icons.school,
      teachingCards: _lesson21Teaching,
      exercises: _lesson21Exercises,
    ),
    // ===== 22. Ob-havo va fasllar =====
    Lesson(
      id: 22,
      title: 'Ob-havo va fasllar',
      subtitle: 'Ob-havo, fasllar',
      icon: Icons.wb_sunny,
      teachingCards: _lesson22Teaching,
      exercises: _lesson22Exercises,
    ),
    // ===== 23. Vaqt va sana =====
    Lesson(
      id: 23,
      title: 'Vaqt va sana',
      subtitle: 'Soat, kun, oy',
      icon: Icons.access_time,
      teachingCards: _lesson23Teaching,
      exercises: _lesson23Exercises,
    ),
    // ===== 24. Yo'nalish va joy =====
    Lesson(
      id: 24,
      title: 'Yo\'nalish va joy',
      subtitle: 'Chap, o\'ng, oldinda...',
      icon: Icons.navigation,
      teachingCards: _lesson24Teaching,
      exercises: _lesson24Exercises,
    ),
    // ===== 25. Xarid qilish =====
    Lesson(
      id: 25,
      title: 'Xarid qilish',
      subtitle: 'Do\'konda gapirish',
      icon: Icons.shopping_cart,
      teachingCards: _lesson25Teaching,
      exercises: _lesson25Exercises,
    ),
    // ===== 26. Restoran va ovqatlanish =====
    Lesson(
      id: 26,
      title: 'Restoran va ovqatlanish',
      subtitle: 'Restoranda buyurtma',
      icon: Icons.restaurant_menu,
      teachingCards: _lesson26Teaching,
      exercises: _lesson26Exercises,
    ),
    // ===== 27. Grammatika 3 =====
    Lesson(
      id: 27,
      title: 'Grammatika 3',
      subtitle: '-고 싶다, -ㄹ 수 있다',
      icon: Icons.school,
      teachingCards: _lesson27Teaching,
      exercises: _lesson27Exercises,
    ),
    // ===== 28. Grammatika 4 =====
    Lesson(
      id: 28,
      title: 'Grammatika 4',
      subtitle: 'O\'tgan va kelajak zamon',
      icon: Icons.school,
      teachingCards: _lesson28Teaching,
      exercises: _lesson28Exercises,
    ),
    // ===== 29. Kundalik gaplar =====
    Lesson(
      id: 29,
      title: 'Kundalik gaplar',
      subtitle: 'Har kungi iboralar',
      icon: Icons.chat_bubble,
      teachingCards: _lesson29Teaching,
      exercises: _lesson29Exercises,
    ),
    // ===== 30. Sayohat iboralari =====
    Lesson(
      id: 30,
      title: 'Sayohat iboralari',
      subtitle: 'Sayohatda kerakli gaplar',
      icon: Icons.flight,
      teachingCards: _lesson30Teaching,
      exercises: _lesson30Exercises,
    ),
  ];

  // ==================== LESSON 11: Qo'sh unlilar ====================
  static const List<TeachingCard> _lesson11Teaching = [
    TeachingCard(
      title: 'ㅐ',
      korean: 'ㅐ',
      uzbek: 'e (keng)',
      romanization: 'ae',
      explanation: 'ㅏ + ㅣ = ㅐ. "e" tovushiga yaqin. Misol: 개 (gae) — It',
    ),
    TeachingCard(
      title: 'ㅔ',
      korean: 'ㅔ',
      uzbek: 'e (tor)',
      romanization: 'e',
      explanation: 'ㅓ + ㅣ = ㅔ. Zamonaviy koreysda ㅐ va ㅔ deyarli bir xil talaffuz qilinadi. Misol: 세계 (segye) — Dunyo',
    ),
    TeachingCard(
      title: 'ㅘ',
      korean: 'ㅘ',
      uzbek: 'wa',
      romanization: 'wa',
      explanation: 'ㅗ + ㅏ = ㅘ. Misol: 과일 (gwail) — Meva',
    ),
    TeachingCard(
      title: 'ㅝ',
      korean: 'ㅝ',
      uzbek: 'wo',
      romanization: 'wo',
      explanation: 'ㅜ + ㅓ = ㅝ. Misol: 원 (won) — Von (Koreys puli)',
    ),
    TeachingCard(
      title: 'ㅟ',
      korean: 'ㅟ',
      uzbek: 'wi',
      romanization: 'wi',
      explanation: 'ㅜ + ㅣ = ㅟ. Misol: 위 (wi) — Ust / Yuqori',
    ),
    TeachingCard(
      title: 'ㅢ',
      korean: 'ㅢ',
      uzbek: 'ui',
      romanization: 'ui',
      explanation: 'ㅡ + ㅣ = ㅢ. Misol: 의사 (uisa) — Shifokor',
    ),
  ];

  static List<Exercise> get _lesson11Exercises => [
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅐ" qaysi ikki unlidan tuzilgan?',
      correctAnswer: 'ㅏ + ㅣ',
      options: ['ㅏ + ㅣ', 'ㅓ + ㅣ', 'ㅗ + ㅏ', 'ㅜ + ㅣ'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅘ" ning talaffuzi qanday?',
      correctAnswer: 'wa',
      options: ['wo', 'wa', 'wi', 'we'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"개" so\'zining tarjimasi nima?',
      correctAnswer: 'It',
      options: ['Mushuk', 'It', 'Qush', 'Baliq'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅝ" qaysi ikki unlidan tuzilgan?',
      correctAnswer: 'ㅜ + ㅓ',
      options: ['ㅗ + ㅏ', 'ㅜ + ㅓ', 'ㅜ + ㅣ', 'ㅡ + ㅣ'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"의사" so\'zining tarjimasi nima?',
      correctAnswer: 'Shifokor',
      options: ['O\'qituvchi', 'Shifokor', 'Talaba', 'Oshpaz'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"wi" ovozi qaysi qo\'sh unli?',
      correctAnswer: 'ㅟ',
      options: ['ㅘ', 'ㅝ', 'ㅟ', 'ㅢ'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"과일" so\'zining tarjimasi nima?',
      correctAnswer: 'Meva',
      options: ['Sabzavot', 'Meva', 'Ovqat', 'Ichimlik'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅔ" ning talaffuzi qanday?',
      correctAnswer: 'e',
      options: ['ae', 'e', 'a', 'i'],
    ),
  ];

  // ==================== LESSON 12: Qo'sh undoshlar ====================
  static const List<TeachingCard> _lesson12Teaching = [
    TeachingCard(
      title: 'ㄲ',
      korean: 'ㄲ',
      uzbek: 'kk (qattiq k)',
      romanization: 'kk',
      explanation: 'ㄱ ning kuchaytirilgan shakli. Tomoqdan chiqadi. Misol: 꽃 (kkot) — Gul',
    ),
    TeachingCard(
      title: 'ㄸ',
      korean: 'ㄸ',
      uzbek: 'tt (qattiq t)',
      romanization: 'tt',
      explanation: 'ㄷ ning kuchaytirilgan shakli. Misol: 딸기 (ttalgi) — Qulupnay',
    ),
    TeachingCard(
      title: 'ㅃ',
      korean: 'ㅃ',
      uzbek: 'pp (qattiq p)',
      romanization: 'pp',
      explanation: 'ㅂ ning kuchaytirilgan shakli. Misol: 빵 (ppang) — Non',
    ),
    TeachingCard(
      title: 'ㅆ',
      korean: 'ㅆ',
      uzbek: 'ss (qattiq s)',
      romanization: 'ss',
      explanation: 'ㅅ ning kuchaytirilgan shakli. Misol: 쓰다 (sseuda) — Yozmoq',
    ),
    TeachingCard(
      title: 'ㅉ',
      korean: 'ㅉ',
      uzbek: 'jj (qattiq j)',
      romanization: 'jj',
      explanation: 'ㅈ ning kuchaytirilgan shakli. Misol: 찌개 (jjigae) — Sho\'rva turi',
    ),
  ];

  static List<Exercise> get _lesson12Exercises => [
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㄲ" qaysi undoshning kuchaytirilgan shakli?',
      correctAnswer: 'ㄱ',
      options: ['ㄱ', 'ㄴ', 'ㄷ', 'ㅂ'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"꽃" so\'zining tarjimasi nima?',
      correctAnswer: 'Gul',
      options: ['Daraxt', 'Gul', 'O\'t', 'Barg'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"빵" so\'zining tarjimasi nima?',
      correctAnswer: 'Non',
      options: ['Guruch', 'Non', 'Tort', 'Shirinlik'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅃ" ning talaffuzi qanday?',
      correctAnswer: 'pp (qattiq p)',
      options: ['b/p', 'pp (qattiq p)', 'p (kuchli)', 'bb'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"딸기" so\'zining tarjimasi nima?',
      correctAnswer: 'Qulupnay',
      options: ['Olma', 'Banan', 'Qulupnay', 'Uzum'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Yozmoq" koreyscha fe\'li qaysi?',
      correctAnswer: '쓰다',
      options: ['읽다', '쓰다', '보다', '듣다'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"ㅆ" qaysi undoshning kuchaytirilgan shakli?',
      correctAnswer: 'ㅅ',
      options: ['ㅈ', 'ㅅ', 'ㅎ', 'ㅊ'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"찌개" so\'zining tarjimasi nima?',
      correctAnswer: 'Sho\'rva turi',
      options: ['Ramen', 'Sho\'rva turi', 'Kimchi', 'Bibimbap'],
    ),
  ];

  // ==================== LESSON 13: Bo'g'in tuzilishi ====================
  static const List<TeachingCard> _lesson13Teaching = [
    TeachingCard(
      title: 'CV tuzilishi',
      korean: '가, 나, 다',
      uzbek: 'Undosh + Unli',
      romanization: 'ga, na, da',
      explanation: 'Eng oddiy bo\'g\'in: Undosh + Unli. Masalan: 가 (ga), 나 (na), 다 (da). Har bir blokda kamida 1 undosh va 1 unli bo\'ladi.',
    ),
    TeachingCard(
      title: 'CVC tuzilishi',
      korean: '한, 국, 말',
      uzbek: 'Undosh + Unli + Undosh',
      romanization: 'han, guk, mal',
      explanation: 'Yopiq bo\'g\'in: Undosh + Unli + Undosh (batchim). Masalan: 한 (han), 국 (guk). Oxirgi undosh "batchim" deyiladi.',
    ),
    TeachingCard(
      title: 'Batchim',
      korean: '받침',
      uzbek: 'Ostki undosh',
      romanization: 'batchim',
      explanation: 'Bo\'g\'inning ostki qismi. Masalan: 밥 (bap) dagi "ㅂ", 한 (han) dagi "ㄴ". Batchim talaffuzni o\'zgartiradi.',
    ),
    TeachingCard(
      title: '한국어 so\'zi',
      korean: '한국어',
      uzbek: 'Koreys tili',
      romanization: 'hangugeo',
      explanation: '한 (han) + 국 (guk) + 어 (eo) = Koreys tili. Har bir bo\'g\'in alohida blok!',
    ),
    TeachingCard(
      title: 'ㅇ boshlanish',
      korean: '아, 이, 우',
      uzbek: 'Unlidan boshlanadigan bo\'g\'in',
      romanization: 'a, i, u',
      explanation: 'Unli bilan boshlanadigan bo\'g\'inda ㅇ placeholder sifatida yoziladi. 아 = a, 이 = i, 우 = u.',
    ),
  ];

  static List<Exercise> get _lesson13Exercises => [
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"가" bo\'g\'inining tuzilishi qanday?',
      correctAnswer: 'Undosh + Unli (CV)',
      options: ['Undosh + Unli (CV)', 'Undosh + Unli + Undosh (CVC)', 'Faqat Unli', 'Faqat Undosh'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"한" bo\'g\'inida batchim (ostki undosh) qaysi?',
      correctAnswer: 'ㄴ',
      options: ['ㅎ', 'ㅏ', 'ㄴ', 'ㄱ'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"받침" nima?',
      correctAnswer: 'Bo\'g\'inning ostki undoshi',
      options: ['Bo\'g\'inning ustki qismi', 'Bo\'g\'inning ostki undoshi', 'Qo\'sh unli', 'Qo\'sh undosh'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"한국어" so\'zining tarjimasi nima?',
      correctAnswer: 'Koreys tili',
      options: ['Xitoy tili', 'Koreys tili', 'Yapon tili', 'Ingliz tili'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: 'Unli bilan boshlanadigan bo\'g\'inda qaysi harf placeholder?',
      correctAnswer: 'ㅇ',
      options: ['ㅎ', 'ㅇ', 'ㄴ', 'ㅁ'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"밥" so\'zida nechta bo\'g\'in bor?',
      correctAnswer: '1',
      options: ['1', '2', '3', '0'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"국" bo\'g\'inining tuzilishi qanday?',
      correctAnswer: 'ㄱ + ㅜ + ㄱ (CVC)',
      options: ['ㄱ + ㅜ (CV)', 'ㄱ + ㅜ + ㄱ (CVC)', 'ㅜ + ㄱ (VC)', 'ㄱ + ㅜ + ㅋ (CVC)'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"사랑" so\'zida nechta bo\'g\'in bor?',
      correctAnswer: '2',
      options: ['1', '2', '3', '4'],
    ),
  ];

  // ==================== LESSON 14: Tanishuv iboralari ====================
  static const List<TeachingCard> _lesson14Teaching = [
    TeachingCard(
      title: 'Ismim...',
      korean: '제 이름은 ... 입니다',
      uzbek: 'Mening ismim ... dir',
      romanization: 'Je ireumeun ... imnida',
      explanation: '제 (je) = mening (rasmiy), 이름 (ireum) = ism. Tanishuvda birinchi aytiladigan gap.',
    ),
    TeachingCard(
      title: 'Qayerdansiz?',
      korean: '어디에서 왔어요?',
      uzbek: 'Qayerdan keldingiz?',
      romanization: 'Eodieseo wasseoyo?',
      explanation: '어디 = qayer, 에서 = ...dan, 왔어요 = keldingiz. Tanishuvda ko\'p so\'raladi.',
    ),
    TeachingCard(
      title: 'Men O\'zbekistondanman',
      korean: '우즈베키스탄에서 왔어요',
      uzbek: 'O\'zbekistondan keldim',
      romanization: 'Ujeubekiseutaneseo wasseoyo',
      explanation: 'Mamlakat nomi + 에서 왔어요 = ...dan keldim.',
    ),
    TeachingCard(
      title: 'Tanishganimdan xursandman',
      korean: '만나서 반갑습니다',
      uzbek: 'Tanishganimdan xursandman',
      romanization: 'Mannaseo bangapseumnida',
      explanation: 'Rasmiy tanishuv gapi. Birinchi uchrashuvda ishlatiladi.',
    ),
    TeachingCard(
      title: 'Yoshingiz nechida?',
      korean: '몇 살이에요?',
      uzbek: 'Yoshingiz nechida?',
      romanization: 'Myeot sarieyo?',
      explanation: '몇 = necha, 살 = yosh. Koreysda yosh juda muhim — hurmat darajasi yoshga bog\'liq!',
    ),
    TeachingCard(
      title: 'Kasbingiz nima?',
      korean: '직업이 뭐예요?',
      uzbek: 'Kasbingiz nima?',
      romanization: 'Jigeopi mwoyeyo?',
      explanation: '직업 (jigeop) = kasb, 뭐 (mwo) = nima. Tanishuvda ko\'p ishlatiladigan savol.',
    ),
  ];

  static List<Exercise> get _lesson14Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"제 이름은 ... 입니다" gapining tarjimasi nima?',
      correctAnswer: 'Mening ismim ... dir',
      options: ['Mening ismim ... dir', 'Sizning ismingiz nima?', 'Men talabaman', 'Men keldim'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"만나서 반갑습니다" gapining tarjimasi nima?',
      correctAnswer: 'Tanishganimdan xursandman',
      options: ['Salom', 'Xayr', 'Tanishganimdan xursandman', 'Rahmat'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Qayerdan keldingiz?" koreyscha qanday?',
      correctAnswer: '어디에서 왔어요?',
      options: ['어디에서 왔어요?', '몇 살이에요?', '이름이 뭐예요?', '직업이 뭐예요?'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"몇 살이에요?" gapining tarjimasi nima?',
      correctAnswer: 'Yoshingiz nechida?',
      options: ['Ismingiz nima?', 'Yoshingiz nechida?', 'Qayerdansiz?', 'Kasbingiz nima?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Tanishganimdan xursandman" koreyscha qanday?',
      correctAnswer: '만나서 반갑습니다',
      options: ['안녕하세요', '감사합니다', '만나서 반갑습니다', '미안합니다'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"직업이 뭐예요?" gapining tarjimasi nima?',
      correctAnswer: 'Kasbingiz nima?',
      options: ['Ismingiz nima?', 'Yoshingiz nechida?', 'Kasbingiz nima?', 'Telefon raqamingiz?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"O\'zbekistondan keldim" koreyscha qanday?',
      correctAnswer: '우즈베키스탄에서 왔어요',
      options: ['한국에서 왔어요', '우즈베키스탄에서 왔어요', '미국에서 왔어요', '일본에서 왔어요'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"제" so\'zi nima ma\'noni bildiradi?',
      correctAnswer: 'Mening (rasmiy)',
      options: ['Sening', 'Mening (rasmiy)', 'Uning', 'Bizning'],
    ),
  ];

  // ==================== LESSON 15: Meva va sabzavotlar ====================
  static const List<TeachingCard> _lesson15Teaching = [
    TeachingCard(
      title: 'Olma',
      korean: '사과',
      uzbek: 'Olma',
      romanization: 'sagwa',
      explanation: 'Koreys madaniyatida olma juda mashhur meva. "사과" shuningdek "uzr" ma\'nosini ham beradi!',
    ),
    TeachingCard(
      title: 'Banan va Uzum',
      korean: '바나나 / 포도',
      uzbek: 'Banan / Uzum',
      romanization: 'banana / podo',
      explanation: '바나나 — xalqaro so\'z, oson eslab qolish mumkin. 포도 — uzum, sharob ham shu so\'zdan.',
    ),
    TeachingCard(
      title: 'Tarvuz va Qulupnay',
      korean: '수박 / 딸기',
      uzbek: 'Tarvuz / Qulupnay',
      romanization: 'subak / ttalgi',
      explanation: '수박 = suv + toshbaqa (shakli o\'xshash!). 딸기 = qulupnay (qo\'sh undosh ㄸ bilan).',
    ),
    TeachingCard(
      title: 'Sabzavotlar',
      korean: '당근 / 감자 / 양파',
      uzbek: 'Sabzi / Kartoshka / Piyoz',
      romanization: 'danggeun / gamja / yangpa',
      explanation: 'Eng ko\'p ishlatiladigan sabzavotlar. Koreys oshxonasida piyoz (양파) juda muhim!',
    ),
    TeachingCard(
      title: 'Ko\'katlar',
      korean: '배추 / 오이',
      uzbek: 'Xitoy karami / Bodring',
      romanization: 'baechu / oi',
      explanation: '배추 — kimchi tayyorlashda asosiy ingredient. 오이 — bodring, yozda juda mashhur.',
    ),
  ];

  static List<Exercise> get _lesson15Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"사과" so\'zining tarjimasi nima?',
      correctAnswer: 'Olma',
      options: ['Uzum', 'Olma', 'Banan', 'Tarvuz'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Banan" koreyscha qanday?',
      correctAnswer: '바나나',
      options: ['사과', '바나나', '포도', '딸기'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"수박" so\'zining tarjimasi nima?',
      correctAnswer: 'Tarvuz',
      options: ['Qulupnay', 'Olma', 'Tarvuz', 'Uzum'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"감자" so\'zining tarjimasi nima?',
      correctAnswer: 'Kartoshka',
      options: ['Sabzi', 'Kartoshka', 'Piyoz', 'Bodring'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Sabzi" koreyscha qanday?',
      correctAnswer: '당근',
      options: ['감자', '양파', '당근', '오이'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"배추" so\'zining tarjimasi nima?',
      correctAnswer: 'Xitoy karami',
      options: ['Bodring', 'Xitoy karami', 'Sabzi', 'Piyoz'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Piyoz" koreyscha qanday?',
      correctAnswer: '양파',
      options: ['당근', '감자', '양파', '배추'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"포도" so\'zining tarjimasi nima?',
      correctAnswer: 'Uzum',
      options: ['Olma', 'Tarvuz', 'Banan', 'Uzum'],
    ),
  ];

  // ==================== LESSON 16: Hayvonlar ====================
  static const List<TeachingCard> _lesson16Teaching = [
    TeachingCard(
      title: 'It va Mushuk',
      korean: '개 / 고양이',
      uzbek: 'It / Mushuk',
      romanization: 'gae / goyangi',
      explanation: 'Koreysda it va mushuk eng mashhur uy hayvonlari. 강아지 (gangaji) = kuchukcha.',
    ),
    TeachingCard(
      title: 'Qush va Baliq',
      korean: '새 / 물고기',
      uzbek: 'Qush / Baliq',
      romanization: 'sae / mulgogi',
      explanation: '물 = suv, 고기 = go\'sht, 물고기 = "suv go\'shti" = baliq!',
    ),
    TeachingCard(
      title: 'Ot va Sigir',
      korean: '말 / 소',
      uzbek: 'Ot / Sigir',
      romanization: 'mal / so',
      explanation: '말 shuningdek "so\'z" ma\'nosini ham beradi. 소 = sigir, go\'sht uchun 소고기 (sogogi).',
    ),
    TeachingCard(
      title: 'Cho\'chqa va Tovuq',
      korean: '돼지 / 닭',
      uzbek: 'Cho\'chqa / Tovuq',
      romanization: 'dwaeji / dak',
      explanation: '돼지고기 (dwaejigogi) = cho\'chqa go\'shti, 닭고기 (dakgogi) = tovuq go\'shti.',
    ),
    TeachingCard(
      title: 'Hayvon va Ayiq',
      korean: '동물 / 곰 / 호랑이',
      uzbek: 'Hayvon / Ayiq / Yo\'lbars',
      romanization: 'dongmul / gom / horangi',
      explanation: '호랑이 — Koreys madaniyatida muhim ramz. Ko\'pgina afsonalarda uchraydi.',
    ),
  ];

  static List<Exercise> get _lesson16Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"고양이" so\'zining tarjimasi nima?',
      correctAnswer: 'Mushuk',
      options: ['It', 'Mushuk', 'Qush', 'Baliq'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Baliq" koreyscha qanday?',
      correctAnswer: '물고기',
      options: ['새', '물고기', '말', '소'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"말" so\'zining tarjimasi nima?',
      correctAnswer: 'Ot',
      options: ['Sigir', 'Ot', 'Qo\'y', 'Echki'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"호랑이" so\'zining tarjimasi nima?',
      correctAnswer: 'Yo\'lbars',
      options: ['Ayiq', 'Yo\'lbars', 'Sher', 'Bo\'ri'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"It" koreyscha qanday?',
      correctAnswer: '개',
      options: ['개', '고양이', '새', '곰'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"돼지" so\'zining tarjimasi nima?',
      correctAnswer: 'Cho\'chqa',
      options: ['Tovuq', 'Sigir', 'Cho\'chqa', 'Qo\'y'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Tovuq" koreyscha qanday?',
      correctAnswer: '닭',
      options: ['돼지', '닭', '소', '말'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"동물" so\'zining tarjimasi nima?',
      correctAnswer: 'Hayvon',
      options: ['Odam', 'Hayvon', 'O\'simlik', 'Tabiat'],
    ),
  ];

  // ==================== LESSON 17: Tana a'zolari ====================
  static const List<TeachingCard> _lesson17Teaching = [
    TeachingCard(
      title: 'Bosh va Yuz',
      korean: '머리 / 얼굴',
      uzbek: 'Bosh / Yuz',
      romanization: 'meori / eolgul',
      explanation: '머리 — bosh yoki soch ma\'nosida ham ishlatiladi. "머리가 아파요" = Boshim og\'riyapti.',
    ),
    TeachingCard(
      title: 'Ko\'z va Quloq',
      korean: '눈 / 귀 / 코',
      uzbek: 'Ko\'z / Quloq / Burun',
      romanization: 'nun / gwi / ko',
      explanation: '눈 shuningdek "qor" ma\'nosini ham beradi! 코 = burun, 코끼리 (kokkiri) = fil.',
    ),
    TeachingCard(
      title: 'Og\'iz va Tish',
      korean: '입 / 이',
      uzbek: 'Og\'iz / Tish',
      romanization: 'ip / i',
      explanation: '입 = og\'iz. 이 = tish (shuningdek "bu" ma\'nosida ham). 이를 닦다 = tish yuvmoq.',
    ),
    TeachingCard(
      title: 'Qo\'l va Oyoq',
      korean: '손 / 발',
      uzbek: 'Qo\'l (kaft) / Oyoq (panja)',
      romanization: 'son / bal',
      explanation: '손 = qo\'l kafti, 팔 = qo\'l (yelkadan), 발 = oyoq panjasi, 다리 = oyoq (umuman).',
    ),
    TeachingCard(
      title: 'Yelka va Orqa',
      korean: '어깨 / 등',
      uzbek: 'Yelka / Orqa',
      romanization: 'eokkae / deung',
      explanation: '"어깨" K-pop raqslarida ko\'p uchraydi! "등" = orqa, tik turish uchun muhim.',
    ),
  ];

  static List<Exercise> get _lesson17Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"머리" so\'zining tarjimasi nima?',
      correctAnswer: 'Bosh',
      options: ['Yuz', 'Bosh', 'Ko\'z', 'Quloq'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Ko\'z" koreyscha qanday?',
      correctAnswer: '눈',
      options: ['눈', '귀', '코', '입'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"손" so\'zining tarjimasi nima?',
      correctAnswer: 'Qo\'l (kaft)',
      options: ['Oyoq', 'Qo\'l (kaft)', 'Barmoq', 'Yelka'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"귀" so\'zining tarjimasi nima?',
      correctAnswer: 'Quloq',
      options: ['Ko\'z', 'Burun', 'Quloq', 'Og\'iz'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Burun" koreyscha qanday?',
      correctAnswer: '코',
      options: ['눈', '귀', '코', '이'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"발" so\'zining tarjimasi nima?',
      correctAnswer: 'Oyoq (panja)',
      options: ['Qo\'l', 'Oyoq (panja)', 'Yelka', 'Orqa'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Og\'iz" koreyscha qanday?',
      correctAnswer: '입',
      options: ['코', '이', '입', '귀'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"어깨" so\'zining tarjimasi nima?',
      correctAnswer: 'Yelka',
      options: ['Orqa', 'Bosh', 'Yelka', 'Qo\'l'],
    ),
  ];

  // ==================== LESSON 18: Kiyimlar ====================
  static const List<TeachingCard> _lesson18Teaching = [
    TeachingCard(
      title: 'Ko\'ylak va Shim',
      korean: '셔츠 / 바지',
      uzbek: 'Ko\'ylak / Shim',
      romanization: 'syeocheu / baji',
      explanation: '셔츠 — ingliz tilidan (shirt). 바지 — shim, koreys milliy kiyimi ham "바지" deyiladi.',
    ),
    TeachingCard(
      title: 'Ko\'yilak va Yubka',
      korean: '원피스 / 치마',
      uzbek: 'Ko\'ylak (bir bo\'lakli) / Yubka',
      romanization: 'wonpiseu / chima',
      explanation: '원피스 = one-piece, 치마 = yubka. Hanbok (한복) — koreys milliy kiyimi.',
    ),
    TeachingCard(
      title: 'Poyabzal',
      korean: '신발 / 구두 / 운동화',
      uzbek: 'Poyabzal / Tuflya / Krossovka',
      romanization: 'sinbal / gudu / undonghwa',
      explanation: '신발 = umumiy poyabzal, 구두 = rasmiy tuflya, 운동화 = sport poyabzali.',
    ),
    TeachingCard(
      title: 'Bosh kiyimi va Aksessuar',
      korean: '모자 / 안경',
      uzbek: 'Shapka / Ko\'zoynak',
      romanization: 'moja / angyeong',
      explanation: '모자 = har qanday bosh kiyimi. 안경 = ko\'zoynak (안 = ko\'z, 경 = oyna).',
    ),
    TeachingCard(
      title: 'Kurtka va Palto',
      korean: '자켓 / 코트',
      uzbek: 'Kurtka / Palto',
      romanization: 'jaket / koteu',
      explanation: 'Ikkalasi ham ingliz tilidan olingan so\'zlar. Koreysda ko\'p xorijiy so\'zlar ishlatiladi.',
    ),
  ];

  static List<Exercise> get _lesson18Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"바지" so\'zining tarjimasi nima?',
      correctAnswer: 'Shim',
      options: ['Ko\'ylak', 'Shim', 'Yubka', 'Kurtka'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Ko\'ylak" koreyscha qanday?',
      correctAnswer: '셔츠',
      options: ['셔츠', '바지', '치마', '코트'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"신발" so\'zining tarjimasi nima?',
      correctAnswer: 'Poyabzal',
      options: ['Shapka', 'Poyabzal', 'Ko\'zoynak', 'Kurtka'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"안경" so\'zining tarjimasi nima?',
      correctAnswer: 'Ko\'zoynak',
      options: ['Shapka', 'Soat', 'Ko\'zoynak', 'Uzuk'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Yubka" koreyscha qanday?',
      correctAnswer: '치마',
      options: ['원피스', '치마', '셔츠', '바지'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"모자" so\'zining tarjimasi nima?',
      correctAnswer: 'Shapka',
      options: ['Ko\'zoynak', 'Shapka', 'Galstuk', 'Sharf'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Krossovka" koreyscha qanday?',
      correctAnswer: '운동화',
      options: ['신발', '구두', '운동화', '슬리퍼'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"코트" so\'zining tarjimasi nima?',
      correctAnswer: 'Palto',
      options: ['Kurtka', 'Ko\'ylak', 'Shim', 'Palto'],
    ),
  ];

  // ==================== LESSON 19: Transport ====================
  static const List<TeachingCard> _lesson19Teaching = [
    TeachingCard(
      title: 'Avtobus va Taksi',
      korean: '버스 / 택시',
      uzbek: 'Avtobus / Taksi',
      romanization: 'beoseu / taeksi',
      explanation: 'Seulda avtobus tizimi juda rivojlangan. T-money kartasi bilan to\'lash mumkin.',
    ),
    TeachingCard(
      title: 'Metro',
      korean: '지하철',
      uzbek: 'Metro',
      romanization: 'jihacheol',
      explanation: '지하 = er osti, 철 = temir. Seul metrosi dunyodagi eng katta metrolardan biri!',
    ),
    TeachingCard(
      title: 'Mashina va Velosiped',
      korean: '자동차 / 자전거',
      uzbek: 'Mashina / Velosiped',
      romanization: 'jadongcha / jajeongeo',
      explanation: '자동 = avtomatik, 차 = transport. 자전거 = velosiped (자 = o\'z, 전 = aylantirmoq).',
    ),
    TeachingCard(
      title: 'Samolyot va Kema',
      korean: '비행기 / 배',
      uzbek: 'Samolyot / Kema',
      romanization: 'bihaenggi / bae',
      explanation: '비행 = uchish, 기 = mashina. 배 shuningdek "oshqozon" va "nok" ma\'nolarini ham beradi!',
    ),
    TeachingCard(
      title: 'Poyezd',
      korean: '기차 / KTX',
      uzbek: 'Poyezd / Tezkor poyezd',
      romanization: 'gicha / KTX',
      explanation: 'KTX — Korea Train Express. Seuldan Busanga 2.5 soatda yetib boradi!',
    ),
  ];

  static List<Exercise> get _lesson19Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"지하철" so\'zining tarjimasi nima?',
      correctAnswer: 'Metro',
      options: ['Avtobus', 'Metro', 'Poyezd', 'Taksi'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Avtobus" koreyscha qanday?',
      correctAnswer: '버스',
      options: ['버스', '택시', '기차', '배'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"비행기" so\'zining tarjimasi nima?',
      correctAnswer: 'Samolyot',
      options: ['Kema', 'Poyezd', 'Samolyot', 'Raketa'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"자전거" so\'zining tarjimasi nima?',
      correctAnswer: 'Velosiped',
      options: ['Mashina', 'Velosiped', 'Mototsikl', 'Samolyot'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Mashina" koreyscha qanday?',
      correctAnswer: '자동차',
      options: ['자전거', '자동차', '버스', '택시'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"배" transport sifatida nima?',
      correctAnswer: 'Kema',
      options: ['Avtobus', 'Poyezd', 'Kema', 'Samolyot'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Taksi" koreyscha qanday?',
      correctAnswer: '택시',
      options: ['버스', '택시', '지하철', '기차'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"기차" so\'zining tarjimasi nima?',
      correctAnswer: 'Poyezd',
      options: ['Metro', 'Avtobus', 'Kema', 'Poyezd'],
    ),
  ];

  // ==================== LESSON 20: Kasb va ish joyi ====================
  static const List<TeachingCard> _lesson20Teaching = [
    TeachingCard(
      title: 'O\'qituvchi va Shifokor',
      korean: '선생님 / 의사',
      uzbek: 'O\'qituvchi / Shifokor',
      romanization: 'seonsaengnim / uisa',
      explanation: '선생님 — hurmat bilan "o\'qituvchi" yoki "ustoz". -님 = hurmat qo\'shimchasi.',
    ),
    TeachingCard(
      title: 'Talaba va Muhandis',
      korean: '학생 / 엔지니어',
      uzbek: 'Talaba / Muhandis',
      romanization: 'haksaeng / enjinieo',
      explanation: '학 = o\'quv, 생 = odam. 학생 = o\'quvchi/talaba.',
    ),
    TeachingCard(
      title: 'Oshpaz va Haydovchi',
      korean: '요리사 / 운전기사',
      uzbek: 'Oshpaz / Haydovchi',
      romanization: 'yorisa / unjeon-gisa',
      explanation: '요리 = ovqat pishirish, 사 = mutaxassis. 운전 = haydash.',
    ),
    TeachingCard(
      title: 'Politsiyachi va O\'t o\'chiruvchi',
      korean: '경찰관 / 소방관',
      uzbek: 'Politsiyachi / O\'t o\'chiruvchi',
      romanization: 'gyeongchalgwan / sobang-gwan',
      explanation: '관 = xodim/mansab. Koreys politsiyasi 경찰 (gyeongchal) deyiladi.',
    ),
    TeachingCard(
      title: 'Kompaniya va Ofis',
      korean: '회사 / 사무실',
      uzbek: 'Kompaniya / Ofis',
      romanization: 'hoesa / samusil',
      explanation: '회사원 (hoesawon) = ofis xodimi. Koreysda "회사에 다녀요" = Ishga boraman.',
    ),
  ];

  static List<Exercise> get _lesson20Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"선생님" so\'zining tarjimasi nima?',
      correctAnswer: 'O\'qituvchi',
      options: ['Shifokor', 'O\'qituvchi', 'Talaba', 'Muhandis'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Shifokor" koreyscha qanday?',
      correctAnswer: '의사',
      options: ['선생님', '의사', '간호사', '약사'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"학생" so\'zining tarjimasi nima?',
      correctAnswer: 'Talaba',
      options: ['O\'qituvchi', 'Oshpaz', 'Talaba', 'Haydovchi'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"요리사" so\'zining tarjimasi nima?',
      correctAnswer: 'Oshpaz',
      options: ['Haydovchi', 'Oshpaz', 'Politsiyachi', 'Muhandis'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Haydovchi" koreyscha qanday?',
      correctAnswer: '운전기사',
      options: ['요리사', '운전기사', '경찰관', '소방관'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"회사" so\'zining tarjimasi nima?',
      correctAnswer: 'Kompaniya',
      options: ['Maktab', 'Kasalxona', 'Kompaniya', 'Do\'kon'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Politsiyachi" koreyscha qanday?',
      correctAnswer: '경찰관',
      options: ['소방관', '경찰관', '군인', '판사'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"사무실" so\'zining tarjimasi nima?',
      correctAnswer: 'Ofis',
      options: ['Kompaniya', 'Ofis', 'Fabrika', 'Do\'kon'],
    ),
  ];

  // ==================== LESSON 21: Maktab va ta'lim ====================
  static const List<TeachingCard> _lesson21Teaching = [
    TeachingCard(
      title: 'Maktab',
      korean: '학교',
      uzbek: 'Maktab',
      romanization: 'hakgyo',
      explanation: '학 = o\'quv, 교 = ta\'lim joyi. 초등학교 = boshlang\'ich maktab, 중학교 = o\'rta maktab, 고등학교 = litsev.',
    ),
    TeachingCard(
      title: 'Universitet',
      korean: '대학교',
      uzbek: 'Universitet',
      romanization: 'daehakgyo',
      explanation: '대 = katta, 학교 = maktab. Koreysda universitetga kirish uchun 수능 (suneung) imtihoni topshiriladi.',
    ),
    TeachingCard(
      title: 'Kitob va Daftar',
      korean: '책 / 공책',
      uzbek: 'Kitob / Daftar',
      romanization: 'chaek / gongchaek',
      explanation: '책 = kitob. 공 = bo\'sh, 공책 = bo\'sh kitob = daftar.',
    ),
    TeachingCard(
      title: 'Qalam va Ruchka',
      korean: '연필 / 볼펜',
      uzbek: 'Qalam / Ruchka',
      romanization: 'yeonpil / bolpen',
      explanation: '연필 = qalam (ko\'mir). 볼펜 = ball pen (inglizchadan). 지우개 (jiugae) = o\'chirg\'ich.',
    ),
    TeachingCard(
      title: 'Sinf va Dars',
      korean: '교실 / 수업',
      uzbek: 'Sinf xonasi / Dars',
      romanization: 'gyosil / sueop',
      explanation: '교실 = sinf xonasi. 수업 = dars/mashg\'ulot. "수업이 시작해요" = Dars boshlanadi.',
    ),
  ];

  static List<Exercise> get _lesson21Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"학교" so\'zining tarjimasi nima?',
      correctAnswer: 'Maktab',
      options: ['Universitet', 'Maktab', 'Kutubxona', 'Kasalxona'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Universitet" koreyscha qanday?',
      correctAnswer: '대학교',
      options: ['학교', '대학교', '중학교', '고등학교'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"책" so\'zining tarjimasi nima?',
      correctAnswer: 'Kitob',
      options: ['Daftar', 'Kitob', 'Qalam', 'Ruchka'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"공책" so\'zining tarjimasi nima?',
      correctAnswer: 'Daftar',
      options: ['Kitob', 'Daftar', 'Ruchka', 'Sumka'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Qalam" koreyscha qanday?',
      correctAnswer: '연필',
      options: ['볼펜', '연필', '지우개', '가위'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"수업" so\'zining tarjimasi nima?',
      correctAnswer: 'Dars',
      options: ['Sinf', 'Dars', 'Imtihon', 'Uyga vazifa'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Sinf xonasi" koreyscha qanday?',
      correctAnswer: '교실',
      options: ['학교', '교실', '도서관', '수업'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"볼펜" so\'zining tarjimasi nima?',
      correctAnswer: 'Ruchka',
      options: ['Qalam', 'Ruchka', 'Marker', 'Bo\'r'],
    ),
  ];

  // ==================== LESSON 22: Ob-havo va fasllar ====================
  static const List<TeachingCard> _lesson22Teaching = [
    TeachingCard(
      title: 'Ob-havo',
      korean: '날씨',
      uzbek: 'Ob-havo',
      romanization: 'nalssi',
      explanation: '"오늘 날씨가 좋아요" = Bugun ob-havo yaxshi. Koreysda ob-havo haqida gaplashish odatiy!',
    ),
    TeachingCard(
      title: 'Issiq va Sovuq',
      korean: '덥다 / 춥다',
      uzbek: 'Issiq / Sovuq',
      romanization: 'deopda / chupda',
      explanation: '"더워요" = Issiq. "추워요" = Sovuq. Koreys yozlari juda issiq va nam!',
    ),
    TeachingCard(
      title: 'Yomg\'ir va Qor',
      korean: '비 / 눈',
      uzbek: 'Yomg\'ir / Qor',
      romanization: 'bi / nun',
      explanation: '"비가 와요" = Yomg\'ir yog\'yapti. "눈이 와요" = Qor yog\'yapti. 눈 = qor va ko\'z!',
    ),
    TeachingCard(
      title: 'Fasllar',
      korean: '봄 / 여름 / 가을 / 겨울',
      uzbek: 'Bahor / Yoz / Kuz / Qish',
      romanization: 'bom / yeoreum / gaeul / gyeoul',
      explanation: 'Koreysda 4 fasl aniq ajratiladi. 봄 = bahor (aprel-may), 가을 = kuz (sentabr-noyabr).',
    ),
    TeachingCard(
      title: 'Bulutli va Shamol',
      korean: '흐리다 / 바람',
      uzbek: 'Bulutli / Shamol',
      romanization: 'heurida / baram',
      explanation: '"흐린 날" = bulutli kun. "바람이 불어요" = Shamol esyapti.',
    ),
  ];

  static List<Exercise> get _lesson22Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"날씨" so\'zining tarjimasi nima?',
      correctAnswer: 'Ob-havo',
      options: ['Fasl', 'Ob-havo', 'Harorat', 'Yomg\'ir'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Bahor" koreyscha qanday?',
      correctAnswer: '봄',
      options: ['봄', '여름', '가을', '겨울'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"비" so\'zining tarjimasi nima?',
      correctAnswer: 'Yomg\'ir',
      options: ['Qor', 'Yomg\'ir', 'Shamol', 'Bulut'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"겨울" so\'zining tarjimasi nima?',
      correctAnswer: 'Qish',
      options: ['Bahor', 'Yoz', 'Kuz', 'Qish'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Yoz" koreyscha qanday?',
      correctAnswer: '여름',
      options: ['봄', '여름', '가을', '겨울'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"바람" so\'zining tarjimasi nima?',
      correctAnswer: 'Shamol',
      options: ['Yomg\'ir', 'Qor', 'Shamol', 'Bulut'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Sovuq" koreyscha qanday?',
      correctAnswer: '춥다',
      options: ['덥다', '춥다', '흐리다', '맑다'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"가을" so\'zining tarjimasi nima?',
      correctAnswer: 'Kuz',
      options: ['Bahor', 'Yoz', 'Kuz', 'Qish'],
    ),
  ];

  // ==================== LESSON 23: Vaqt va sana ====================
  static const List<TeachingCard> _lesson23Teaching = [
    TeachingCard(
      title: 'Soat',
      korean: '시 / 분',
      uzbek: 'Soat / Minut',
      romanization: 'si / bun',
      explanation: '시 = soat (koreys raqamlari bilan), 분 = minut (sino-koreys raqamlari bilan). "세 시 삼십 분" = 3:30.',
    ),
    TeachingCard(
      title: 'Hozir soat nechchi?',
      korean: '지금 몇 시예요?',
      uzbek: 'Hozir soat nechchi?',
      romanization: 'Jigeum myeot siyeyo?',
      explanation: '지금 = hozir, 몇 = necha, 시 = soat. Eng ko\'p ishlatiladigan vaqt savoli.',
    ),
    TeachingCard(
      title: 'Hafta kunlari',
      korean: '월, 화, 수, 목, 금, 토, 일',
      uzbek: 'Du, Se, Chor, Pay, Ju, Sha, Yak',
      romanization: 'wol, hwa, su, mok, geum, to, il',
      explanation: 'Har bir kun + 요일 (yoil). 월요일 = dushanba, 금요일 = juma. 주말 (jumal) = dam olish kuni.',
    ),
    TeachingCard(
      title: 'Oylar',
      korean: '1월, 2월 ... 12월',
      uzbek: 'Yanvar, Fevral ... Dekabr',
      romanization: 'irwol, iwol ... sibiwol',
      explanation: 'Sino-koreys raqam + 월 (wol = oy). 1월 = yanvar, 12월 = dekabr. Juda oson!',
    ),
    TeachingCard(
      title: 'Bugun, Kecha, Ertaga',
      korean: '오늘 / 어제 / 내일',
      uzbek: 'Bugun / Kecha / Ertaga',
      romanization: 'oneul / eoje / naeil',
      explanation: '"오늘 뭐 해요?" = Bugun nima qilasiz? "내일 만나요!" = Ertaga ko\'rishamiz!',
    ),
  ];

  static List<Exercise> get _lesson23Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"오늘" so\'zining tarjimasi nima?',
      correctAnswer: 'Bugun',
      options: ['Kecha', 'Bugun', 'Ertaga', 'Hozir'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Ertaga" koreyscha qanday?',
      correctAnswer: '내일',
      options: ['오늘', '어제', '내일', '모레'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"월요일" so\'zining tarjimasi nima?',
      correctAnswer: 'Dushanba',
      options: ['Dushanba', 'Seshanba', 'Juma', 'Yakshanba'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: 'Soat nechchi deyish uchun qaysi so\'z ishlatiladi?',
      correctAnswer: '시',
      options: ['분', '시', '초', '번'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"어제" so\'zining tarjimasi nima?',
      correctAnswer: 'Kecha',
      options: ['Bugun', 'Kecha', 'Ertaga', 'Hozir'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Juma" koreyscha qanday?',
      correctAnswer: '금요일',
      options: ['월요일', '수요일', '금요일', '일요일'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"3월" nechchi oy?',
      correctAnswer: 'Mart',
      options: ['Fevral', 'Mart', 'Aprel', 'May'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"지금 몇 시예요?" gapining tarjimasi nima?',
      correctAnswer: 'Hozir soat nechchi?',
      options: ['Hozir soat nechchi?', 'Bugun nechinchi kun?', 'Necha yoshdasiz?', 'Nechchi bo\'ldi?'],
    ),
  ];

  // ==================== LESSON 24: Yo'nalish va joy ====================
  static const List<TeachingCard> _lesson24Teaching = [
    TeachingCard(
      title: 'Chap va O\'ng',
      korean: '왼쪽 / 오른쪽',
      uzbek: 'Chap / O\'ng',
      romanization: 'oenjjok / oreunjjok',
      explanation: '쪽 = tomon. "왼쪽으로 가세요" = Chapga boring.',
    ),
    TeachingCard(
      title: 'Oldinda va Orqada',
      korean: '앞 / 뒤',
      uzbek: 'Oldinda / Orqada',
      romanization: 'ap / dwi',
      explanation: '"앞에" = oldida, "뒤에" = orqasida. "학교 앞에서 만나요" = Maktab oldida uchrashamiz.',
    ),
    TeachingCard(
      title: 'Ustida va Ostida',
      korean: '위 / 아래',
      uzbek: 'Yuqorida / Pastda',
      romanization: 'wi / arae',
      explanation: '"위에" = ustida/yuqorida, "아래에" = ostida/pastda.',
    ),
    TeachingCard(
      title: 'Yonida va Orasida',
      korean: '옆 / 사이',
      uzbek: 'Yonida / Orasida',
      romanization: 'yeop / sai',
      explanation: '"옆에" = yonida. "사이에" = orasida. "은행 옆에 있어요" = Bank yonida.',
    ),
    TeachingCard(
      title: 'Qayerda?',
      korean: '어디 / 여기 / 거기 / 저기',
      uzbek: 'Qayer / Bu yer / O\'sha yer / Ana yer',
      romanization: 'eodi / yeogi / geogi / jeogi',
      explanation: '"여기" = bu yer (yaqin), "거기" = o\'sha yer (o\'rtacha), "저기" = ana u yer (uzoq).',
    ),
  ];

  static List<Exercise> get _lesson24Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"왼쪽" so\'zining tarjimasi nima?',
      correctAnswer: 'Chap',
      options: ['O\'ng', 'Chap', 'Oldinda', 'Orqada'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"O\'ng" koreyscha qanday?',
      correctAnswer: '오른쪽',
      options: ['왼쪽', '오른쪽', '앞', '뒤'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"여기" so\'zining tarjimasi nima?',
      correctAnswer: 'Bu yer',
      options: ['Qayer', 'Bu yer', 'O\'sha yer', 'Ana yer'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"위" so\'zining tarjimasi nima?',
      correctAnswer: 'Yuqorida',
      options: ['Pastda', 'Yuqorida', 'Yonida', 'Oldinda'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Orqada" koreyscha qanday?',
      correctAnswer: '뒤',
      options: ['앞', '뒤', '위', '아래'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"옆" so\'zining tarjimasi nima?',
      correctAnswer: 'Yonida',
      options: ['Orasida', 'Yonida', 'Ustida', 'Ostida'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Qayer" koreyscha qanday?',
      correctAnswer: '어디',
      options: ['여기', '거기', '어디', '저기'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"아래" so\'zining tarjimasi nima?',
      correctAnswer: 'Pastda',
      options: ['Yuqorida', 'Pastda', 'Yonida', 'Oldinda'],
    ),
  ];

  // ==================== LESSON 25: Xarid qilish ====================
  static const List<TeachingCard> _lesson25Teaching = [
    TeachingCard(
      title: 'Bu necha pul?',
      korean: '이거 얼마예요?',
      uzbek: 'Bu qancha?',
      romanization: 'Igeo eolmayeyo?',
      explanation: '이거 = bu narsa, 얼마 = qancha. Do\'konda eng muhim savol!',
    ),
    TeachingCard(
      title: 'Arzonroq qiling',
      korean: '좀 깎아 주세요',
      uzbek: 'Biroz arzonlashtiring',
      romanization: 'Jom kkakka juseyo',
      explanation: '깎다 = kesmoq/tushirmoq, 주세요 = bering. Bozorda savdolashish uchun!',
    ),
    TeachingCard(
      title: 'Beraman / Sotib olaman',
      korean: '살게요 / 안 살게요',
      uzbek: 'Sotib olaman / Sotib olmayman',
      romanization: 'Salgeyo / An salgeyo',
      explanation: '사다 = sotib olmoq. "이거 살게요" = Buni olaman. "안" = inkor.',
    ),
    TeachingCard(
      title: 'Karta bilan to\'lash',
      korean: '카드로 할게요 / 현금으로요',
      uzbek: 'Karta bilan / Naqd pul bilan',
      romanization: 'Kadeuro halgeyo / Hyeongeumeuryo',
      explanation: '카드 = karta, 현금 = naqd pul. Koreysda deyarli hamma joyda karta qabul qilinadi.',
    ),
    TeachingCard(
      title: 'Chek va Sumka',
      korean: '영수증 / 봉투',
      uzbek: 'Chek / Sumka (paket)',
      romanization: 'yeongsujeung / bongtu',
      explanation: '"영수증 주세요" = Chek bering. Koreysda plastik sumka uchun pul to\'lanadi.',
    ),
  ];

  static List<Exercise> get _lesson25Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"이거 얼마예요?" gapining tarjimasi nima?',
      correctAnswer: 'Bu qancha?',
      options: ['Bu nima?', 'Bu qancha?', 'Bu kimniki?', 'Bu qayerda?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Sotib olaman" koreyscha qanday?',
      correctAnswer: '살게요',
      options: ['팔게요', '살게요', '볼게요', '갈게요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"카드로 할게요" gapining tarjimasi nima?',
      correctAnswer: 'Karta bilan to\'layman',
      options: ['Naqd pul bilan', 'Karta bilan to\'layman', 'Chek bering', 'Arzonlashtiring'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"영수증" so\'zining tarjimasi nima?',
      correctAnswer: 'Chek',
      options: ['Karta', 'Pul', 'Chek', 'Sumka'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Arzonlashtiring" koreyscha qanday?',
      correctAnswer: '좀 깎아 주세요',
      options: ['살게요', '좀 깎아 주세요', '영수증 주세요', '안 살게요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"현금" so\'zining tarjimasi nima?',
      correctAnswer: 'Naqd pul',
      options: ['Karta', 'Naqd pul', 'Chek', 'Tangalar'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Bu qancha?" koreyscha qanday?',
      correctAnswer: '이거 얼마예요?',
      options: ['이거 뭐예요?', '이거 얼마예요?', '이거 누구 거예요?', '이거 어디예요?'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"봉투" so\'zining tarjimasi nima?',
      correctAnswer: 'Sumka (paket)',
      options: ['Chek', 'Quti', 'Sumka (paket)', 'Karta'],
    ),
  ];

  // ==================== LESSON 26: Restoran va ovqatlanish ====================
  static const List<TeachingCard> _lesson26Teaching = [
    TeachingCard(
      title: 'Buyurtma',
      korean: '주문할게요',
      uzbek: 'Buyurtma beraman',
      romanization: 'Jumunhalgeyo',
      explanation: '주문 = buyurtma, 하다 = qilmoq. Restoranda ofitsiantni chaqiring va buyurtma bering!',
    ),
    TeachingCard(
      title: 'Menyu bering',
      korean: '메뉴 주세요',
      uzbek: 'Menyu bering',
      romanization: 'Menyu juseyo',
      explanation: '"주세요" = bering (iltimos). Eng ko\'p ishlatiladigan so\'zlardan biri!',
    ),
    TeachingCard(
      title: 'Bu nima?',
      korean: '이거 뭐예요? / 이거 주세요',
      uzbek: 'Bu nima? / Buni bering',
      romanization: 'Igeo mwoyeyo? / Igeo juseyo',
      explanation: '뭐 = nima. Menyuda tushunmagan narsa haqida so\'rang.',
    ),
    TeachingCard(
      title: 'Mazali!',
      korean: '맛있어요! / 맛없어요',
      uzbek: 'Mazali! / Mazali emas',
      romanization: 'Masisseoyo! / Madeopseoyo',
      explanation: '맛 = ta\'m, 있다 = bor, 없다 = yo\'q. "맛있어요!" — eng yaxshi maqtov!',
    ),
    TeachingCard(
      title: 'Hisob',
      korean: '계산해 주세요',
      uzbek: 'Hisob qiling (iltimos)',
      romanization: 'Gyesanhae juseyo',
      explanation: '계산 = hisob-kitob. "계산해 주세yo" = Hisobni bering. Koreysda choy puli bermaydilar!',
    ),
  ];

  static List<Exercise> get _lesson26Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"주문할게요" gapining tarjimasi nima?',
      correctAnswer: 'Buyurtma beraman',
      options: ['Menyu bering', 'Buyurtma beraman', 'Hisob qiling', 'Mazali!'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Menyu bering" koreyscha qanday?',
      correctAnswer: '메뉴 주세요',
      options: ['주문할게요', '메뉴 주세요', '계산해 주세요', '물 주세요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"맛있어요" gapining tarjimasi nima?',
      correctAnswer: 'Mazali!',
      options: ['Mazali emas', 'Mazali!', 'Yaxshi', 'Katta rahmat'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Hisob qiling" koreyscha qanday?',
      correctAnswer: '계산해 주세요',
      options: ['주문할게요', '메뉴 주세요', '계산해 주세요', '이거 주세요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"이거 뭐예요?" gapining tarjimasi nima?',
      correctAnswer: 'Bu nima?',
      options: ['Bu qancha?', 'Bu nima?', 'Bu kimniki?', 'Bu mazalimi?'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"맛없어요" gapining tarjimasi nima?',
      correctAnswer: 'Mazali emas',
      options: ['Mazali', 'Mazali emas', 'Issiq', 'Sovuq'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Buni bering" koreyscha qanday?',
      correctAnswer: '이거 주세요',
      options: ['이거 뭐예요?', '이거 주세요', '이거 얼마예요?', '이거 맛있어요'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"주세요" so\'zi nima ma\'noni bildiradi?',
      correctAnswer: 'Bering (iltimos)',
      options: ['Olaman', 'Bering (iltimos)', 'Keling', 'Boring'],
    ),
  ];

  // ==================== LESSON 27: Grammatika 3 ====================
  static const List<TeachingCard> _lesson27Teaching = [
    TeachingCard(
      title: '-고 싶다 (xohlamoq)',
      korean: '가고 싶어요',
      uzbek: 'Bormoqchiman / Bormoqni xohlayman',
      romanization: 'Gago sipeoyo',
      explanation: 'Fe\'l + 고 싶다 = ...moqchiman. 가다(bormoq) → 가고 싶어요(bormoqchiman). 먹고 싶어요 = Yemoqchiman.',
    ),
    TeachingCard(
      title: '-고 싶다 (savol)',
      korean: '뭐 먹고 싶어요?',
      uzbek: 'Nima yemoqchisiz?',
      romanization: 'Mwo meokgo sipeoyo?',
      explanation: 'Savol shaklida ham ishlaydi. "한국에 가고 싶어요?" = Koreysga bormoqchimisiz?',
    ),
    TeachingCard(
      title: '-ㄹ/을 수 있다 (qodir)',
      korean: '할 수 있어요',
      uzbek: 'Qila olaman',
      romanization: 'Hal su isseoyo',
      explanation: 'Fe\'l + ㄹ/을 수 있다 = ...a olaman. 하다 → 할 수 있어요. 먹을 수 있어요 = Yeya olaman.',
    ),
    TeachingCard(
      title: '-ㄹ/을 수 없다 (qodir emas)',
      korean: '할 수 없어요',
      uzbek: 'Qila olmayman',
      romanization: 'Hal su eopseoyo',
      explanation: '있다 → 없다 ga o\'zgartirsak, inkor bo\'ladi. 갈 수 없어요 = Bora olmayman.',
    ),
    TeachingCard(
      title: 'Amaliyot',
      korean: '한국어를 할 수 있어요',
      uzbek: 'Koreys tilida gaplasha olaman',
      romanization: 'Hangugeoreul hal su isseoyo',
      explanation: '"한국어" = koreys tili, "할 수 있다" = qila olmoq. O\'zingiz haqida ayting!',
    ),
  ];

  static List<Exercise> get _lesson27Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"가고 싶어요" gapining tarjimasi nima?',
      correctAnswer: 'Bormoqchiman',
      options: ['Keldim', 'Bormoqchiman', 'Bora olaman', 'Boraman'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"-고 싶다" qanday ma\'no beradi?',
      correctAnswer: '...moqchi / xohlamoq',
      options: ['...a olmoq', '...moqchi / xohlamoq', '...kerak', '...mumkin'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"할 수 있어요" gapining tarjimasi nima?',
      correctAnswer: 'Qila olaman',
      options: ['Qilmoqchiman', 'Qila olaman', 'Qila olmayman', 'Qilaman'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"먹고 싶어요" gapining tarjimasi nima?',
      correctAnswer: 'Yemoqchiman',
      options: ['Yedim', 'Yemoqchiman', 'Yeya olaman', 'Yeyman'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Bora olmayman" koreyscha qanday?',
      correctAnswer: '갈 수 없어요',
      options: ['가고 싶어요', '갈 수 있어요', '갈 수 없어요', '안 가요'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: '"-ㄹ 수 있다" qanday ma\'no beradi?',
      correctAnswer: '...a olmoq (imkoniyat)',
      options: ['...moqchi', '...a olmoq (imkoniyat)', '...kerak', '...bo\'lgan'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"뭐 먹고 싶어요?" gapining tarjimasi nima?',
      correctAnswer: 'Nima yemoqchisiz?',
      options: ['Nima yedingiz?', 'Nima yemoqchisiz?', 'Nima yeya olasiz?', 'Nima yeyapsiz?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Koreys tilida gaplasha olaman" koreyscha qanday?',
      correctAnswer: '한국어를 할 수 있어요',
      options: ['한국어를 하고 싶어요', '한국어를 할 수 있어요', '한국어를 해요', '한국어를 할 수 없어요'],
    ),
  ];

  // ==================== LESSON 28: Grammatika 4 ====================
  static const List<TeachingCard> _lesson28Teaching = [
    TeachingCard(
      title: 'O\'tgan zamon (-았/었-)',
      korean: '갔어요 / 먹었어요',
      uzbek: 'Bordim / Yedim',
      romanization: 'Gasseoyo / Meogeosseoyo',
      explanation: 'ㅏ/ㅗ unlili fe\'llarga -았-, boshqalarga -었-. 가다 → 갔어요 (bordim), 먹다 → 먹었어요 (yedim).',
    ),
    TeachingCard(
      title: 'O\'tgan zamon misollari',
      korean: '봤어요 / 했어요',
      uzbek: 'Ko\'rdim / Qildim',
      romanization: 'Bwasseoyo / Haesseoyo',
      explanation: '보다 → 봤어요 (ko\'rdim). 하다 → 했어요 (qildim). 하다 alohida — "해" ga o\'zgaradi.',
    ),
    TeachingCard(
      title: 'Kelajak zamon (-ㄹ/을 거예요)',
      korean: '갈 거예요 / 먹을 거예요',
      uzbek: 'Boraman / Yeyman (kelajakda)',
      romanization: 'Gal geoyeyo / Meogeul geoyeyo',
      explanation: 'Fe\'l + ㄹ/을 거예요 = kelajak zamon. 가다 → 갈 거예요, 먹다 → 먹을 거예요.',
    ),
    TeachingCard(
      title: 'Kelajak zamon savol',
      korean: '내일 뭐 할 거예요?',
      uzbek: 'Ertaga nima qilasiz?',
      romanization: 'Naeil mwo hal geoyeyo?',
      explanation: '"내일" = ertaga. Kelajak rejalarni so\'rash uchun ishlatiladi.',
    ),
    TeachingCard(
      title: 'Solishtiruv',
      korean: '가요 / 갔어요 / 갈 거예요',
      uzbek: 'Boraman / Bordim / Boraman (kelajak)',
      romanization: 'Gayo / Gasseoyo / Gal geoyeyo',
      explanation: 'Hozirgi: 가요, O\'tgan: 갔어요, Kelajak: 갈 거예요. Uchta zamonni solishtiring!',
    ),
  ];

  static List<Exercise> get _lesson28Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"갔어요" gapining tarjimasi nima?',
      correctAnswer: 'Bordim',
      options: ['Boraman', 'Bordim', 'Bormoqchiman', 'Bora olaman'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: 'O\'tgan zamon qo\'shimchasi qaysi?',
      correctAnswer: '-았/었-',
      options: ['-고 싶-', '-았/었-', '-ㄹ 거-', '-을 수-'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"먹을 거예요" gapining tarjimasi nima?',
      correctAnswer: 'Yeyman (kelajakda)',
      options: ['Yedim', 'Yeyman', 'Yeyman (kelajakda)', 'Yemoqchiman'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"했어요" gapining tarjimasi nima?',
      correctAnswer: 'Qildim',
      options: ['Qilaman', 'Qildim', 'Qilmoqchiman', 'Qilaman (kelajak)'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Ko\'rdim" koreyscha qanday?',
      correctAnswer: '봤어요',
      options: ['봐요', '봤어요', '볼 거예요', '보고 싶어요'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: 'Kelajak zamon qo\'shimchasi qaysi?',
      correctAnswer: '-ㄹ/을 거예요',
      options: ['-았/었어요', '-고 있어요', '-ㄹ/을 거예요', '-고 싶어요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"내일 뭐 할 거예요?" gapining tarjimasi nima?',
      correctAnswer: 'Ertaga nima qilasiz?',
      options: ['Bugun nima qildingiz?', 'Ertaga nima qilasiz?', 'Kecha nima qildingiz?', 'Hozir nima qilyapsiz?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Yedim" koreyscha qanday?',
      correctAnswer: '먹었어요',
      options: ['먹어요', '먹었어요', '먹을 거예요', '먹고 싶어요'],
    ),
  ];

  // ==================== LESSON 29: Kundalik gaplar ====================
  static const List<TeachingCard> _lesson29Teaching = [
    TeachingCard(
      title: 'Xayr!',
      korean: '안녕히 가세요 / 안녕히 계세요',
      uzbek: 'Xayr (ketayotganga) / Xayr (qolayotganga)',
      romanization: 'Annyeonghi gaseyo / Annyeonghi gyeseyo',
      explanation: 'Ketayotgan odamga: 안녕히 가세요 (yaxshi boring). Qolayotgan odamga: 안녕히 계세요 (yaxshi qoling).',
    ),
    TeachingCard(
      title: 'Ovqat oldidan',
      korean: '잘 먹겠습니다',
      uzbek: 'Yaxshi yeyman (ovqatdan oldin)',
      romanization: 'Jal meokgesseumnida',
      explanation: 'Ovqatdan oldin aytiladigan rasmiy gap. Ma\'nosi: "Ovqat uchun rahmat".',
    ),
    TeachingCard(
      title: 'Ovqatdan keyin',
      korean: '잘 먹었습니다',
      uzbek: 'Yaxshi yedim (ovqatdan keyin)',
      romanization: 'Jal meogeosseumnida',
      explanation: 'Ovqat tugaganidan keyin aytiladi. Oshpazga va tayyorlagan kishiga hurmat.',
    ),
    TeachingCard(
      title: 'Tushundim / Tushunmadim',
      korean: '알겠어요 / 모르겠어요',
      uzbek: 'Tushundim / Tushunmadim',
      romanization: 'Algesseoyo / Moreugesseoyo',
      explanation: '알다 = bilmoq, 모르다 = bilmaslik. Darsda va kundalik hayotda ko\'p ishlatiladi.',
    ),
    TeachingCard(
      title: 'Qaytadan ayting',
      korean: '다시 한번 말해 주세요',
      uzbek: 'Qaytadan bir marta ayting (iltimos)',
      romanization: 'Dasi hanbeon malhae juseyo',
      explanation: '다시 = qaytadan, 한번 = bir marta, 말하다 = gapirmoq. Koreys tilini o\'rganishda juda kerakli gap!',
    ),
  ];

  static List<Exercise> get _lesson29Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"잘 먹겠습니다" qachon aytiladi?',
      correctAnswer: 'Ovqatdan oldin',
      options: ['Ovqatdan oldin', 'Ovqatdan keyin', 'Salomlashganda', 'Xayrlashganda'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"안녕히 가세요" qachon aytiladi?',
      correctAnswer: 'Ketayotgan odamga',
      options: ['Kelayotgan odamga', 'Ketayotgan odamga', 'Tanishganda', 'Ovqatda'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Tushunmadim" koreyscha qanday?',
      correctAnswer: '모르겠어요',
      options: ['알겠어요', '모르겠어요', '몰라요', '안 돼요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"잘 먹었습니다" gapining tarjimasi nima?',
      correctAnswer: 'Yaxshi yedim (ovqatdan keyin)',
      options: ['Yaxshi yeyman', 'Yaxshi yedim (ovqatdan keyin)', 'Mazali', 'Rahmat'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Qaytadan ayting" koreyscha qanday?',
      correctAnswer: '다시 한번 말해 주세요',
      options: ['천천히 말해 주세요', '다시 한번 말해 주세요', '크게 말해 주세요', '한국어로 말해 주세요'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"알겠어요" gapining tarjimasi nima?',
      correctAnswer: 'Tushundim',
      options: ['Tushunmadim', 'Tushundim', 'Bilaman', 'Bilmayman'],
    ),
    const Exercise(
      type: ExerciseType.multipleChoice,
      question: 'Qolayotgan odamga nima deysiz?',
      correctAnswer: '안녕히 계세요',
      options: ['안녕히 가세요', '안녕히 계세요', '안녕하세요', '잘 가요'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Ovqatdan oldin" aytiladigan gap qaysi?',
      correctAnswer: '잘 먹겠습니다',
      options: ['잘 먹었습니다', '잘 먹겠습니다', '맛있어요', '감사합니다'],
    ),
  ];

  // ==================== LESSON 30: Sayohat iboralari ====================
  static const List<TeachingCard> _lesson30Teaching = [
    TeachingCard(
      title: 'Yordam bering',
      korean: '도와주세요!',
      uzbek: 'Yordam bering!',
      romanization: 'Dowajuseyo!',
      explanation: '돕다 = yordam bermoq + 주세요 = bering. Favqulodda holatlarda ishlatiladi.',
    ),
    TeachingCard(
      title: '... qayerda?',
      korean: '... 어디에 있어요?',
      uzbek: '... qayerda?',
      romanization: '... eodie isseoyo?',
      explanation: '"화장실 어디에 있어요?" = Hojatxona qayerda? "지하철역 어디에 있어요?" = Metro stansiyasi qayerda?',
    ),
    TeachingCard(
      title: 'Mehmonxona va Aeroport',
      korean: '호텔 / 공항',
      uzbek: 'Mehmonxona / Aeroport',
      romanization: 'hotel / gonghang',
      explanation: '공 = havo, 항 = port. 인천공항 (Incheon gonghang) — Koreysning asosiy aeroporti.',
    ),
    TeachingCard(
      title: 'Passport va Chipta',
      korean: '여권 / 표',
      uzbek: 'Passport / Chipta',
      romanization: 'yeogwon / pyo',
      explanation: '"여권 보여 주세요" = Passportingizni ko\'rsating. 비행기 표 = samolyot chiptasi.',
    ),
    TeachingCard(
      title: 'Wi-Fi va Telefon',
      korean: '와이파이 / 전화',
      uzbek: 'Wi-Fi / Telefon',
      romanization: 'waipai / jeonhwa',
      explanation: '"와이파이 비밀번호가 뭐예요?" = Wi-Fi paroli nima? Koreysda deyarli hamma joyda bepul Wi-Fi bor!',
    ),
    TeachingCard(
      title: 'Koreys tilida gaplasha olmaysiz',
      korean: '한국어를 잘 못해요',
      uzbek: 'Koreys tilini yaxshi bilmayman',
      romanization: 'Hangugeoreul jal motaeyo',
      explanation: '잘 = yaxshi, 못하다 = qila olmaslik. Sayohatda ishlatish uchun muhim gap!',
    ),
  ];

  static List<Exercise> get _lesson30Exercises => [
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"도와주세요" gapining tarjimasi nima?',
      correctAnswer: 'Yordam bering!',
      options: ['Salom!', 'Rahmat!', 'Yordam bering!', 'Kechirasiz!'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Aeroport" koreyscha qanday?',
      correctAnswer: '공항',
      options: ['호텔', '공항', '역', '항구'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"여권" so\'zining tarjimasi nima?',
      correctAnswer: 'Passport',
      options: ['Chipta', 'Passport', 'Viza', 'Karta'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"화장실 어디에 있어요?" gapining tarjimasi nima?',
      correctAnswer: 'Hojatxona qayerda?',
      options: ['Aeroport qayerda?', 'Hojatxona qayerda?', 'Mehmonxona qayerda?', 'Metro qayerda?'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Chipta" koreyscha qanday?',
      correctAnswer: '표',
      options: ['여권', '표', '카드', '돈'],
    ),
    const Exercise(
      type: ExerciseType.koreanToUzbek,
      question: '"한국어를 잘 못해요" gapining tarjimasi nima?',
      correctAnswer: 'Koreys tilini yaxshi bilmayman',
      options: ['Koreys tilini bilaman', 'Koreys tilini yaxshi bilmayman', 'Koreys tiliga boraman', 'Koreys tilini o\'rganaman'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Mehmonxona" koreyscha qanday?',
      correctAnswer: '호텔',
      options: ['공항', '호텔', '식당', '병원'],
    ),
    const Exercise(
      type: ExerciseType.uzbekToKorean,
      question: '"Yordam bering!" koreyscha qanday?',
      correctAnswer: '도와주세요!',
      options: ['감사합니다!', '미안합니다!', '도와주세요!', '안녕하세요!'],
    ),
  ];
}
