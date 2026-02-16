import '../models/word.dart';

class WordsData {
  static const Map<String, String> categories = {
    'salomlashish': 'Salomlashish',
    'raqamlar': 'Raqamlar',
    'ranglar': 'Ranglar',
    'oila': 'Oila',
    'ovqat': 'Ovqat',
    'kunlar': 'Hafta kunlari',
    'tanishuv': 'Tanishuv',
  };

  static const Map<String, String> categoryIcons = {
    'salomlashish': '👋',
    'raqamlar': '🔢',
    'ranglar': '🎨',
    'oila': '👨‍👩‍👧‍👦',
    'ovqat': '🍚',
    'kunlar': '📅',
    'tanishuv': '🤝',
  };

  static const List<Word> words = [
    // Salomlashish
    Word(korean: '안녕하세요', uzbek: 'Salom', romanization: 'annyeonghaseyo', category: 'salomlashish'),
    Word(korean: '감사합니다', uzbek: 'Rahmat', romanization: 'gamsahamnida', category: 'salomlashish'),
    Word(korean: '미안합니다', uzbek: 'Kechirasiz', romanization: 'mianhamnida', category: 'salomlashish'),
    Word(korean: '안녕히 가세요', uzbek: 'Xayr (ketayotganga)', romanization: 'annyeonghi gaseyo', category: 'salomlashish'),
    Word(korean: '안녕히 계세요', uzbek: 'Xayr (qolayotganga)', romanization: 'annyeonghi gyeseyo', category: 'salomlashish'),
    Word(korean: '네', uzbek: 'Ha', romanization: 'ne', category: 'salomlashish'),
    Word(korean: '아니요', uzbek: 'Yo\'q', romanization: 'aniyo', category: 'salomlashish'),
    Word(korean: '괜찮아요', uzbek: 'Yaxshi / Hech gap emas', romanization: 'gwaenchanayo', category: 'salomlashish'),

    // Raqamlar
    Word(korean: '하나', uzbek: '1 (Bir)', romanization: 'hana', category: 'raqamlar'),
    Word(korean: '둘', uzbek: '2 (Ikki)', romanization: 'dul', category: 'raqamlar'),
    Word(korean: '셋', uzbek: '3 (Uch)', romanization: 'set', category: 'raqamlar'),
    Word(korean: '넷', uzbek: '4 (To\'rt)', romanization: 'net', category: 'raqamlar'),
    Word(korean: '다섯', uzbek: '5 (Besh)', romanization: 'daseot', category: 'raqamlar'),
    Word(korean: '여섯', uzbek: '6 (Olti)', romanization: 'yeoseot', category: 'raqamlar'),
    Word(korean: '일곱', uzbek: '7 (Yetti)', romanization: 'ilgop', category: 'raqamlar'),
    Word(korean: '여덟', uzbek: '8 (Sakkiz)', romanization: 'yeodeol', category: 'raqamlar'),
    Word(korean: '아홉', uzbek: '9 (To\'qqiz)', romanization: 'ahop', category: 'raqamlar'),
    Word(korean: '열', uzbek: '10 (O\'n)', romanization: 'yeol', category: 'raqamlar'),

    // Ranglar
    Word(korean: '빨간색', uzbek: 'Qizil', romanization: 'ppalgansaek', category: 'ranglar'),
    Word(korean: '파란색', uzbek: 'Ko\'k', romanization: 'paransaek', category: 'ranglar'),
    Word(korean: '노란색', uzbek: 'Sariq', romanization: 'noransaek', category: 'ranglar'),
    Word(korean: '하얀색', uzbek: 'Oq', romanization: 'hayansaek', category: 'ranglar'),
    Word(korean: '검은색', uzbek: 'Qora', romanization: 'geomeunsaek', category: 'ranglar'),
    Word(korean: '초록색', uzbek: 'Yashil', romanization: 'choroksaek', category: 'ranglar'),
    Word(korean: '주황색', uzbek: 'To\'q sariq', romanization: 'juhwangsaek', category: 'ranglar'),
    Word(korean: '보라색', uzbek: 'Binafsha', romanization: 'borasaek', category: 'ranglar'),

    // Oila
    Word(korean: '아버지', uzbek: 'Ota', romanization: 'abeoji', category: 'oila'),
    Word(korean: '어머니', uzbek: 'Ona', romanization: 'eomeoni', category: 'oila'),
    Word(korean: '형', uzbek: 'Aka (erkak uchun)', romanization: 'hyeong', category: 'oila'),
    Word(korean: '오빠', uzbek: 'Aka (qiz uchun)', romanization: 'oppa', category: 'oila'),
    Word(korean: '누나', uzbek: 'Opa (erkak uchun)', romanization: 'nuna', category: 'oila'),
    Word(korean: '언니', uzbek: 'Opa (qiz uchun)', romanization: 'eonni', category: 'oila'),
    Word(korean: '남동생', uzbek: 'Uka (erkak)', romanization: 'namdongsaeng', category: 'oila'),
    Word(korean: '여동생', uzbek: 'Singil', romanization: 'yeodongsaeng', category: 'oila'),
    Word(korean: '할아버지', uzbek: 'Bobo', romanization: 'harabeoji', category: 'oila'),
    Word(korean: '할머니', uzbek: 'Buvi', romanization: 'halmeoni', category: 'oila'),

    // Ovqat
    Word(korean: '밥', uzbek: 'Guruch / Ovqat', romanization: 'bap', category: 'ovqat'),
    Word(korean: '물', uzbek: 'Suv', romanization: 'mul', category: 'ovqat'),
    Word(korean: '고기', uzbek: 'Go\'sht', romanization: 'gogi', category: 'ovqat'),
    Word(korean: '과일', uzbek: 'Meva', romanization: 'gwail', category: 'ovqat'),
    Word(korean: '채소', uzbek: 'Sabzavot', romanization: 'chaeso', category: 'ovqat'),
    Word(korean: '김치', uzbek: 'Kimchi', romanization: 'gimchi', category: 'ovqat'),
    Word(korean: '라면', uzbek: 'Ramen', romanization: 'ramyeon', category: 'ovqat'),
    Word(korean: '비빔밥', uzbek: 'Bibimbap', romanization: 'bibimbap', category: 'ovqat'),

    // Hafta kunlari
    Word(korean: '월요일', uzbek: 'Dushanba', romanization: 'woryoil', category: 'kunlar'),
    Word(korean: '화요일', uzbek: 'Seshanba', romanization: 'hwayoil', category: 'kunlar'),
    Word(korean: '수요일', uzbek: 'Chorshanba', romanization: 'suyoil', category: 'kunlar'),
    Word(korean: '목요일', uzbek: 'Payshanba', romanization: 'mogyoil', category: 'kunlar'),
    Word(korean: '금요일', uzbek: 'Juma', romanization: 'geumyoil', category: 'kunlar'),
    Word(korean: '토요일', uzbek: 'Shanba', romanization: 'toyoil', category: 'kunlar'),
    Word(korean: '일요일', uzbek: 'Yakshanba', romanization: 'iryoil', category: 'kunlar'),

    // Tanishuv
    Word(korean: '이름', uzbek: 'Ism', romanization: 'ireum', category: 'tanishuv'),
    Word(korean: '나이', uzbek: 'Yosh', romanization: 'nai', category: 'tanishuv'),
    Word(korean: '나라', uzbek: 'Mamlakat', romanization: 'nara', category: 'tanishuv'),
    Word(korean: '직업', uzbek: 'Kasb', romanization: 'jigeop', category: 'tanishuv'),
    Word(korean: '학생', uzbek: 'Talaba', romanization: 'haksaeng', category: 'tanishuv'),
    Word(korean: '선생님', uzbek: 'O\'qituvchi', romanization: 'seonsaengnim', category: 'tanishuv'),
    Word(korean: '회사원', uzbek: 'Xodim', romanization: 'hoesawon', category: 'tanishuv'),
    Word(korean: '친구', uzbek: 'Do\'st', romanization: 'chingu', category: 'tanishuv'),
  ];

  static List<Word> getByCategory(String category) {
    return words.where((w) => w.category == category).toList();
  }
}
