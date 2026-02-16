import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../models/exercise.dart';
import '../models/teaching_card.dart';
import 'lessons_data_extra.dart';

class LessonsData {
  static List<Lesson> get lessons => [
        ..._baseLessons,
        ...LessonsDataExtra.lessons,
      ];

  static List<Lesson> get _baseLessons => [
        Lesson(
          id: 1,
          title: 'Unlilar 1',
          subtitle: 'ㅏ, ㅑ, ㅓ, ㅕ, ㅗ',
          icon: Icons.volume_up,
          teachingCards: _vowels1Teaching,
          exercises: _vowels1Exercises,
        ),
        Lesson(
          id: 2,
          title: 'Unlilar 2',
          subtitle: 'ㅛ, ㅜ, ㅠ, ㅡ, ㅣ',
          icon: Icons.volume_up,
          teachingCards: _vowels2Teaching,
          exercises: _vowels2Exercises,
        ),
        Lesson(
          id: 3,
          title: 'Undoshlar 1',
          subtitle: 'ㄱ, ㄴ, ㄷ, ㄹ, ㅁ, ㅂ, ㅅ',
          icon: Icons.text_fields,
          teachingCards: _consonants1Teaching,
          exercises: _consonants1Exercises,
        ),
        Lesson(
          id: 4,
          title: 'Undoshlar 2',
          subtitle: 'ㅇ, ㅈ, ㅊ, ㅋ, ㅌ, ㅍ, ㅎ',
          icon: Icons.text_fields,
          teachingCards: _consonants2Teaching,
          exercises: _consonants2Exercises,
        ),
        Lesson(
          id: 5,
          title: 'Salomlashish',
          subtitle: 'Asosiy salomlashish so\'zlari',
          icon: Icons.waving_hand,
          teachingCards: _greetingTeaching,
          exercises: _greetingExercises,
        ),
        Lesson(
          id: 6,
          title: 'Raqamlar',
          subtitle: '1 dan 10 gacha',
          icon: Icons.pin,
          teachingCards: _numberTeaching,
          exercises: _numberExercises,
        ),
        Lesson(
          id: 7,
          title: 'Oila',
          subtitle: 'Oila a\'zolari',
          icon: Icons.family_restroom,
          teachingCards: _familyTeaching,
          exercises: _familyExercises,
        ),
        Lesson(
          id: 8,
          title: 'Ovqat va Ranglar',
          subtitle: 'Ovqat va rang so\'zlari',
          icon: Icons.restaurant,
          teachingCards: _foodColorTeaching,
          exercises: _foodColorExercises,
        ),
        Lesson(
          id: 9,
          title: 'Grammatika 1',
          subtitle: 'Gap tuzilishi, -입니다, -은/는',
          icon: Icons.school,
          teachingCards: _grammar1Teaching,
          exercises: _grammar1Exercises,
        ),
        Lesson(
          id: 10,
          title: 'Grammatika 2',
          subtitle: '-이/가, -을/를, -에서',
          icon: Icons.school,
          teachingCards: _grammar2Teaching,
          exercises: _grammar2Exercises,
        ),
      ];

  // ==================== TEACHING DATA ====================

  static const List<TeachingCard> _vowels1Teaching = [
    TeachingCard(
      title: 'ㅏ',
      korean: 'ㅏ',
      uzbek: 'a (ochiq "a")',
      romanization: 'a',
      explanation: 'O\'zbek tilidagi "a" tovushiga o\'xshash. Misol: 아버지 (abeoji) — Ota',
    ),
    TeachingCard(
      title: 'ㅑ',
      korean: 'ㅑ',
      uzbek: 'ya',
      romanization: 'ya',
      explanation: '"ya" tovushi. Misol: 야구 (yagu) — Beysbol',
    ),
    TeachingCard(
      title: 'ㅓ',
      korean: 'ㅓ',
      uzbek: 'o (og\'iz keng ochiq)',
      romanization: 'eo',
      explanation: 'O\'zbek tilidagi "o" ga yaqin, lekin og\'iz kengroq ochiladi. Misol: 어머니 (eomeoni) — Ona',
    ),
    TeachingCard(
      title: 'ㅕ',
      korean: 'ㅕ',
      uzbek: 'yo (og\'iz keng ochiq)',
      romanization: 'yeo',
      explanation: '"ㅓ" ning "y" bilan boshlanishi. Misol: 여자 (yeoja) — Ayol',
    ),
    TeachingCard(
      title: 'ㅗ',
      korean: 'ㅗ',
      uzbek: 'o (lablar dumaloq)',
      romanization: 'o',
      explanation: 'Lablar dumaloq shaklda. Misol: 오빠 (oppa) — Aka (qiz uchun)',
    ),
  ];

