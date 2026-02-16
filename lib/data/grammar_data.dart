import '../models/grammar_rule.dart';

class GrammarData {
  static const List<GrammarRule> rules = [
    GrammarRule(
      title: 'Koreys tili gap tuzilishi',
      description:
          'Koreys tilida gap tuzilishi: Ega + To\'ldiruvchi + Kesim (SOV). '
          'Masalan, o\'zbek tilida "Men olma yeyman" deyilsa, '
          'koreys tilida "Men olma yeyman" (나는 사과를 먹어요) tartibida bo\'ladi.',
      examples: [
        GrammarExample(
          korean: '나는 학생입니다.',
          uzbek: 'Men talabaman.',
          romanization: 'Naneun haksaeng-imnida.',
        ),
        GrammarExample(
          korean: '나는 사과를 먹어요.',
          uzbek: 'Men olma yeyman.',
          romanization: 'Naneun sagwareul meogeoyo.',
        ),
      ],
    ),
    GrammarRule(
      title: '-입니다 / -이에요 (Rasmiy gap)',
      description:
          '-입니다 (imnida) — rasmiy uslubda "...dir" ma\'nosini beradi. '
          'Undoshdan keyin -입니다, unli so\'zlardan keyin ham -입니다 ishlatiladi. '
          '-이에요/예요 — yarim rasmiy uslub.',
      examples: [
        GrammarExample(
          korean: '저는 학생입니다.',
          uzbek: 'Men talabaman. (rasmiy)',
          romanization: 'Jeoneun haksaeng-imnida.',
        ),
        GrammarExample(
          korean: '이것은 책입니다.',
          uzbek: 'Bu kitobdir.',
          romanization: 'Igeoseun chaeg-imnida.',
        ),
        GrammarExample(
          korean: '저는 학생이에요.',
          uzbek: 'Men talabaman. (yarim rasmiy)',
          romanization: 'Jeoneun haksaeng-ieyo.',
        ),
      ],
    ),
    GrammarRule(
      title: '-이/가 (Ega belgisi)',
      description:
          '-이 (i) undoshdan keyin, -가 (ga) unlidan keyin ishlatiladi. '
          'Bu qo\'shimcha egani belgilaydi.',
      examples: [
        GrammarExample(
          korean: '날씨가 좋아요.',
          uzbek: 'Ob-havo yaxshi.',
          romanization: 'Nalssiga joayo.',
        ),
        GrammarExample(
          korean: '친구가 왔어요.',
          uzbek: 'Do\'stim keldi.',
          romanization: 'Chinguga wasseoyo.',
        ),
        GrammarExample(
          korean: '물이 차가워요.',
          uzbek: 'Suv sovuq.',
          romanization: 'Muri chagawoyo.',
        ),
      ],
    ),
    GrammarRule(
      title: '-을/를 (To\'ldiruvchi belgisi)',
      description:
          '-을 (eul) undoshdan keyin, -를 (reul) unlidan keyin ishlatiladi. '
          'Bu qo\'shimcha to\'ldiruvchini belgilaydi.',
      examples: [
        GrammarExample(
          korean: '밥을 먹어요.',
          uzbek: 'Ovqat yeyman.',
          romanization: 'Babeul meogeoyo.',
        ),
        GrammarExample(
          korean: '음악을 들어요.',
          uzbek: 'Musiqa tinglayman.',
          romanization: 'Eumageul deureoyo.',
        ),
        GrammarExample(
          korean: '커피를 마셔요.',
          uzbek: 'Qahva ichaman.',
          romanization: 'Keopireul masyeoyo.',
        ),
      ],
    ),
    GrammarRule(
      title: '-에서 (Joy belgisi)',
      description:
          '-에서 (eseo) — "...da" ma\'nosini beradi. Harakat sodir bo\'ladigan joyni bildiradi.',
      examples: [
        GrammarExample(
          korean: '학교에서 공부해요.',
          uzbek: 'Maktabda o\'qiyman.',
          romanization: 'Hakgyoeseo gongbuhaeyo.',
        ),
        GrammarExample(
          korean: '집에서 쉬어요.',
          uzbek: 'Uyda dam olaman.',
          romanization: 'Jibeseo swieoyo.',
        ),
        GrammarExample(
          korean: '카페에서 커피를 마셔요.',
          uzbek: 'Kafeda qahva ichaman.',
          romanization: 'Kapeeseo keopireul masyeoyo.',
        ),
      ],
    ),
    GrammarRule(
      title: '-은/는 (Mavzu belgisi)',
      description:
          '-은 (eun) undoshdan keyin, -는 (neun) unlidan keyin ishlatiladi. '
          'Gapning mavzusini belgilaydi. "...ga kelsak" ma\'nosida.',
      examples: [
        GrammarExample(
          korean: '저는 우즈베키스탄 사람입니다.',
          uzbek: 'Men o\'zbekistonlikman.',
          romanization: 'Jeoneun ujeubekiseutan saram-imnida.',
        ),
        GrammarExample(
          korean: '이름은 뭐예요?',
          uzbek: 'Ismingiz nima?',
          romanization: 'Ireumeun mwoyeyo?',
        ),
      ],
    ),
  ];
}