  static const List<TeachingCard> _vowels2Teaching = [
    TeachingCard(
      title: 'ㅛ',
      korean: 'ㅛ',
      uzbek: 'yo (lablar dumaloq)',
      romanization: 'yo',
      explanation: '"ㅗ" ning "y" bilan boshlanishi. Misol: 요리 (yori) — Ovqat pishirish',
    ),
    TeachingCard(
      title: 'ㅜ',
      korean: 'ㅜ',
      uzbek: 'u',
      romanization: 'u',
      explanation: 'O\'zbek tilidagi "u" tovushi. Misol: 우유 (uyu) — Sut',
    ),
    TeachingCard(
      title: 'ㅠ',
      korean: 'ㅠ',
      uzbek: 'yu',
      romanization: 'yu',
      explanation: '"ㅜ" ning "y" bilan boshlanishi. Misol: 유학 (yuhak) — Chet elda o\'qish',
    ),
    TeachingCard(
      title: 'ㅡ',
      korean: 'ㅡ',
      uzbek: 'i (lablar yoyilgan)',
      romanization: 'eu',
      explanation: 'Lablar ikki yonga tortiladi, "i" ga o\'xshash lekin boshqacha. Misol: 으른 (eureun) — Katta odam',
    ),
    TeachingCard(
      title: 'ㅣ',
      korean: 'ㅣ',
      uzbek: 'i',
      romanization: 'i',
      explanation: 'O\'zbek tilidagi "i" tovushi. Misol: 이름 (ireum) — Ism',
    ),
  ];

  static const List<TeachingCard> _consonants1Teaching = [
    TeachingCard(
      title: 'ㄱ',
      korean: 'ㄱ',
      uzbek: 'g yoki k',
      romanization: 'g/k',
      explanation: 'So\'z boshida "g", oxirida "k". Misol: 가방 (gabang) — Sumka',
    ),
    TeachingCard(
      title: 'ㄴ',
      korean: 'ㄴ',
      uzbek: 'n',
      romanization: 'n',
      explanation: 'O\'zbek tilidagi "n" tovushi. Misol: 나라 (nara) — Mamlakat',
    ),
    TeachingCard(
      title: 'ㄷ',
      korean: 'ㄷ',
      uzbek: 'd yoki t',
      romanization: 'd/t',
      explanation: 'So\'z boshida "d", oxirida "t". Misol: 다리 (dari) — Ko\'prik',
    ),
    TeachingCard(
      title: 'ㄹ',
      korean: 'ㄹ',
      uzbek: 'r yoki l',
      romanization: 'r/l',
      explanation: 'Unlilar orasida "r", so\'z oxirida "l". Misol: 라면 (ramyeon) — Ramen',
    ),
    TeachingCard(
      title: 'ㅁ',
      korean: 'ㅁ',
      uzbek: 'm',
      romanization: 'm',
      explanation: 'O\'zbek tilidagi "m" tovushi. Misol: 마음 (maeum) — Yurak / Ko\'ngil',
    ),
    TeachingCard(
      title: 'ㅂ',
      korean: 'ㅂ',
      uzbek: 'b yoki p',
      romanization: 'b/p',
      explanation: 'So\'z boshida "b", oxirida "p". Misol: 바다 (bada) — Dengiz',
    ),
    TeachingCard(
      title: 'ㅅ',
      korean: 'ㅅ',
      uzbek: 's',
      romanization: 's',
      explanation: 'O\'zbek tilidagi "s" tovushi. Misol: 사람 (saram) — Odam',
    ),
  ];

  static const List<TeachingCard> _consonants2Teaching = [
    TeachingCard(
      title: 'ㅇ',
      korean: 'ㅇ',
      uzbek: 'ovozi yo\'q / ng',
      romanization: 'ng/-',
      explanation: 'So\'z boshida ovozi yo\'q (placeholder), oxirida "ng". Misol: 아이 (ai) — Bola',
    ),
    TeachingCard(
      title: 'ㅈ',
      korean: 'ㅈ',
      uzbek: 'j',
      romanization: 'j',
      explanation: 'O\'zbek tilidagi "j" tovushi. Misol: 자동차 (jadongcha) — Avtomobil',
    ),
    TeachingCard(
      title: 'ㅊ',
      korean: 'ㅊ',
      uzbek: 'ch',
      romanization: 'ch',
      explanation: '"ㅈ" ning kuchli varianti. Misol: 친구 (chingu) — Do\'st',
    ),
    TeachingCard(
      title: 'ㅋ',
      korean: 'ㅋ',
      uzbek: 'k (kuchli)',
      romanization: 'k',
      explanation: '"ㄱ" ning kuchli varianti. Misol: 커피 (keopi) — Qahva',
    ),
    TeachingCard(
      title: 'ㅌ',
      korean: 'ㅌ',
      uzbek: 't (kuchli)',
      romanization: 't',
      explanation: '"ㄷ" ning kuchli varianti. Misol: 토마토 (tomato) — Pomidor',
    ),
    TeachingCard(
      title: 'ㅍ',
      korean: 'ㅍ',
      uzbek: 'p (kuchli)',
      romanization: 'p',
      explanation: '"ㅂ" ning kuchli varianti. Misol: 포도 (podo) — Uzum',
    ),
    TeachingCard(
      title: 'ㅎ',
      korean: 'ㅎ',
      uzbek: 'h',
      romanization: 'h',
      explanation: 'O\'zbek tilidagi "h" tovushi. Misol: 하늘 (haneul) — Osmon',
    ),
  ];

  static const List<TeachingCard> _greetingTeaching = [
    TeachingCard(
      title: 'Salom',
      korean: '안녕하세요',
      uzbek: 'Salom',
      romanization: 'annyeonghaseyo',
      explanation: 'Eng ko\'p ishlatiladigan salomlashish. Rasmiy va norasmiy holatlarda ishlatiladi.',
    ),
    TeachingCard(
      title: 'Rahmat',
      korean: '감사합니다',
      uzbek: 'Rahmat',
      romanization: 'gamsahamnida',
      explanation: 'Rasmiy "rahmat". Har qanday vaziyatda ishlatish mumkin.',
    ),
    TeachingCard(
      title: 'Kechirasiz',
      korean: '미안합니다',
      uzbek: 'Kechirasiz',
      romanization: 'mianhamnida',
      explanation: 'Rasmiy "kechirasiz". Xato qilganda yoki uzr so\'raganda.',
    ),
    TeachingCard(
      title: 'Ha',
      korean: '네',
      uzbek: 'Ha',
      romanization: 'ne',
      explanation: 'Rasmiy "ha". Suhbatda juda ko\'p ishlatiladi.',
    ),
    TeachingCard(
      title: 'Yo\'q',
      korean: '아니요',
      uzbek: 'Yo\'q',
      romanization: 'aniyo',
      explanation: 'Rasmiy "yo\'q".',
    ),
    TeachingCard(
      title: 'Yaxshi',
      korean: '괜찮아요',
      uzbek: 'Yaxshi / Hech gap emas',
      romanization: 'gwaenchanayo',
      explanation: '"Yaxshi", "OK", "Hech gap emas" ma\'nolarida ishlatiladi.',
    ),
  ];

  static const List<TeachingCard> _numberTeaching = [
    TeachingCard(
      title: '1-5',
      korean: '하나, 둘, 셋, 넷, 다섯',
      uzbek: 'Bir, Ikki, Uch, To\'rt, Besh',
      romanization: 'hana, dul, set, net, daseot',
      explanation: 'Koreys raqamlar tizimi (sino-koreys emas). Narsa sanashda ishlatiladi.',
    ),
    TeachingCard(
      title: '6-10',
      korean: '여섯, 일곱, 여덟, 아홉, 열',
      uzbek: 'Olti, Yetti, Sakkiz, To\'qqiz, O\'n',
      romanization: 'yeoseot, ilgop, yeodeol, ahop, yeol',
      explanation: 'Davomi. Bu raqamlar yosh, soat, va narsa sanashda ishlatiladi.',
    ),
  ];

  static const List<TeachingCard> _familyTeaching = [
    TeachingCard(
      title: 'Ota-ona',
      korean: '아버지 / 어머니',
      uzbek: 'Ota / Ona',
      romanization: 'abeoji / eomeoni',
      explanation: 'Rasmiy shakllar. Norasmiy: 아빠 (appa) / 엄마 (eomma).',
    ),
    TeachingCard(
      title: 'Aka (erkak uchun)',
      korean: '형',
      uzbek: 'Aka (erkak uchun)',
      romanization: 'hyeong',
      explanation: 'Erkak kishi o\'zidan katta erkakni "형" deydi.',
    ),
    TeachingCard(
      title: 'Aka (qiz uchun)',
      korean: '오빠',
      uzbek: 'Aka (qiz uchun)',
      romanization: 'oppa',
      explanation: 'Qiz kishi o\'zidan katta erkakni "오빠" deydi. K-pop fanlari ham ishlatadi!',
    ),
    TeachingCard(
      title: 'Opa',
      korean: '누나 / 언니',
      uzbek: 'Opa (erkak uchun) / Opa (qiz uchun)',
      romanization: 'nuna / eonni',
      explanation: '누나 — erkak kishi opasiga, 언니 — qiz kishi opasiga.',
    ),
    TeachingCard(
      title: 'Uka va Singil',
      korean: '남동생 / 여동생',
      uzbek: 'Uka (erkak) / Singil',
      romanization: 'namdongsaeng / yeodongsaeng',
      explanation: '남 = erkak, 여 = ayol, 동생 = kichik aka-uka/singil.',
    ),
    TeachingCard(
      title: 'Bobo va Buvi',
      korean: '할아버지 / 할머니',
      uzbek: 'Bobo / Buvi',
      romanization: 'harabeoji / halmeoni',
      explanation: 'Buvi va boboga hurmat bilan murojaat.',
    ),
  ];

  static const List<TeachingCard> _foodColorTeaching = [
    TeachingCard(
      title: 'Asosiy ovqatlar',
      korean: '밥, 물, 고기',
      uzbek: 'Guruch/Ovqat, Suv, Go\'sht',
      romanization: 'bap, mul, gogi',
      explanation: '밥 — koreyslar uchun eng muhim ovqat. "Ovqat yedingizmi?" = "밥 먹었어요?"',
    ),
    TeachingCard(
      title: 'Koreys ovqatlari',
      korean: '김치, 라면, 비빔밥',
      uzbek: 'Kimchi, Ramen, Bibimbap',
      romanization: 'gimchi, ramyeon, bibimbap',
      explanation: 'Kimchi — fermentlangan karam, Koreysning milliy taomi.',
    ),
    TeachingCard(
      title: 'Asosiy ranglar',
      korean: '빨간색, 파란색, 노란색',
      uzbek: 'Qizil, Ko\'k, Sariq',
      romanization: 'ppalgansaek, paransaek, noransaek',
      explanation: 'Rang + 색 (saek = rang). Koreys bayrog\'i ham qizil va ko\'k rangda!',
    ),
    TeachingCard(
      title: 'Qo\'shimcha ranglar',
      korean: '하얀색, 검은색, 초록색',
      uzbek: 'Oq, Qora, Yashil',
      romanization: 'hayansaek, geomeunsaek, choroksaek',
      explanation: 'Ranglarni eslab qoling — kiyim va buyumlarni tasvirlashda kerak bo\'ladi.',
    ),
  ];

  static const List<TeachingCard> _grammar1Teaching = [
    TeachingCard(
      title: 'Gap tuzilishi',
      korean: '나는 사과를 먹어요',
      uzbek: 'Men olma yeyman',
      romanization: 'Naneun sagwareul meogeoyo',
      explanation: 'Koreys tilida: Ega + To\'ldiruvchi + Kesim (SOV). Fe\'l har doim gapning oxirida!',
    ),
    TeachingCard(
      title: '-입니다 (rasmiy)',
      korean: '저는 학생입니다',
      uzbek: 'Men talabaman (rasmiy)',
      romanization: 'Jeoneun haksaeng-imnida',
      explanation: '-입니다 = "...dir". Rasmiy holatlarda ishlatiladi. -이에요/예요 = yarim rasmiy.',
    ),
    TeachingCard(
      title: '-은/는 (mavzu belgisi)',
      korean: '저는 / 이름은',
      uzbek: '"...ga kelsak"',
      romanization: '-eun / -neun',
      explanation: 'Undoshdan keyin -은, unlidan keyin -는. Gapning mavzusini belgilaydi.',
    ),
  ];

  static const List<TeachingCard> _grammar2Teaching = [
    TeachingCard(
      title: '-이/가 (ega belgisi)',
      korean: '날씨가 좋아요',
      uzbek: 'Ob-havo yaxshi',
      romanization: 'Nalssiga joayo',
      explanation: 'Undoshdan keyin -이, unlidan keyin -가. Egani belgilaydi.',
    ),
    TeachingCard(
      title: '-을/를 (to\'ldiruvchi)',
      korean: '밥을 먹어요',
      uzbek: 'Ovqat yeyman',
      romanization: 'Babeul meogeoyo',
      explanation: 'Undoshdan keyin -을, unlidan keyin -를. To\'ldiruvchini belgilaydi.',
    ),
    TeachingCard(
      title: '-에서 (joy belgisi)',
      korean: '학교에서 공부해요',
      uzbek: 'Maktabda o\'qiyman',
      romanization: 'Hakgyoeseo gongbuhaeyo',
      explanation: '-에서 = "...da". Harakat sodir bo\'ladigan joyni bildiradi.',
    ),
  ];

  // ==================== EXERCISE DATA ====================

  static List<Exercise> get _vowels1Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅏ" harfining talaffuzi qanday?',
          correctAnswer: 'a',
          options: ['a', 'ya', 'eo', 'o'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅑ" harfining talaffuzi qanday?',
          correctAnswer: 'ya',
          options: ['a', 'ya', 'yeo', 'yo'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅓ" harfining talaffuzi qanday?',
          correctAnswer: 'eo',
          options: ['o', 'eo', 'a', 'u'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"a" ovozi qaysi harf?',
          correctAnswer: 'ㅏ',
          options: ['ㅏ', 'ㅑ', 'ㅓ', 'ㅗ'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅕ" harfining talaffuzi qanday?',
          correctAnswer: 'yeo',
          options: ['yo', 'yeo', 'ya', 'eo'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅗ" harfining talaffuzi qanday?',
          correctAnswer: 'o',
          options: ['u', 'eo', 'o', 'a'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"yeo" ovozi qaysi harf?',
          correctAnswer: 'ㅕ',
          options: ['ㅛ', 'ㅕ', 'ㅑ', 'ㅗ'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"o" ovozi qaysi harf?',
          correctAnswer: 'ㅗ',
          options: ['ㅓ', 'ㅜ', 'ㅗ', 'ㅡ'],
        ),
      ];

  static List<Exercise> get _vowels2Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅛ" harfining talaffuzi qanday?',
          correctAnswer: 'yo',
          options: ['yo', 'yeo', 'yu', 'ya'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅜ" harfining talaffuzi qanday?',
          correctAnswer: 'u',
          options: ['eu', 'u', 'o', 'i'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅠ" harfining talaffuzi qanday?',
          correctAnswer: 'yu',
          options: ['yu', 'yo', 'u', 'yeo'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅡ" harfining talaffuzi qanday?',
          correctAnswer: 'eu',
          options: ['u', 'i', 'eu', 'eo'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅣ" harfining talaffuzi qanday?',
          correctAnswer: 'i',
          options: ['eu', 'u', 'a', 'i'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"yu" ovozi qaysi harf?',
          correctAnswer: 'ㅠ',
          options: ['ㅛ', 'ㅜ', 'ㅠ', 'ㅡ'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"i" ovozi qaysi harf?',
          correctAnswer: 'ㅣ',
          options: ['ㅡ', 'ㅣ', 'ㅜ', 'ㅏ'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"eu" ovozi qaysi harf?',
          correctAnswer: 'ㅡ',
          options: ['ㅡ', 'ㅣ', 'ㅓ', 'ㅜ'],
        ),
      ];

  static List<Exercise> get _consonants1Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㄱ" harfining talaffuzi qanday?',
          correctAnswer: 'g/k',
          options: ['g/k', 'n', 'd/t', 'r/l'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㄴ" harfining talaffuzi qanday?',
          correctAnswer: 'n',
          options: ['m', 'n', 'r/l', 's'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㄷ" harfining talaffuzi qanday?',
          correctAnswer: 'd/t',
          options: ['b/p', 'd/t', 'g/k', 'j'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㄹ" harfining talaffuzi qanday?',
          correctAnswer: 'r/l',
          options: ['r/l', 'n', 'm', 's'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"m" undoshi qaysi harf?',
          correctAnswer: 'ㅁ',
          options: ['ㄴ', 'ㅁ', 'ㅂ', 'ㅅ'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅂ" harfining talaffuzi qanday?',
          correctAnswer: 'b/p',
          options: ['d/t', 'g/k', 'b/p', 'm'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅅ" harfining talaffuzi qanday?',
          correctAnswer: 's',
          options: ['j', 'ch', 's', 'h'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"s" undoshi qaysi harf?',
          correctAnswer: 'ㅅ',
          options: ['ㅈ', 'ㅊ', 'ㅅ', 'ㅎ'],
        ),
      ];

  static List<Exercise> get _consonants2Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅇ" so\'z boshida qanday talaffuz qilinadi?',
          correctAnswer: 'Ovozi yo\'q',
          options: ['Ovozi yo\'q', 'ng', 'n', 'm'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅈ" harfining talaffuzi qanday?',
          correctAnswer: 'j',
          options: ['ch', 'j', 's', 'h'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅊ" harfining talaffuzi qanday?',
          correctAnswer: 'ch',
          options: ['j', 's', 'ch', 'k'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅋ" harfining talaffuzi qanday?',
          correctAnswer: 'k (kuchli)',
          options: ['g/k', 'k (kuchli)', 't (kuchli)', 'p (kuchli)'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅌ" harfining talaffuzi qanday?',
          correctAnswer: 't (kuchli)',
          options: ['d/t', 'k (kuchli)', 't (kuchli)', 'p (kuchli)'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅍ" harfining talaffuzi qanday?',
          correctAnswer: 'p (kuchli)',
          options: ['b/p', 'p (kuchli)', 't (kuchli)', 'h'],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"ㅎ" harfining talaffuzi qanday?',
          correctAnswer: 'h',
          options: ['ch', 'k', 's', 'h'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"ch" undoshi qaysi harf?',
          correctAnswer: 'ㅊ',
          options: ['ㅈ', 'ㅊ', 'ㅋ', 'ㅎ'],
        ),
      ];

  static List<Exercise> get _greetingExercises => [
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"안녕하세요" so\'zining tarjimasi nima?',
          correctAnswer: 'Salom',
          options: ['Salom', 'Rahmat', 'Kechirasiz', 'Xayr'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"감사합니다" so\'zining tarjimasi nima?',
          correctAnswer: 'Rahmat',
          options: ['Salom', 'Rahmat', 'Ha', 'Yo\'q'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Kechirasiz" koreyscha qanday?',
          correctAnswer: '미안합니다',
          options: ['감사합니다', '미안합니다', '안녕하세요', '괜찮아요'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"네" so\'zining tarjimasi nima?',
          correctAnswer: 'Ha',
          options: ['Yo\'q', 'Ha', 'Salom', 'Rahmat'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"아니요" so\'zining tarjimasi nima?',
          correctAnswer: 'Yo\'q',
          options: ['Ha', 'Salom', 'Yo\'q', 'Xayr'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Salom" koreyscha qanday?',
          correctAnswer: '안녕하세요',
          options: ['안녕하세요', '감사합니다', '미안합니다', '괜찮아요'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"괜찮아요" so\'zining tarjimasi nima?',
          correctAnswer: 'Yaxshi / Hech gap emas',
          options: ['Salom', 'Kechirasiz', 'Yaxshi / Hech gap emas', 'Xayr'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Rahmat" koreyscha qanday?',
          correctAnswer: '감사합니다',
          options: ['안녕하세요', '감사합니다', '미안합니다', '아니요'],
        ),
      ];

  static List<Exercise> get _numberExercises => [
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"하나" nechchi?',
          correctAnswer: '1 (Bir)',
          options: ['1 (Bir)', '2 (Ikki)', '3 (Uch)', '5 (Besh)'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"둘" nechchi?',
          correctAnswer: '2 (Ikki)',
          options: ['1 (Bir)', '2 (Ikki)', '4 (To\'rt)', '3 (Uch)'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"3 (Uch)" koreyscha qanday?',
          correctAnswer: '셋',
          options: ['하나', '둘', '셋', '넷'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"다섯" nechchi?',
          correctAnswer: '5 (Besh)',
          options: ['4 (To\'rt)', '5 (Besh)', '6 (Olti)', '7 (Yetti)'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"7 (Yetti)" koreyscha qanday?',
          correctAnswer: '일곱',
          options: ['여섯', '일곱', '여덟', '아홉'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"열" nechchi?',
          correctAnswer: '10 (O\'n)',
          options: ['8 (Sakkiz)', '9 (To\'qqiz)', '10 (O\'n)', '7 (Yetti)'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"4 (To\'rt)" koreyscha qanday?',
          correctAnswer: '넷',
          options: ['셋', '넷', '다섯', '둘'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"여덟" nechchi?',
          correctAnswer: '8 (Sakkiz)',
          options: ['6 (Olti)', '7 (Yetti)', '8 (Sakkiz)', '9 (To\'qqiz)'],
        ),
      ];

  static List<Exercise> get _familyExercises => [
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"아버지" so\'zining tarjimasi nima?',
          correctAnswer: 'Ota',
          options: ['Ona', 'Ota', 'Aka', 'Bobo'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"어머니" so\'zining tarjimasi nima?',
          correctAnswer: 'Ona',
          options: ['Ota', 'Ona', 'Buvi', 'Opa'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Aka (qiz uchun)" koreyscha qanday?',
          correctAnswer: '오빠',
          options: ['형', '오빠', '누나', '언니'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"할아버지" so\'zining tarjimasi nima?',
          correctAnswer: 'Bobo',
          options: ['Ota', 'Bobo', 'Aka', 'Buvi'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"할머니" so\'zining tarjimasi nima?',
          correctAnswer: 'Buvi',
          options: ['Ona', 'Opa', 'Buvi', 'Singil'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Uka (erkak)" koreyscha qanday?',
          correctAnswer: '남동생',
          options: ['여동생', '남동생', '오빠', '형'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Singil" koreyscha qanday?',
          correctAnswer: '여동생',
          options: ['남동생', '여동생', '누나', '언니'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"누나" so\'zining tarjimasi nima?',
          correctAnswer: 'Opa (erkak uchun)',
          options: ['Opa (qiz uchun)', 'Opa (erkak uchun)', 'Ona', 'Singil'],
        ),
      ];

  static List<Exercise> get _foodColorExercises => [
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"밥" so\'zining tarjimasi nima?',
          correctAnswer: 'Guruch / Ovqat',
          options: ['Suv', 'Guruch / Ovqat', 'Go\'sht', 'Meva'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"김치" so\'zining tarjimasi nima?',
          correctAnswer: 'Kimchi',
          options: ['Ramen', 'Bibimbap', 'Kimchi', 'Suv'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Suv" koreyscha qanday?',
          correctAnswer: '물',
          options: ['밥', '물', '고기', '과일'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"빨간색" so\'zining tarjimasi nima?',
          correctAnswer: 'Qizil',
          options: ['Ko\'k', 'Qizil', 'Sariq', 'Yashil'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"파란색" so\'zining tarjimasi nima?',
          correctAnswer: 'Ko\'k',
          options: ['Qizil', 'Oq', 'Ko\'k', 'Qora'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Sariq" koreyscha qanday?',
          correctAnswer: '노란색',
          options: ['빨간색', '파란색', '노란색', '하얀색'],
        ),
        const Exercise(
          type: ExerciseType.uzbekToKorean,
          question: '"Go\'sht" koreyscha qanday?',
          correctAnswer: '고기',
          options: ['밥', '물', '고기', '채소'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"초록색" so\'zining tarjimasi nima?',
          correctAnswer: 'Yashil',
          options: ['Qizil', 'Sariq', 'Ko\'k', 'Yashil'],
        ),
      ];

  static List<Exercise> get _grammar1Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: 'Koreys tilida gap tuzilishi qanday?',
          correctAnswer: 'Ega + To\'ldiruvchi + Kesim (SOV)',
          options: [
            'Ega + Kesim + To\'ldiruvchi (SVO)',
            'Ega + To\'ldiruvchi + Kesim (SOV)',
            'Kesim + Ega + To\'ldiruvchi (VSO)',
            'To\'ldiruvchi + Ega + Kesim (OSV)',
          ],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"저는 학생입니다" gapining tarjimasi nima?',
          correctAnswer: 'Men talabaman',
          options: [
            'Men o\'qituvchiman',
            'Men talabaman',
            'U talaba',
            'Biz talabamiz',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"-입니다" qanday ma\'no beradi?',
          correctAnswer: '...dir (rasmiy)',
          options: [
            '...da (joy)',
            '...ni (to\'ldiruvchi)',
            '...dir (rasmiy)',
            '...ga (yo\'nalish)',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"-은/는" qanday qo\'shimcha?',
          correctAnswer: 'Mavzu belgisi',
          options: [
            'Ega belgisi',
            'Mavzu belgisi',
            'To\'ldiruvchi belgisi',
            'Joy belgisi',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"저는" dagi "-는" nima?',
          correctAnswer: 'Mavzu belgisi (unlidan keyin)',
          options: [
            'Ega belgisi',
            'Mavzu belgisi (unlidan keyin)',
            'To\'ldiruvchi belgisi',
            'Joy belgisi',
          ],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"이것은 책입니다" gapining tarjimasi nima?',
          correctAnswer: 'Bu kitobdir',
          options: [
            'Bu qalam',
            'Bu kitobdir',
            'U talaba',
            'Bu maktab',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: 'Undoshdan keyin qaysi mavzu belgisi ishlatiladi?',
          correctAnswer: '-은',
          options: ['-는', '-은', '-이', '-를'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"이름은 뭐예요?" gapining tarjimasi nima?',
          correctAnswer: 'Ismingiz nima?',
          options: [
            'Yoshingiz nechida?',
            'Ismingiz nima?',
            'Qaerliksiz?',
            'Kasbingiz nima?',
          ],
        ),
      ];

  static List<Exercise> get _grammar2Exercises => [
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"-이/가" qanday qo\'shimcha?',
          correctAnswer: 'Ega belgisi',
          options: [
            'Mavzu belgisi',
            'Ega belgisi',
            'To\'ldiruvchi belgisi',
            'Joy belgisi',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: 'Unlidan keyin qaysi ega belgisi ishlatiladi?',
          correctAnswer: '-가',
          options: ['-이', '-가', '-은', '-를'],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"날씨가 좋아요" gapining tarjimasi nima?',
          correctAnswer: 'Ob-havo yaxshi',
          options: [
            'Ovqat mazali',
            'Ob-havo yaxshi',
            'Do\'stim keldi',
            'Suv sovuq',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"-을/를" qanday qo\'shimcha?',
          correctAnswer: 'To\'ldiruvchi belgisi',
          options: [
            'Ega belgisi',
            'Mavzu belgisi',
            'To\'ldiruvchi belgisi',
            'Joy belgisi',
          ],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"밥을 먹어요" gapining tarjimasi nima?',
          correctAnswer: 'Ovqat yeyman',
          options: [
            'Suv ichaman',
            'Ovqat yeyman',
            'Kitob o\'qiyman',
            'Musiqa tinglayman',
          ],
        ),
        const Exercise(
          type: ExerciseType.multipleChoice,
          question: '"-에서" qanday ma\'no beradi?',
          correctAnswer: '...da (joy)',
          options: [
            '...dir (gap)',
            '...ni (to\'ldiruvchi)',
            '...da (joy)',
            '...ga (yo\'nalish)',
          ],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"학교에서 공부해요" gapining tarjimasi nima?',
          correctAnswer: 'Maktabda o\'qiyman',
          options: [
            'Uyda dam olaman',
            'Maktabda o\'qiyman',
            'Kafeda qahva ichaman',
            'Do\'stim bilan boʻlaman',
          ],
        ),
        const Exercise(
          type: ExerciseType.koreanToUzbek,
          question: '"커피를 마셔요" gapining tarjimasi nima?',
          correctAnswer: 'Qahva ichaman',
          options: [
            'Ovqat yeyman',
            'Suv ichaman',
            'Qahva ichaman',
            'Choy ichaman',
          ],
        ),
      ];
}
