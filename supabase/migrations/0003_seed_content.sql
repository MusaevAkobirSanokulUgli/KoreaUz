-- KoreaUz Seed Content
-- Units, Lessons, Guide, Checklists, Mock Test

DO $$
DECLARE
  u1 uuid := gen_random_uuid();
  u2 uuid := gen_random_uuid();
  u3 uuid := gen_random_uuid();
  u4 uuid := gen_random_uuid();
  u5 uuid := gen_random_uuid();
  gc1 uuid := gen_random_uuid();
  gc2 uuid := gen_random_uuid();
  gc3 uuid := gen_random_uuid();
  gc4 uuid := gen_random_uuid();
  gc5 uuid := gen_random_uuid();
  gc6 uuid := gen_random_uuid();
  gc7 uuid := gen_random_uuid();
  gc8 uuid := gen_random_uuid();
  ct1 uuid := gen_random_uuid();
  ct2 uuid := gen_random_uuid();
  ct3 uuid := gen_random_uuid();
  mt1 uuid := gen_random_uuid();
BEGIN

-- ============ LEARNING UNITS ============
INSERT INTO learn_units (id, order_index, title_uz, title_ru, title_ko, description_uz, difficulty) VALUES
(u1, 1, 'Salom va tanishish', 'Приветствие и знакомство', '인사와 소개', 'Asosiy salomlashish va o''zingizni tanishtirish', 1),
(u2, 2, 'Raqamlar va vaqt', 'Числа и время', '숫자와 시간', 'Raqamlar, sana va vaqtni aytish', 1),
(u3, 3, 'Ish joyi', 'Рабочее место', '직장', 'Ish joyida ishlatiladigan so''zlar va iboralar', 2),
(u4, 4, 'Kundalik hayot', 'Повседневная жизнь', '일상생활', 'Har kungi hayotda kerakli iboralar', 2),
(u5, 5, 'Salomatlik va xavfsizlik', 'Здоровье и безопасность', '건강과 안전', 'Sog''liq va xavfsizlik so''zlari', 3);

-- ============ UNIT 1 LESSONS: Greetings ============
INSERT INTO learn_lessons (unit_id, order_index, type, title_uz, title_ru, title_ko, xp_reward, content) VALUES
(u1, 1, 'vocabulary', 'Asosiy salomlashish', 'Основные приветствия', '기본 인사', 15,
'{"vocabulary":[
{"korean":"안녕하세요","romanization":"annyeonghaseyo","uzbek":"Salom","russian":"Здравствуйте","example_kr":"안녕하세요, 만나서 반갑습니다","example_uz":"Salom, tanishganimdan xursandman"},
{"korean":"감사합니다","romanization":"gamsahamnida","uzbek":"Rahmat","russian":"Спасибо","example_kr":"도와주셔서 감사합니다","example_uz":"Yordam berganingiz uchun rahmat"},
{"korean":"죄송합니다","romanization":"joesonghamnida","uzbek":"Kechirasiz","russian":"Извините","example_kr":"늦어서 죄송합니다","example_uz":"Kechikkanim uchun kechirasiz"},
{"korean":"네","romanization":"ne","uzbek":"Ha","russian":"Да","example_kr":"네, 알겠습니다","example_uz":"Ha, tushundim"},
{"korean":"아니요","romanization":"aniyo","uzbek":"Yo''q","russian":"Нет","example_kr":"아니요, 괜찮습니다","example_uz":"Yo''q, yaxshi"},
{"korean":"이름","romanization":"ireum","uzbek":"Ism","russian":"Имя","example_kr":"이름이 뭐예요?","example_uz":"Ismingiz nima?"},
{"korean":"저는","romanization":"jeoneun","uzbek":"Men","russian":"Я","example_kr":"저는 학생입니다","example_uz":"Men talabaman"},
{"korean":"반갑습니다","romanization":"bangapseumnida","uzbek":"Xursandman","russian":"Рад встрече","example_kr":"만나서 반갑습니다","example_uz":"Tanishganimdan xursandman"}
]}'::jsonb),

(u1, 2, 'vocabulary', 'O''zini tanishtirish', 'Представление себя', '자기소개', 15,
'{"vocabulary":[
{"korean":"우즈베키스탄","romanization":"ujeubekiseutan","uzbek":"O''zbekiston","russian":"Узбекистан","example_kr":"저는 우즈베키스탄 사람입니다","example_uz":"Men o''zbekistonlikman"},
{"korean":"사람","romanization":"saram","uzbek":"Odam","russian":"Человек","example_kr":"좋은 사람입니다","example_uz":"Yaxshi odam"},
{"korean":"나이","romanization":"nai","uzbek":"Yosh","russian":"Возраст","example_kr":"나이가 어떻게 되세요?","example_uz":"Yoshingiz nechada?"},
{"korean":"살","romanization":"sal","uzbek":"Yosh (birlik)","russian":"Лет","example_kr":"스물다섯 살입니다","example_uz":"Yigirma besh yoshdaman"},
{"korean":"직업","romanization":"jigeop","uzbek":"Kasb","russian":"Профессия","example_kr":"직업이 뭐예요?","example_uz":"Kasbingiz nima?"},
{"korean":"회사원","romanization":"hoesawon","uzbek":"Xodim","russian":"Офисный работник","example_kr":"저는 회사원입니다","example_uz":"Men xodimman"},
{"korean":"어디","romanization":"eodi","uzbek":"Qayerda","russian":"Где","example_kr":"어디에서 왔어요?","example_uz":"Qayerdan keldingiz?"}
]}'::jsonb),

(u1, 3, 'vocabulary', 'Xayrlashish', 'Прощание', '작별 인사', 15,
'{"vocabulary":[
{"korean":"안녕히 가세요","romanization":"annyeonghi gaseyo","uzbek":"Xayr (ketuvchiga)","russian":"До свидания (уходящему)","example_kr":"안녕히 가세요, 조심하세요","example_uz":"Xayr, ehtiyot bo''ling"},
{"korean":"안녕히 계세요","romanization":"annyeonghi gyeseyo","uzbek":"Xayr (qoluvchiga)","russian":"До свидания (остающемуся)","example_kr":"안녕히 계세요","example_uz":"Xayr, sog'' bo''ling"},
{"korean":"내일 봐요","romanization":"naeil bwayo","uzbek":"Ertaga ko''rishamiz","russian":"Увидимся завтра","example_kr":"내일 봐요!","example_uz":"Ertaga ko''rishamiz!"},
{"korean":"잘 자요","romanization":"jal jayo","uzbek":"Xayrli tun","russian":"Спокойной ночи","example_kr":"잘 자요, 내일 봐요","example_uz":"Xayrli tun, ertaga ko''rishamiz"},
{"korean":"또 만나요","romanization":"tto mannayo","uzbek":"Yana uchrashamiz","russian":"Ещё увидимся","example_kr":"또 만나요!","example_uz":"Yana uchrashamiz!"},
{"korean":"수고하세요","romanization":"sugohaseyo","uzbek":"Ish charchoq","russian":"Хорошей работы","example_kr":"수고하세요!","example_uz":"Yaxshi ishlang!"}
]}'::jsonb),

(u1, 4, 'vocabulary', 'Kundalik iboralar', 'Повседневные фразы', '일상 표현', 15,
'{"vocabulary":[
{"korean":"괜찮아요","romanization":"gwaenchanayo","uzbek":"Yaxshi / Hammasi joyida","russian":"Всё в порядке","example_kr":"괜찮아요, 걱정 마세요","example_uz":"Yaxshi, xavotir olmang"},
{"korean":"모르겠어요","romanization":"moreugesseoyo","uzbek":"Bilmayman","russian":"Не знаю","example_kr":"잘 모르겠어요","example_uz":"Yaxshi bilmayman"},
{"korean":"이해했어요","romanization":"ihaehesseoyo","uzbek":"Tushundim","russian":"Понял","example_kr":"네, 이해했어요","example_uz":"Ha, tushundim"},
{"korean":"잠깐만요","romanization":"jamkkanmanyo","uzbek":"Bir oz kuting","russian":"Подождите","example_kr":"잠깐만요, 확인할게요","example_uz":"Bir oz kuting, tekshirib ko''raman"},
{"korean":"도와주세요","romanization":"dowajuseyo","uzbek":"Yordam bering","russian":"Помогите","example_kr":"도와주세요!","example_uz":"Yordam bering!"},
{"korean":"실례합니다","romanization":"sillyehamnida","uzbek":"Kechirasiz (murojaat)","russian":"Извините (обращение)","example_kr":"실례합니다, 질문이 있어요","example_uz":"Kechirasiz, savolim bor"}
]}'::jsonb),

(u1, 5, 'vocabulary', 'Savol so''zlari', 'Вопросительные слова', '의문사', 15,
'{"vocabulary":[
{"korean":"뭐","romanization":"mwo","uzbek":"Nima","russian":"Что","example_kr":"이거 뭐예요?","example_uz":"Bu nima?"},
{"korean":"왜","romanization":"wae","uzbek":"Nega","russian":"Почему","example_kr":"왜 늦었어요?","example_uz":"Nega kech qoldingiz?"},
{"korean":"언제","romanization":"eonje","uzbek":"Qachon","russian":"Когда","example_kr":"언제 가요?","example_uz":"Qachon borasiz?"},
{"korean":"얼마","romanization":"eolma","uzbek":"Qancha","russian":"Сколько","example_kr":"이거 얼마예요?","example_uz":"Bu qancha?"},
{"korean":"어떻게","romanization":"eotteoke","uzbek":"Qanday","russian":"Как","example_kr":"어떻게 가요?","example_uz":"Qanday boraman?"},
{"korean":"누구","romanization":"nugu","uzbek":"Kim","russian":"Кто","example_kr":"누구세요?","example_uz":"Kimsiz?"}
]}'::jsonb),

(u1, 6, 'vocabulary', 'Joylar va yo''nalishlar', 'Места и направления', '장소와 방향', 15,
'{"vocabulary":[
{"korean":"여기","romanization":"yeogi","uzbek":"Bu yer","russian":"Здесь","example_kr":"여기 앉으세요","example_uz":"Bu yerga o''tiring"},
{"korean":"거기","romanization":"geogi","uzbek":"U yer","russian":"Там","example_kr":"거기에 가세요","example_uz":"U yerga boring"},
{"korean":"왼쪽","romanization":"oenjjok","uzbek":"Chap","russian":"Лево","example_kr":"왼쪽으로 가세요","example_uz":"Chapga boring"},
{"korean":"오른쪽","romanization":"oreunjjok","uzbek":"O''ng","russian":"Право","example_kr":"오른쪽으로 가세요","example_uz":"O''ngga boring"},
{"korean":"앞","romanization":"ap","uzbek":"Old","russian":"Перед","example_kr":"앞에 있어요","example_uz":"Oldinda bor"},
{"korean":"화장실","romanization":"hwajangsil","uzbek":"Hojatxona","russian":"Туалет","example_kr":"화장실이 어디예요?","example_uz":"Hojatxona qayerda?"}
]}'::jsonb),

(u1, 7, 'grammar', 'Koreys gaplari tuzilishi', 'Структура корейских предложений', '한국어 문장 구조', 20,
'{"grammar":{"title_uz":"Koreys tilida gap tuzilishi","title_ru":"Структура предложений в корейском","explanation_uz":"Koreys tilida gap tartibi: Ega + To''ldiruvchi + Kesim. Masalan: 저는 (men) + 학생 (talaba) + 입니다 (man) = Men talabaman. Fe''l har doim gapning oxirida keladi. Bu o''zbek tiliga o''xshaydi!","explanation_ru":"Порядок слов в корейском: Подлежащее + Дополнение + Сказуемое. Глагол всегда в конце предложения.","examples":[{"korean":"저는 학생입니다","uzbek":"Men talabaman","russian":"Я студент"},{"korean":"저는 우즈베키스탄 사람입니다","uzbek":"Men o''zbekistonlikman","russian":"Я из Узбекистана"},{"korean":"저는 회사에서 일합니다","uzbek":"Men kompaniyada ishlayman","russian":"Я работаю в компании"}]}}'::jsonb),

(u1, 8, 'grammar', '-입니다/-이에요 qo''shimchasi', 'Окончание -입니다/-이에요', '-입니다/-이에요 어미', 20,
'{"grammar":{"title_uz":"-입니다 va -이에요 farqi","title_ru":"Разница между -입니다 и -이에요","explanation_uz":"-입니다 (imnida) - rasmiy, hurmatli shakl. Ish joyida, notanish odamlar bilan ishlatiladi. -이에요/예요 (ieyo/yeyo) - norasmiy lekin hurmatli. Do''stlar, tengdoshlar bilan. Undosh bilan tugasa: -이에요, unli bilan tugasa: -예요.","explanation_ru":"-입니다 — формальная вежливая форма для работы. -이에요/예요 — неформальная вежливая для друзей.","examples":[{"korean":"저는 알리입니다","uzbek":"Men Aliman (rasmiy)","russian":"Я Али (формально)"},{"korean":"저는 알리예요","uzbek":"Men Aliman (norasmiy)","russian":"Я Али (неформально)"},{"korean":"학생이에요","uzbek":"Talabaman","russian":"Я студент"}]}}'::jsonb),

(u1, 9, 'grammar', 'Savol tuzish', 'Составление вопросов', '질문 만들기', 20,
'{"grammar":{"title_uz":"Koreys tilida savol tuzish","title_ru":"Составление вопросов на корейском","explanation_uz":"Rasmiy savol: gapning oxiriga -입니까? qo''shing. Norasmiy savol: ohangni ko''taring yoki -요? bilan tugating. Savol so''zlari: 뭐 (nima), 어디 (qayerda), 언제 (qachon), 왜 (nega), 어떻게 (qanday).","explanation_ru":"Формальный вопрос: добавьте -입니까? в конце. Неформальный: поднимите интонацию или -요?","examples":[{"korean":"학생입니까?","uzbek":"Talabamisiz? (rasmiy)","russian":"Вы студент? (формально)"},{"korean":"어디에서 왔어요?","uzbek":"Qayerdan keldingiz?","russian":"Откуда вы?"},{"korean":"이름이 뭐예요?","uzbek":"Ismingiz nima?","russian":"Как вас зовут?"}]}}'::jsonb),

(u1, 10, 'quiz', 'Salomlashish testi 1', 'Тест по приветствиям 1', '인사 퀴즈 1', 25,
'{"quiz":[
{"question_uz":"\"Salom\" koreys tilida qanday aytiladi?","question_ru":"Как сказать \"Здравствуйте\" по-корейски?","options":["안녕하세요","감사합니다","죄송합니다","안녕히 가세요"],"correct_index":0,"explanation_uz":"안녕하세요 (annyeonghaseyo) - salomlashish"},
{"question_uz":"\"Rahmat\" koreys tilida qanday?","question_ru":"Как сказать \"Спасибо\"?","options":["죄송합니다","안녕하세요","감사합니다","괜찮아요"],"correct_index":2,"explanation_uz":"감사합니다 (gamsahamnida) - rahmat"},
{"question_uz":"\"이름이 뭐예요?\" nimani anglatadi?","question_ru":"Что означает \"이름이 뭐예요?\"?","options":["Qayerdan keldingiz?","Ismingiz nima?","Yoshingiz nechada?","Kasbingiz nima?"],"correct_index":1,"explanation_uz":"이름 = ism, 뭐 = nima"},
{"question_uz":"Koreys tilida gap tartibi qanday?","question_ru":"Какой порядок слов в корейском?","options":["Ega+Kesim+To''ldiruvchi","Kesim+Ega+To''ldiruvchi","Ega+To''ldiruvchi+Kesim","To''ldiruvchi+Ega+Kesim"],"correct_index":2,"explanation_uz":"Koreys tilida: Ega + To''ldiruvchi + Kesim (fe''l oxirda)"},
{"question_uz":"Qaysi so''z \"Kechirasiz\" ma''nosini beradi?","question_ru":"Какое слово означает \"Извините\"?","options":["감사합니다","괜찮아요","죄송합니다","안녕하세요"],"correct_index":2,"explanation_uz":"죄송합니다 (joesonghamnida) - kechirasiz"}
]}'::jsonb),

(u1, 11, 'quiz', 'Salomlashish testi 2', 'Тест по приветствиям 2', '인사 퀴즈 2', 25,
'{"quiz":[
{"question_uz":"Ish joyida xayrlashayotganda nima deysiz?","question_ru":"Что говорят при прощании на работе?","options":["잘 자요","수고하세요","안녕하세요","감사합니다"],"correct_index":1,"explanation_uz":"수고하세요 - ish joyida xayrlashish"},
{"question_uz":"\"도와주세요\" nimani anglatadi?","question_ru":"Что означает \"도와주세요\"?","options":["Xayr","Rahmat","Yordam bering","Kechirasiz"],"correct_index":2,"explanation_uz":"도와주세요 = Yordam bering"},
{"question_uz":"\"Yo''q\" koreys tilida qanday?","question_ru":"Как сказать \"Нет\"?","options":["네","아니요","뭐","왜"],"correct_index":1,"explanation_uz":"아니요 (aniyo) = Yo''q"},
{"question_uz":"Rasmiy gaplarda qaysi qo''shimcha ishlatiladi?","question_ru":"Какое окончание используется в формальной речи?","options":["-이에요","-예요","-입니다","-야"],"correct_index":2,"explanation_uz":"-입니다 rasmiy hurmatli shakl"},
{"question_uz":"\"화장실이 어디예요?\" nimani anglatadi?","question_ru":"Что означает \"화장실이 어디예요?\"?","options":["Ovqat qayerda?","Hojatxona qayerda?","Chiqish qayerda?","Bekat qayerda?"],"correct_index":1,"explanation_uz":"화장실 = hojatxona, 어디 = qayerda"}
]}'::jsonb),

(u1, 12, 'quiz', 'Salomlashish yakuniy test', 'Итоговый тест по приветствиям', '인사 종합 퀴즈', 30,
'{"quiz":[
{"question_uz":"\"저는 우즈베키스탄 사람입니다\" nimani anglatadi?","question_ru":"Что означает \"저는 우즈베키스탄 사람입니다\"?","options":["Men Koreyada ishlayman","Men o''zbekistonlikman","Men talabaman","Men xodimman"],"correct_index":1,"explanation_uz":"우즈베키스탄 사람 = O''zbekiston odami"},
{"question_uz":"Ketayotgan odamga nima deysiz?","question_ru":"Что говорят уходящему?","options":["안녕히 계세요","안녕히 가세요","잘 자요","수고하세요"],"correct_index":1,"explanation_uz":"안녕히 가세요 - ketuvchiga aytiladi"},
{"question_uz":"\"Qancha\" koreys tilida qanday?","question_ru":"Как сказать \"Сколько\"?","options":["언제","어디","얼마","뭐"],"correct_index":2,"explanation_uz":"얼마 (eolma) = qancha"},
{"question_uz":"\"잠깐만요\" qachon ishlatiladi?","question_ru":"Когда используется \"잠깐만요\"?","options":["Salomlashganda","Xayrlashganda","Kutishni so''raganda","Rahmat aytganda"],"correct_index":2,"explanation_uz":"잠깐만요 = Bir oz kuting"},
{"question_uz":"\"네, 이해했어요\" nimani anglatadi?","question_ru":"Что означает \"네, 이해했어요\"?","options":["Yo''q, bilmayman","Ha, tushundim","Ha, rahmat","Yo''q, kechirasiz"],"correct_index":1,"explanation_uz":"네 = ha, 이해했어요 = tushundim"}
]}'::jsonb);


-- ============ UNIT 2 LESSONS: Numbers & Time ============
INSERT INTO learn_lessons (unit_id, order_index, type, title_uz, title_ru, title_ko, xp_reward, content) VALUES
(u2, 1, 'vocabulary', 'Sino-koreys raqamlari', 'Китайско-корейские числа', '한자 숫자', 15,
'{"vocabulary":[
{"korean":"일","romanization":"il","uzbek":"1 (bir)","russian":"1","example_kr":"일월은 1월입니다","example_uz":"Yanvar 1-oy"},
{"korean":"이","romanization":"i","uzbek":"2 (ikki)","russian":"2","example_kr":"이번 주","example_uz":"Bu hafta"},
{"korean":"삼","romanization":"sam","uzbek":"3 (uch)","russian":"3","example_kr":"삼층에 있어요","example_uz":"3-qavatda"},
{"korean":"사","romanization":"sa","uzbek":"4 (to''rt)","russian":"4","example_kr":"사월은 봄입니다","example_uz":"Aprel bahor"},
{"korean":"오","romanization":"o","uzbek":"5 (besh)","russian":"5","example_kr":"오분 기다리세요","example_uz":"5 daqiqa kuting"},
{"korean":"십","romanization":"sip","uzbek":"10 (o''n)","russian":"10","example_kr":"십 분 후에","example_uz":"10 daqiqadan keyin"},
{"korean":"백","romanization":"baek","uzbek":"100 (yuz)","russian":"100","example_kr":"백 원","example_uz":"100 von"},
{"korean":"천","romanization":"cheon","uzbek":"1000 (ming)","russian":"1000","example_kr":"천 원","example_uz":"1000 von"}
]}'::jsonb),
(u2, 2, 'vocabulary', 'Koreys raqamlari', 'Корейские числа', '고유어 숫자', 15,
'{"vocabulary":[
{"korean":"하나","romanization":"hana","uzbek":"1 (bir)","russian":"1","example_kr":"하나 주세요","example_uz":"Bitta bering"},
{"korean":"둘","romanization":"dul","uzbek":"2 (ikki)","russian":"2","example_kr":"둘 다 좋아요","example_uz":"Ikkisi ham yaxshi"},
{"korean":"셋","romanization":"set","uzbek":"3 (uch)","russian":"3","example_kr":"세 명","example_uz":"3 kishi"},
{"korean":"넷","romanization":"net","uzbek":"4 (to''rt)","russian":"4","example_kr":"네 시","example_uz":"Soat 4"},
{"korean":"다섯","romanization":"daseot","uzbek":"5 (besh)","russian":"5","example_kr":"다섯 개","example_uz":"5 dona"},
{"korean":"여섯","romanization":"yeoseot","uzbek":"6 (olti)","russian":"6","example_kr":"여섯 시에 끝나요","example_uz":"Soat 6 da tugaydi"}
]}'::jsonb),
(u2, 3, 'vocabulary', 'Vaqt va kun', 'Время и дни', '시간과 요일', 15,
'{"vocabulary":[
{"korean":"시","romanization":"si","uzbek":"Soat","russian":"Час","example_kr":"지금 몇 시예요?","example_uz":"Hozir soat nechchi?"},
{"korean":"분","romanization":"bun","uzbek":"Daqiqa","russian":"Минута","example_kr":"삼십 분","example_uz":"30 daqiqa"},
{"korean":"오전","romanization":"ojeon","uzbek":"Ertalab (AM)","russian":"Утро (AM)","example_kr":"오전 9시","example_uz":"Ertalab soat 9"},
{"korean":"오후","romanization":"ohu","uzbek":"Tushdan keyin (PM)","russian":"После обеда (PM)","example_kr":"오후 3시","example_uz":"Kunduzi soat 3"},
{"korean":"월요일","romanization":"woryoil","uzbek":"Dushanba","russian":"Понедельник","example_kr":"월요일에 출근해요","example_uz":"Dushanbada ishga boraman"},
{"korean":"일요일","romanization":"iryoil","uzbek":"Yakshanba","russian":"Воскресенье","example_kr":"일요일은 쉬는 날이에요","example_uz":"Yakshanba dam olish kuni"}
]}'::jsonb),
(u2, 4, 'vocabulary', 'Oylar va sana', 'Месяцы и даты', '월과 날짜', 15,
'{"vocabulary":[
{"korean":"월","romanization":"wol","uzbek":"Oy","russian":"Месяц","example_kr":"몇 월이에요?","example_uz":"Nechanchi oy?"},
{"korean":"일","romanization":"il","uzbek":"Kun (sana)","russian":"День (дата)","example_kr":"오늘 몇 일이에요?","example_uz":"Bugun nechanchi?"},
{"korean":"오늘","romanization":"oneul","uzbek":"Bugun","russian":"Сегодня","example_kr":"오늘 날씨가 좋아요","example_uz":"Bugun ob-havo yaxshi"},
{"korean":"내일","romanization":"naeil","uzbek":"Ertaga","russian":"Завтра","example_kr":"내일 만나요","example_uz":"Ertaga ko''rishamiz"},
{"korean":"어제","romanization":"eoje","uzbek":"Kecha","russian":"Вчера","example_kr":"어제 일했어요","example_uz":"Kecha ishladim"},
{"korean":"생일","romanization":"saengil","uzbek":"Tug''ilgan kun","russian":"День рождения","example_kr":"생일 축하합니다","example_uz":"Tug''ilgan kuningiz muborak"}
]}'::jsonb),
(u2, 5, 'vocabulary', 'Pul va narxlar', 'Деньги и цены', '돈과 가격', 15,
'{"vocabulary":[
{"korean":"원","romanization":"won","uzbek":"Von (pul birligi)","russian":"Вон (валюта)","example_kr":"만 원","example_uz":"10 ming von"},
{"korean":"만","romanization":"man","uzbek":"10 ming","russian":"10 тысяч","example_kr":"삼만 원","example_uz":"30 ming von"},
{"korean":"얼마예요","romanization":"eolmayeyo","uzbek":"Qancha?","russian":"Сколько стоит?","example_kr":"이거 얼마예요?","example_uz":"Bu qancha turadi?"},
{"korean":"비싸요","romanization":"bissayo","uzbek":"Qimmat","russian":"Дорого","example_kr":"너무 비싸요","example_uz":"Juda qimmat"},
{"korean":"싸요","romanization":"ssayo","uzbek":"Arzon","russian":"Дёшево","example_kr":"여기가 싸요","example_uz":"Bu yerda arzon"},
{"korean":"카드","romanization":"kadeu","uzbek":"Karta","russian":"Карта","example_kr":"카드로 할게요","example_uz":"Karta bilan to''layman"}
]}'::jsonb),
(u2, 6, 'vocabulary', 'Sanash birliklari', 'Счётные слова', '단위 명사', 15,
'{"vocabulary":[
{"korean":"개","romanization":"gae","uzbek":"Dona (umumiy)","russian":"Штука","example_kr":"사과 세 개","example_uz":"3 dona olma"},
{"korean":"명","romanization":"myeong","uzbek":"Kishi","russian":"Человек (счёт.)","example_kr":"다섯 명","example_uz":"5 kishi"},
{"korean":"병","romanization":"byeong","uzbek":"Shisha","russian":"Бутылка","example_kr":"물 한 병","example_uz":"1 shisha suv"},
{"korean":"잔","romanization":"jan","uzbek":"Piyola","russian":"Чашка","example_kr":"커피 한 잔","example_uz":"1 piyola qahva"},
{"korean":"장","romanization":"jang","uzbek":"Varaq","russian":"Лист","example_kr":"종이 두 장","example_uz":"2 varaq qog''oz"},
{"korean":"번","romanization":"beon","uzbek":"Marta","russian":"Раз","example_kr":"한 번 더","example_uz":"Yana bir marta"}
]}'::jsonb),
(u2, 7, 'grammar', 'Raqamlar bilan sanash', 'Счёт с числами', '숫자 세기', 20,
'{"grammar":{"title_uz":"Koreys va sino-koreys raqamlari farqi","title_ru":"Разница между корейскими и китайско-корейскими числами","explanation_uz":"Koreys tilida 2 ta raqam tizimi bor: 1) Sino-koreys: il, i, sam, sa, o... - sana, oy, telefon raqami uchun. 2) Koreys: hana, dul, set, net, daseot... - soat, narsa sanash uchun. Soat: koreys raqamlari (세 시 = 3 soat), Daqiqa: sino-koreys (삼십 분 = 30 daqiqa).","explanation_ru":"В корейском 2 системы чисел. Корейские — для часов и счёта предметов. Китайско-корейские — для дат, минут, телефонов.","examples":[{"korean":"세 시 삼십 분","uzbek":"Soat 3:30","russian":"3:30"},{"korean":"사과 다섯 개","uzbek":"5 dona olma","russian":"5 яблок"},{"korean":"이천이십오년","uzbek":"2025-yil","russian":"2025 год"}]}}'::jsonb),
(u2, 8, 'grammar', 'Vaqtni aytish', 'Как сказать время', '시간 말하기', 20,
'{"grammar":{"title_uz":"Vaqtni koreys tilida aytish","title_ru":"Как говорить время по-корейски","explanation_uz":"Soat = koreys raqami + 시. Daqiqa = sino-koreys raqami + 분. Masalan: 2:30 = 두 시 삼십 분. AM/PM: 오전 (ertalab) / 오후 (tushdan keyin). Jadvalni so''raganda: 몇 시에 시작해요? (Soat nechchida boshlanadi?)","explanation_ru":"Часы = корейские числа + 시. Минуты = китайско-корейские + 분.","examples":[{"korean":"지금 몇 시예요?","uzbek":"Hozir soat nechchi?","russian":"Который сейчас час?"},{"korean":"아홉 시에 출근해요","uzbek":"Soat 9 da ishga boraman","russian":"Иду на работу в 9"},{"korean":"오후 여섯 시에 퇴근해요","uzbek":"Soat 6 da ishdan ketaman","russian":"Ухожу с работы в 6 вечера"}]}}'::jsonb),
(u2, 9, 'grammar', 'Sana aytish', 'Как сказать дату', '날짜 말하기', 20,
'{"grammar":{"title_uz":"Sanani koreys tilida aytish","title_ru":"Даты на корейском","explanation_uz":"Yil + 년, Oy + 월, Kun + 일. Hammasi sino-koreys raqamlari bilan. Masalan: 2025년 3월 15일 = 2025-yil 15-mart. Hafta kunlari: 월(du), 화(se), 수(chor), 목(pay), 금(ju), 토(shan), 일(yak) + 요일.","explanation_ru":"Год + 년, Месяц + 월, День + 일. Все с китайско-корейскими числами.","examples":[{"korean":"오늘은 삼월 십오일이에요","uzbek":"Bugun 15-mart","russian":"Сегодня 15 марта"},{"korean":"생일이 몇 월 며칠이에요?","uzbek":"Tug''ilgan kuningiz qachon?","russian":"Когда ваш день рождения?"},{"korean":"토요일에 쉬어요","uzbek":"Shanbada dam olaman","russian":"В субботу отдыхаю"}]}}'::jsonb),
(u2, 10, 'quiz', 'Raqamlar testi', 'Тест по числам', '숫자 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"천\" bu qancha?","question_ru":"Сколько это \"천\"?","options":["100","1000","10000","10"],"correct_index":1,"explanation_uz":"천 (cheon) = 1000"},
{"question_uz":"Soat 3:30 ni qanday aytasiz?","question_ru":"Как сказать 3:30?","options":["삼 시 삼십 분","세 시 삼십 분","셋 시 삼 분","세 시 서른 분"],"correct_index":1,"explanation_uz":"Soat = koreys raqami (세), daqiqa = sino-koreys (삼십)"},
{"question_uz":"\"얼마예요\" nimani anglatadi?","question_ru":"Что означает \"얼마예요\"?","options":["Bu nima?","Qancha?","Qayerda?","Qachon?"],"correct_index":1,"explanation_uz":"얼마예요 = Qancha turadi?"},
{"question_uz":"\"사과 세 개\" nimani anglatadi?","question_ru":"Что означает \"사과 세 개\"?","options":["3 dona olma","3 shisha suv","3 piyola choy","3 kishi"],"correct_index":0,"explanation_uz":"사과 = olma, 세 = 3, 개 = dona"},
{"question_uz":"Qaysi kun \"일요일\"?","question_ru":"Какой день \"일요일\"?","options":["Dushanba","Juma","Shanba","Yakshanba"],"correct_index":3,"explanation_uz":"일요일 = Yakshanba"}
]}'::jsonb),
(u2, 11, 'quiz', 'Vaqt va pul testi', 'Тест по времени и деньгам', '시간과 돈 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"오전\" nima degani?","question_ru":"Что означает \"오전\"?","options":["Tushdan keyin","Ertalab (AM)","Kechqurun","Tunda"],"correct_index":1,"explanation_uz":"오전 = AM, ertalab"},
{"question_uz":"\"만 원\" bu qancha?","question_ru":"Сколько это \"만 원\"?","options":["1000 von","5000 von","10000 von","100000 von"],"correct_index":2,"explanation_uz":"만 = 10 ming"},
{"question_uz":"\"비싸요\" nimani anglatadi?","question_ru":"Что означает \"비싸요\"?","options":["Arzon","Qimmat","Yaxshi","Yomon"],"correct_index":1,"explanation_uz":"비싸요 = Qimmat"},
{"question_uz":"\"한 번 더\" nimani anglatadi?","question_ru":"Что означает \"한 번 더\"?","options":["Bir dona","Bir marta yana","Bir kishi","Bir soat"],"correct_index":1,"explanation_uz":"한 번 = bir marta, 더 = yana"},
{"question_uz":"Dushanba koreys tilida qanday?","question_ru":"Как по-корейски \"понедельник\"?","options":["일요일","월요일","금요일","토요일"],"correct_index":1,"explanation_uz":"월요일 (woryoil) = Dushanba"}
]}'::jsonb),
(u2, 12, 'quiz', 'Raqamlar yakuniy test', 'Итоговый тест по числам', '숫자 종합 퀴즈', 30,
'{"quiz":[
{"question_uz":"2025-yilni qanday aytasiz?","question_ru":"Как сказать 2025 год?","options":["이천이십오년","이공이오년","둘천둘십오년","이천이오년"],"correct_index":0,"explanation_uz":"이천(2000)+이십(20)+오(5)+년(yil)"},
{"question_uz":"\"카드로 할게요\" nimani anglatadi?","question_ru":"Что означает \"카드로 할게요\"?","options":["Naqd to''layman","Karta bilan to''layman","Karta yo''q","Karta bering"],"correct_index":1,"explanation_uz":"카드 = karta, -로 = bilan"},
{"question_uz":"\"내일\" nima?","question_ru":"Что такое \"내일\"?","options":["Kecha","Bugun","Ertaga","Hafta"],"correct_index":2,"explanation_uz":"내일 = Ertaga"},
{"question_uz":"\"몇 시에 시작해요?\" nimani anglatadi?","question_ru":"Что означает \"몇 시에 시작해요?\"?","options":["Soat nechchi?","Soat nechda boshlanadi?","Qachon tugaydi?","Qancha vaqt?"],"correct_index":1,"explanation_uz":"몇 시 = necha soat, 시작해요 = boshlanadi"},
{"question_uz":"\"종이 두 장\" nimani anglatadi?","question_ru":"Что означает \"종이 두 장\"?","options":["2 ta kitob","2 varaq qog''oz","2 dona ruchka","2 ta sumka"],"correct_index":1,"explanation_uz":"종이 = qog''oz, 두 = 2, 장 = varaq"}
]}'::jsonb);


-- ============ UNIT 3 LESSONS: Workplace ============
INSERT INTO learn_lessons (unit_id, order_index, type, title_uz, title_ru, title_ko, xp_reward, content) VALUES
(u3, 1, 'vocabulary', 'Ish joyi so''zlari', 'Рабочие слова', '직장 단어', 15,
'{"vocabulary":[
{"korean":"공장","romanization":"gongjang","uzbek":"Zavod","russian":"Завод","example_kr":"공장에서 일해요","example_uz":"Zavodda ishlayman"},
{"korean":"사장님","romanization":"sajangnim","uzbek":"Direktor","russian":"Директор","example_kr":"사장님이 오셨어요","example_uz":"Direktor keldi"},
{"korean":"근무","romanization":"geunmu","uzbek":"Ish vaqti","russian":"Рабочее время","example_kr":"근무 시간은 8시부터입니다","example_uz":"Ish vaqti soat 8 dan"},
{"korean":"월급","romanization":"wolgeup","uzbek":"Oylik maosh","russian":"Зарплата","example_kr":"월급은 언제 나와요?","example_uz":"Oylik qachon chiqadi?"},
{"korean":"야근","romanization":"yageun","uzbek":"Qo''shimcha ish","russian":"Сверхурочные","example_kr":"오늘 야근해요","example_uz":"Bugun qo''shimcha ishlayman"},
{"korean":"휴가","romanization":"hyuga","uzbek":"Ta''til","russian":"Отпуск","example_kr":"휴가 신청했어요","example_uz":"Ta''tilga ariza berdim"},
{"korean":"출근","romanization":"chulgeun","uzbek":"Ishga kelish","russian":"Приход на работу","example_kr":"아홉 시에 출근해요","example_uz":"Soat 9 da ishga kelaman"},
{"korean":"퇴근","romanization":"toegeun","uzbek":"Ishdan ketish","russian":"Уход с работы","example_kr":"여섯 시에 퇴근해요","example_uz":"Soat 6 da ishdan ketaman"}
]}'::jsonb),
(u3, 2, 'vocabulary', 'Ishlab chiqarish so''zlari', 'Производственные слова', '생산 단어', 15,
'{"vocabulary":[
{"korean":"기계","romanization":"gigye","uzbek":"Mashina/Dastgoh","russian":"Станок","example_kr":"기계를 조심하세요","example_uz":"Dastgohdan ehtiyot bo''ling"},
{"korean":"제품","romanization":"jepum","uzbek":"Mahsulot","russian":"Продукция","example_kr":"제품을 검사하세요","example_uz":"Mahsulotni tekshiring"},
{"korean":"불량","romanization":"bullyang","uzbek":"Yaroqsiz/Brak","russian":"Брак","example_kr":"불량품이 있어요","example_uz":"Yaroqsiz mahsulot bor"},
{"korean":"작업","romanization":"jageop","uzbek":"Ish jarayoni","russian":"Работа/Операция","example_kr":"작업을 시작하세요","example_uz":"Ishni boshlang"},
{"korean":"안전","romanization":"anjeon","uzbek":"Xavfsizlik","russian":"Безопасность","example_kr":"안전이 제일 중요합니다","example_uz":"Xavfsizlik eng muhim"},
{"korean":"장갑","romanization":"janggap","uzbek":"Qo''lqop","russian":"Перчатки","example_kr":"장갑을 끼세요","example_uz":"Qo''lqop kiying"}
]}'::jsonb),
(u3, 3, 'vocabulary', 'Ish buyruqlari', 'Рабочие команды', '작업 지시', 15,
'{"vocabulary":[
{"korean":"시작하세요","romanization":"sijakaseyo","uzbek":"Boshlang","russian":"Начинайте","example_kr":"작업을 시작하세요","example_uz":"Ishni boshlang"},
{"korean":"멈추세요","romanization":"meomchuseyo","uzbek":"To''xtang","russian":"Остановитесь","example_kr":"기계를 멈추세요","example_uz":"Dastgohni to''xtating"},
{"korean":"조심하세요","romanization":"josimhaseyo","uzbek":"Ehtiyot bo''ling","russian":"Будьте осторожны","example_kr":"뜨거워요, 조심하세요","example_uz":"Issiq, ehtiyot bo''ling"},
{"korean":"확인하세요","romanization":"hwaginhaseyo","uzbek":"Tekshiring","russian":"Проверьте","example_kr":"다시 확인하세요","example_uz":"Qayta tekshiring"},
{"korean":"정리하세요","romanization":"jeongrihaseyo","uzbek":"Tartibga keltiring","russian":"Уберите","example_kr":"작업장을 정리하세요","example_uz":"Ish joyini tartibga keltiring"},
{"korean":"보고하세요","romanization":"bogohaseyo","uzbek":"Xabar bering","russian":"Доложите","example_kr":"문제가 있으면 보고하세요","example_uz":"Muammo bo''lsa xabar bering"}
]}'::jsonb),
(u3, 4, 'vocabulary', 'Mehnat huquqlari', 'Трудовые права', '노동 권리', 15,
'{"vocabulary":[
{"korean":"계약서","romanization":"gyeyakseo","uzbek":"Shartnoma","russian":"Контракт","example_kr":"계약서를 읽어보세요","example_uz":"Shartnomani o''qib ko''ring"},
{"korean":"최저임금","romanization":"choejeoimgeum","uzbek":"Minimal ish haqi","russian":"Минимальная зарплата","example_kr":"최저임금은 올랐어요","example_uz":"Minimal ish haqi ko''tarildi"},
{"korean":"보험","romanization":"boheom","uzbek":"Sug''urta","russian":"Страховка","example_kr":"건강보험에 가입하세요","example_uz":"Sog''liq sug''urtasiga yozing"},
{"korean":"산재","romanization":"sanjae","uzbek":"Ish jarohati","russian":"Производственная травма","example_kr":"산재 보험이 있어요","example_uz":"Ish jarohati sug''urtasi bor"},
{"korean":"상담","romanization":"sangdam","uzbek":"Maslahat","russian":"Консультация","example_kr":"상담을 받고 싶어요","example_uz":"Maslahat olmoqchiman"},
{"korean":"신고","romanization":"singo","uzbek":"Shikoyat qilish","russian":"Жалоба","example_kr":"문제를 신고하세요","example_uz":"Muammoni xabar bering"}
]}'::jsonb),
(u3, 5, 'vocabulary', 'Asbob-uskunalar', 'Инструменты', '도구와 장비', 15,
'{"vocabulary":[
{"korean":"도구","romanization":"dogu","uzbek":"Asbob","russian":"Инструмент","example_kr":"도구를 가져오세요","example_uz":"Asbobni olib keling"},
{"korean":"헬멧","romanization":"helmet","uzbek":"Kaska","russian":"Каска","example_kr":"헬멧을 쓰세요","example_uz":"Kaska kiying"},
{"korean":"안전화","romanization":"anjeonhwa","uzbek":"Xavfsizlik poyabzali","russian":"Защитная обувь","example_kr":"안전화를 신으세요","example_uz":"Xavfsizlik poyabzali kiying"},
{"korean":"마스크","romanization":"masekeu","uzbek":"Niqob","russian":"Маска","example_kr":"마스크를 착용하세요","example_uz":"Niqob taqing"},
{"korean":"소화기","romanization":"sohwagi","uzbek":"O''t o''chirish apparati","russian":"Огнетушитель","example_kr":"소화기 위치를 확인하세요","example_uz":"O''t o''chirish apparati joyini bilib oling"},
{"korean":"비상구","romanization":"bisangu","uzbek":"Favqulodda chiqish","russian":"Аварийный выход","example_kr":"비상구를 알아두세요","example_uz":"Favqulodda chiqishni bilib oling"}
]}'::jsonb),
(u3, 6, 'vocabulary', 'Ish muhiti', 'Рабочая среда', '작업 환경', 15,
'{"vocabulary":[
{"korean":"식당","romanization":"sikdang","uzbek":"Oshxona","russian":"Столовая","example_kr":"식당에서 점심 먹어요","example_uz":"Oshxonada tushlik qilaman"},
{"korean":"기숙사","romanization":"gisuksa","uzbek":"Yotoqxona","russian":"Общежитие","example_kr":"기숙사에서 살아요","example_uz":"Yotoqxonada yashayman"},
{"korean":"사무실","romanization":"samusil","uzbek":"Ofis","russian":"Офис","example_kr":"사무실은 2층에 있어요","example_uz":"Ofis 2-qavatda"},
{"korean":"창고","romanization":"changgo","uzbek":"Ombor","russian":"Склад","example_kr":"창고에서 가져오세요","example_uz":"Ombordan olib keling"},
{"korean":"회의","romanization":"hoeui","uzbek":"Yig''ilish","russian":"Совещание","example_kr":"오후에 회의가 있어요","example_uz":"Tushdan keyin yig''ilish bor"},
{"korean":"교대","romanization":"gyodae","uzbek":"Smena","russian":"Смена","example_kr":"야간 교대입니다","example_uz":"Tungi smena"}
]}'::jsonb),
(u3, 7, 'grammar', 'Hurmat shakllari', 'Формы вежливости', '존댓말', 20,
'{"grammar":{"title_uz":"Ish joyida hurmat shakllari","title_ru":"Формы вежливости на работе","explanation_uz":"Ish joyida DOIM rasmiy shaklni ishlating: -습니다/ㅂ니다 (gap), -십시오 (buyruq). Kattaroqlarga: -님 (hurmat qo''shimchasi). Masalan: 사장님 (direktor), 부장님 (bo''lim boshlig''i). Hech qachon direktorga norasmiy gapirmang!","explanation_ru":"На работе ВСЕГДА используйте формальную форму. Добавляйте -님 к должностям.","examples":[{"korean":"사장님, 보고서 준비했습니다","uzbek":"Direktor, hisobot tayyor","russian":"Директор, отчёт готов"},{"korean":"작업을 시작하겠습니다","uzbek":"Ishni boshlayman","russian":"Начинаю работу"},{"korean":"도와주십시오","uzbek":"Yordam bering (rasmiy)","russian":"Помогите (формально)"}]}}'::jsonb),
(u3, 8, 'grammar', 'Iltimos va buyruq', 'Просьбы и приказы', '요청과 명령', 20,
'{"grammar":{"title_uz":"Iltimos bildirish - (으)세요","title_ru":"Выражение просьбы — (으)세요","explanation_uz":"-(으)세요 — hurmatli iltimos/buyruq shakli. Unli bilan tugagan fe''lga: -세요. Undosh bilan tugaganga: -으세요. Bu shaklni ish joyida ko''p ishlatasiz. Masalan: 하다 → 하세요 (qiling), 읽다 → 읽으세요 (o''qing).","explanation_ru":"-(으)세요 — вежливая форма просьбы. После гласной: -세요, после согласной: -으세요.","examples":[{"korean":"여기 앉으세요","uzbek":"Bu yerga o''tiring","russian":"Садитесь сюда"},{"korean":"이거 확인하세요","uzbek":"Buni tekshiring","russian":"Проверьте это"},{"korean":"조심하세요","uzbek":"Ehtiyot bo''ling","russian":"Будьте осторожны"}]}}'::jsonb),
(u3, 9, 'grammar', 'Mumkin/mumkin emas', 'Можно/нельзя', '할 수 있다/없다', 20,
'{"grammar":{"title_uz":"Imkoniyat bildirish","title_ru":"Выражение возможности","explanation_uz":"할 수 있어요 = qila olaman (mumkin). 할 수 없어요 = qila olmayman (mumkin emas). Fe''l + -(으)ㄹ 수 있다/없다. Masalan: 한국어를 할 수 있어요 = Koreys tilida gapira olaman. Ish joyida ko''p ishlatiladi.","explanation_ru":"할 수 있어요 — могу, 할 수 없어요 — не могу.","examples":[{"korean":"한국어를 할 수 있어요","uzbek":"Koreys tilida gapira olaman","russian":"Могу говорить по-корейски"},{"korean":"내일 올 수 있어요?","uzbek":"Ertaga kela olasizmi?","russian":"Можете прийти завтра?"},{"korean":"혼자 할 수 없어요","uzbek":"Yolg''iz qila olmayman","russian":"Один не могу"}]}}'::jsonb),
(u3, 10, 'quiz', 'Ish joyi testi', 'Тест по рабочему месту', '직장 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"공장\" nimani anglatadi?","question_ru":"Что означает \"공장\"?","options":["Ofis","Zavod","Do''kon","Maktab"],"correct_index":1,"explanation_uz":"공장 = zavod"},
{"question_uz":"\"월급은 언제 나와요?\" nimani anglatadi?","question_ru":"Что означает \"월급은 언제 나와요?\"?","options":["Ish qachon boshlanadi?","Oylik qachon chiqadi?","Ta''til qachon?","Smena qachon?"],"correct_index":1,"explanation_uz":"월급 = oylik, 언제 = qachon, 나와요 = chiqadi"},
{"question_uz":"Xavfsizlik koreys tilida qanday?","question_ru":"Как по-корейски \"безопасность\"?","options":["작업","안전","불량","근무"],"correct_index":1,"explanation_uz":"안전 (anjeon) = xavfsizlik"},
{"question_uz":"\"장갑을 끼세요\" nima degani?","question_ru":"Что означает \"장갑을 끼세요\"?","options":["Kaska kiying","Qo''lqop kiying","Niqob taqing","Poyabzal kiying"],"correct_index":1,"explanation_uz":"장갑 = qo''lqop, 끼세요 = kiying"},
{"question_uz":"\"퇴근\" nima?","question_ru":"Что такое \"퇴근\"?","options":["Ishga kelish","Ta''til","Ishdan ketish","Qo''shimcha ish"],"correct_index":2,"explanation_uz":"퇴근 = ishdan ketish"}
]}'::jsonb),
(u3, 11, 'quiz', 'Xavfsizlik testi', 'Тест по безопасности', '안전 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"비상구\" nima?","question_ru":"Что такое \"비상구\"?","options":["Kirish","Favqulodda chiqish","Ombor","Oshxona"],"correct_index":1,"explanation_uz":"비상구 = favqulodda chiqish"},
{"question_uz":"\"소화기\" nima?","question_ru":"Что такое \"소화기\"?","options":["Kaska","O''t o''chirish apparati","Qo''lqop","Niqob"],"correct_index":1,"explanation_uz":"소화기 = o''t o''chirish apparati"},
{"question_uz":"\"조심하세요\" qachon aytiladi?","question_ru":"Когда говорят \"조심하세요\"?","options":["Salomlashganda","Xayrlashganda","Ogohlantirish","Rahmat aytganda"],"correct_index":2,"explanation_uz":"조심하세요 = Ehtiyot bo''ling (ogohlantirish)"},
{"question_uz":"\"산재\" nimani anglatadi?","question_ru":"Что означает \"산재\"?","options":["Ta''til","Ish jarohati","Oylik","Smena"],"correct_index":1,"explanation_uz":"산재 = ish jarohati (산업재해)"},
{"question_uz":"Ish joyida qaysi hurmat shaklini ishlatish kerak?","question_ru":"Какую форму вежливости использовать на работе?","options":["Norasmiy (반말)","Hurmatli rasmiy (-습니다)","Istalgan","Faqat inglizcha"],"correct_index":1,"explanation_uz":"Ish joyida doim rasmiy shaklni ishlating"}
]}'::jsonb),
(u3, 12, 'quiz', 'Ish joyi yakuniy test', 'Итоговый тест по работе', '직장 종합 퀴즈', 30,
'{"quiz":[
{"question_uz":"\"계약서를 읽어보세요\" nimani anglatadi?","question_ru":"Что означает \"계약서를 읽어보세요\"?","options":["Shartnomani imzolang","Shartnomani o''qib ko''ring","Shartnomani yozing","Shartnomani oling"],"correct_index":1,"explanation_uz":"계약서 = shartnoma, 읽어보세요 = o''qib ko''ring"},
{"question_uz":"\"기숙사\" nima?","question_ru":"Что такое \"기숙사\"?","options":["Ofis","Oshxona","Yotoqxona","Zavod"],"correct_index":2,"explanation_uz":"기숙사 = yotoqxona"},
{"question_uz":"Muammoni xabar berish uchun nima deysiz?","question_ru":"Что сказать, чтобы сообщить о проблеме?","options":["감사합니다","문제를 신고하세요","괜찮아요","잘 자요"],"correct_index":1,"explanation_uz":"신고하세요 = xabar bering/shikoyat qiling"},
{"question_uz":"\"야간 교대\" nima?","question_ru":"Что такое \"야간 교대\"?","options":["Kunduzgi smena","Tungi smena","Ta''til","Qo''shimcha ish"],"correct_index":1,"explanation_uz":"야간 = tungi, 교대 = smena"},
{"question_uz":"\"최저임금\" nima?","question_ru":"Что такое \"최저임금\"?","options":["Maksimal ish haqi","Minimal ish haqi","Bonus","Sug''urta"],"correct_index":1,"explanation_uz":"최저임금 = eng kam ish haqi"}
]}'::jsonb);


-- ============ UNIT 4 LESSONS: Daily Life ============
INSERT INTO learn_lessons (unit_id, order_index, type, title_uz, title_ru, title_ko, xp_reward, content) VALUES
(u4, 1, 'vocabulary', 'Ovqat va ichimliklar', 'Еда и напитки', '음식과 음료', 15,
'{"vocabulary":[
{"korean":"밥","romanization":"bap","uzbek":"Guruch/Ovqat","russian":"Рис/Еда","example_kr":"밥 먹었어요?","example_uz":"Ovqat yedingizmi?"},
{"korean":"물","romanization":"mul","uzbek":"Suv","russian":"Вода","example_kr":"물 주세요","example_uz":"Suv bering"},
{"korean":"고기","romanization":"gogi","uzbek":"Go''sht","russian":"Мясо","example_kr":"고기를 좋아해요","example_uz":"Go''shtni yoqtiraman"},
{"korean":"김치","romanization":"gimchi","uzbek":"Kimchi","russian":"Кимчи","example_kr":"김치 맛있어요","example_uz":"Kimchi mazali"},
{"korean":"맛있어요","romanization":"masisseoyo","uzbek":"Mazali","russian":"Вкусно","example_kr":"정말 맛있어요","example_uz":"Juda mazali"},
{"korean":"식사","romanization":"siksa","uzbek":"Ovqat yeyish","russian":"Приём пищи","example_kr":"식사하세요","example_uz":"Ovqatlaning"},
{"korean":"편의점","romanization":"pyeonuijeom","uzbek":"Minimarket","russian":"Магазин у дома","example_kr":"편의점에서 샀어요","example_uz":"Minimarketdan oldim"}
]}'::jsonb),
(u4, 2, 'vocabulary', 'Transport', 'Транспорт', '교통', 15,
'{"vocabulary":[
{"korean":"버스","romanization":"beoseu","uzbek":"Avtobus","russian":"Автобус","example_kr":"버스를 타세요","example_uz":"Avtobusga mining"},
{"korean":"지하철","romanization":"jihacheol","uzbek":"Metro","russian":"Метро","example_kr":"지하철이 빨라요","example_uz":"Metro tez"},
{"korean":"역","romanization":"yeok","uzbek":"Bekat/Stansiya","russian":"Станция","example_kr":"다음 역에서 내리세요","example_uz":"Keyingi bekatda tushing"},
{"korean":"택시","romanization":"taeksi","uzbek":"Taksi","russian":"Такси","example_kr":"택시 불러주세요","example_uz":"Taksi chaqiring"},
{"korean":"표","romanization":"pyo","uzbek":"Chipta","russian":"Билет","example_kr":"표를 사세요","example_uz":"Chipta oling"},
{"korean":"교통카드","romanization":"gyotongkadeu","uzbek":"Transport kartasi","russian":"Транспортная карта","example_kr":"교통카드를 충전하세요","example_uz":"Transport kartasini to''ldiring"}
]}'::jsonb),
(u4, 3, 'vocabulary', 'Xarid qilish', 'Покупки', '쇼핑', 15,
'{"vocabulary":[
{"korean":"마트","romanization":"mateu","uzbek":"Supermarket","russian":"Супермаркет","example_kr":"마트에 가요","example_uz":"Supermarketga boraman"},
{"korean":"옷","romanization":"ot","uzbek":"Kiyim","russian":"Одежда","example_kr":"새 옷을 샀어요","example_uz":"Yangi kiyim oldim"},
{"korean":"사다","romanization":"sada","uzbek":"Sotib olmoq","russian":"Покупать","example_kr":"뭐 사고 싶어요?","example_uz":"Nima sotib olmoqchisiz?"},
{"korean":"크다","romanization":"keuda","uzbek":"Katta","russian":"Большой","example_kr":"이거 너무 커요","example_uz":"Bu juda katta"},
{"korean":"작다","romanization":"jakda","uzbek":"Kichik","russian":"Маленький","example_kr":"작은 사이즈 있어요?","example_uz":"Kichik o''lcham bormi?"},
{"korean":"영수증","romanization":"yeongsujeung","uzbek":"Chek","russian":"Чек","example_kr":"영수증 주세요","example_uz":"Chek bering"}
]}'::jsonb),
(u4, 4, 'vocabulary', 'Ob-havo', 'Погода', '날씨', 15,
'{"vocabulary":[
{"korean":"날씨","romanization":"nalssi","uzbek":"Ob-havo","russian":"Погода","example_kr":"오늘 날씨가 좋아요","example_uz":"Bugun ob-havo yaxshi"},
{"korean":"추워요","romanization":"chuwoyo","uzbek":"Sovuq","russian":"Холодно","example_kr":"밖에 추워요","example_uz":"Tashqarida sovuq"},
{"korean":"더워요","romanization":"deowoyo","uzbek":"Issiq","russian":"Жарко","example_kr":"여름에 더워요","example_uz":"Yozda issiq"},
{"korean":"비","romanization":"bi","uzbek":"Yomg''ir","russian":"Дождь","example_kr":"비가 와요","example_uz":"Yomg''ir yog''yapti"},
{"korean":"눈","romanization":"nun","uzbek":"Qor","russian":"Снег","example_kr":"눈이 와요","example_uz":"Qor yog''yapti"},
{"korean":"우산","romanization":"usan","uzbek":"Soyabon","russian":"Зонт","example_kr":"우산 가져가세요","example_uz":"Soyabon olib boring"}
]}'::jsonb),
(u4, 5, 'vocabulary', 'Telefon va aloqa', 'Телефон и связь', '전화와 통신', 15,
'{"vocabulary":[
{"korean":"전화","romanization":"jeonhwa","uzbek":"Telefon","russian":"Телефон","example_kr":"전화 주세요","example_uz":"Telefon qiling"},
{"korean":"문자","romanization":"munja","uzbek":"SMS xabar","russian":"СМС","example_kr":"문자 보낼게요","example_uz":"SMS jo''nataman"},
{"korean":"인터넷","romanization":"inteonet","uzbek":"Internet","russian":"Интернет","example_kr":"인터넷이 안 돼요","example_uz":"Internet ishlamayapti"},
{"korean":"와이파이","romanization":"waipai","uzbek":"Wi-Fi","russian":"Wi-Fi","example_kr":"와이파이 비밀번호 뭐예요?","example_uz":"Wi-Fi paroli nima?"},
{"korean":"충전","romanization":"chungjeon","uzbek":"Zaryadlash","russian":"Зарядка","example_kr":"핸드폰 충전해야 해요","example_uz":"Telefonni zaryadlashim kerak"},
{"korean":"번호","romanization":"beonho","uzbek":"Raqam","russian":"Номер","example_kr":"전화번호가 뭐예요?","example_uz":"Telefon raqamingiz nima?"}
]}'::jsonb),
(u4, 6, 'vocabulary', 'Uy va turar joy', 'Дом и жильё', '집과 주거', 15,
'{"vocabulary":[
{"korean":"집","romanization":"jip","uzbek":"Uy","russian":"Дом","example_kr":"집에 가고 싶어요","example_uz":"Uyga bormoqchiman"},
{"korean":"방","romanization":"bang","uzbek":"Xona","russian":"Комната","example_kr":"방이 깨끗해요","example_uz":"Xona toza"},
{"korean":"월세","romanization":"wolse","uzbek":"Oylik ijara","russian":"Ежемесячная аренда","example_kr":"월세가 얼마예요?","example_uz":"Oylik ijara qancha?"},
{"korean":"보증금","romanization":"bojeunggeum","uzbek":"Garov puli","russian":"Залог","example_kr":"보증금은 백만 원이에요","example_uz":"Garov puli 1 million von"},
{"korean":"이사","romanization":"isa","uzbek":"Ko''chish","russian":"Переезд","example_kr":"다음 달에 이사해요","example_uz":"Keyingi oyda ko''chaman"},
{"korean":"열쇠","romanization":"yeolsoe","uzbek":"Kalit","russian":"Ключ","example_kr":"열쇠를 잃어버렸어요","example_uz":"Kalitni yo''qotib qo''ydim"}
]}'::jsonb),
(u4, 7, 'grammar', 'Xohish bildirish', 'Выражение желания', '희망 표현', 20,
'{"grammar":{"title_uz":"Xohish bildirish: -고 싶어요","title_ru":"Выражение желания: -고 싶어요","explanation_uz":"Fe''l + -고 싶어요 = ...moqchiman. Masalan: 가다(bormoq) → 가고 싶어요 (bormoqchiman). So''roq shaklida: -고 싶어요? = ...moqchimisiz? Bu shaklni har kuni ishlatasiz!","explanation_ru":"Глагол + -고 싶어요 = хочу. Вопрос: -고 싶어요?","examples":[{"korean":"집에 가고 싶어요","uzbek":"Uyga bormoqchiman","russian":"Хочу домой"},{"korean":"밥 먹고 싶어요","uzbek":"Ovqat yemoqchiman","russian":"Хочу есть"},{"korean":"뭐 하고 싶어요?","uzbek":"Nima qilmoqchisiz?","russian":"Что хотите делать?"}]}}'::jsonb),
(u4, 8, 'grammar', 'Kerak/lozim', 'Нужно/должен', '해야 하다', 20,
'{"grammar":{"title_uz":"Zaruriyat bildirish: -아/어야 해요","title_ru":"Выражение необходимости: -아/어야 해요","explanation_uz":"Fe''l + -아/어야 해요 = ...lozim/kerak. Masalan: 하다(qilmoq) → 해야 해요 (qilishim kerak). 가다(bormoq) → 가야 해요 (borishim kerak). Ish joyida ko''p ishlatiladi.","explanation_ru":"Глагол + -아/어야 해요 = должен, нужно.","examples":[{"korean":"일해야 해요","uzbek":"Ishlashim kerak","russian":"Должен работать"},{"korean":"병원에 가야 해요","uzbek":"Kasalxonaga borishim kerak","russian":"Нужно в больницу"},{"korean":"한국어를 공부해야 해요","uzbek":"Koreys tilini o''rganishim kerak","russian":"Нужно учить корейский"}]}}'::jsonb),
(u4, 9, 'grammar', 'O''tgan zamon', 'Прошедшее время', '과거 시제', 20,
'{"grammar":{"title_uz":"O''tgan zamon: -았/었어요","title_ru":"Прошедшее время: -았/었어요","explanation_uz":"Fe''l + -았/었어요 = ...dim. ㅏ,ㅗ unlilari uchun: -았어요. Boshqa unlilari uchun: -었어요. 하다 → 했어요. Masalan: 먹다(yemoq) → 먹었어요 (yedim). 가다(bormoq) → 갔어요 (bordim).","explanation_ru":"Прошедшее время: после ㅏ,ㅗ → -았어요, остальные → -었어요, 하다 → 했어요.","examples":[{"korean":"어제 일했어요","uzbek":"Kecha ishladim","russian":"Вчера работал"},{"korean":"밥 먹었어요","uzbek":"Ovqat yedim","russian":"Поел"},{"korean":"한국에 왔어요","uzbek":"Koreyaga keldim","russian":"Приехал в Корею"}]}}'::jsonb),
(u4, 10, 'quiz', 'Kundalik hayot testi', 'Тест по повседневной жизни', '일상생활 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"밥 먹었어요?\" nimani anglatadi?","question_ru":"Что означает \"밥 먹었어요?\"?","options":["Ovqat yedingizmi?","Ovqat bormi?","Ovqat yemoqchimisiz?","Ovqat mazalimi?"],"correct_index":0,"explanation_uz":"밥 = ovqat, 먹었어요 = yedingiz (o''tgan zamon)"},
{"question_uz":"\"지하철\" nima?","question_ru":"Что такое \"지하철\"?","options":["Avtobus","Taksi","Metro","Poyezd"],"correct_index":2,"explanation_uz":"지하철 = metro"},
{"question_uz":"\"집에 가고 싶어요\" nima degani?","question_ru":"Что означает \"집에 가고 싶어요\"?","options":["Uyda borman","Uyga bormoqchiman","Uyga bordim","Uy qayerda?"],"correct_index":1,"explanation_uz":"-고 싶어요 = ...moqchiman"},
{"question_uz":"\"비가 와요\" nima?","question_ru":"Что означает \"비가 와요\"?","options":["Qor yog''yapti","Yomg''ir yog''yapti","Shamol esyapti","Ob-havo yaxshi"],"correct_index":1,"explanation_uz":"비 = yomg''ir, 와요 = kelyapti"},
{"question_uz":"\"월세\" nima?","question_ru":"Что такое \"월세\"?","options":["Garov puli","Oylik maosh","Oylik ijara","Kommunal to''lov"],"correct_index":2,"explanation_uz":"월세 = oylik ijara haqi"}
]}'::jsonb),
(u4, 11, 'quiz', 'Transport va xarid testi', 'Тест по транспорту и покупкам', '교통과 쇼핑 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"다음 역에서 내리세요\" nima degani?","question_ru":"Что означает \"다음 역에서 내리세요\"?","options":["Bu bekatda turing","Keyingi bekatda tushing","Oxirgi bekatga boring","Bekat qayerda?"],"correct_index":1,"explanation_uz":"다음 = keyingi, 역 = bekat, 내리세요 = tushing"},
{"question_uz":"\"영수증 주세요\" nima?","question_ru":"Что означает \"영수증 주세요\"?","options":["Pul bering","Chek bering","Chipta bering","Sumka bering"],"correct_index":1,"explanation_uz":"영수증 = chek, 주세요 = bering"},
{"question_uz":"\"추워요\" nima?","question_ru":"Что означает \"추워요\"?","options":["Issiq","Sovuq","Yaxshi","Yomon"],"correct_index":1,"explanation_uz":"추워요 = sovuq"},
{"question_uz":"\"핸드폰 충전해야 해요\" nimani anglatadi?","question_ru":"Что означает \"핸드폰 충전해야 해요\"?","options":["Telefon sotib olishim kerak","Telefonni zaryadlashim kerak","Telefon raqamim yo''q","Telefon buzildi"],"correct_index":1,"explanation_uz":"충전해야 해요 = zaryadlashim kerak"},
{"question_uz":"\"맛있어요\" nima?","question_ru":"Что означает \"맛있어요\"?","options":["Qimmat","Arzon","Mazali","Issiq"],"correct_index":2,"explanation_uz":"맛있어요 = mazali"}
]}'::jsonb),
(u4, 12, 'quiz', 'Kundalik yakuniy test', 'Итоговый тест', '일상 종합 퀴즈', 30,
'{"quiz":[
{"question_uz":"\"어제 일했어요\" nima degani?","question_ru":"Что означает \"어제 일했어요\"?","options":["Bugun ishlayman","Kecha ishladim","Ertaga ishlayman","Ish joyim bor"],"correct_index":1,"explanation_uz":"어제 = kecha, 일했어요 = ishladim"},
{"question_uz":"\"뭐 하고 싶어요?\" nima?","question_ru":"Что означает \"뭐 하고 싶어요?\"?","options":["Nima qilyapsiz?","Nima qilmoqchisiz?","Nima qildingiz?","Nima qilish kerak?"],"correct_index":1,"explanation_uz":"뭐 = nima, -고 싶어요 = moqchisiz"},
{"question_uz":"\"편의점\" nima?","question_ru":"Что такое \"편의점\"?","options":["Restoran","Supermarket","Minimarket","Bozor"],"correct_index":2,"explanation_uz":"편의점 = minimarket (convenience store)"},
{"question_uz":"\"보증금\" nima?","question_ru":"Что такое \"보증금\"?","options":["Oylik ijara","Garov puli","Kommunal to''lov","Maosh"],"correct_index":1,"explanation_uz":"보증금 = garov puli (deposit)"},
{"question_uz":"\"병원에 가야 해요\" nima?","question_ru":"Что означает \"병원에 가야 해요\"?","options":["Kasalxonada ishlayman","Kasalxonaga bormoqchiman","Kasalxonaga borishim kerak","Kasalxona qayerda?"],"correct_index":2,"explanation_uz":"-아야 해요 = kerak/lozim"}
]}'::jsonb);


-- ============ UNIT 5 LESSONS: Health & Safety ============
INSERT INTO learn_lessons (unit_id, order_index, type, title_uz, title_ru, title_ko, xp_reward, content) VALUES
(u5, 1, 'vocabulary', 'Tana a''zolari', 'Части тела', '신체 부위', 15,
'{"vocabulary":[
{"korean":"머리","romanization":"meori","uzbek":"Bosh","russian":"Голова","example_kr":"머리가 아파요","example_uz":"Boshim og''riyapti"},
{"korean":"배","romanization":"bae","uzbek":"Qorin","russian":"Живот","example_kr":"배가 아파요","example_uz":"Qornim og''riyapti"},
{"korean":"손","romanization":"son","uzbek":"Qo''l","russian":"Рука","example_kr":"손을 다쳤어요","example_uz":"Qo''limni jarohatladim"},
{"korean":"다리","romanization":"dari","uzbek":"Oyoq","russian":"Нога","example_kr":"다리가 아파요","example_uz":"Oyog''im og''riyapti"},
{"korean":"눈","romanization":"nun","uzbek":"Ko''z","russian":"Глаз","example_kr":"눈이 아파요","example_uz":"Ko''zim og''riyapti"},
{"korean":"이","romanization":"i","uzbek":"Tish","russian":"Зуб","example_kr":"이가 아파요","example_uz":"Tishim og''riyapti"}
]}'::jsonb),
(u5, 2, 'vocabulary', 'Kasallik va belgilar', 'Болезни и симптомы', '질병과 증상', 15,
'{"vocabulary":[
{"korean":"아파요","romanization":"apayo","uzbek":"Og''riyapti","russian":"Болит","example_kr":"여기가 아파요","example_uz":"Bu yerim og''riyapti"},
{"korean":"열","romanization":"yeol","uzbek":"Isitma","russian":"Температура","example_kr":"열이 있어요","example_uz":"Isitmam bor"},
{"korean":"기침","romanization":"gichim","uzbek":"Yo''tal","russian":"Кашель","example_kr":"기침이 나요","example_uz":"Yo''talim bor"},
{"korean":"감기","romanization":"gamgi","uzbek":"Shamollash","russian":"Простуда","example_kr":"감기에 걸렸어요","example_uz":"Shamollab qoldim"},
{"korean":"다치다","romanization":"dachida","uzbek":"Jarohat olmoq","russian":"Пораниться","example_kr":"손을 다쳤어요","example_uz":"Qo''limni jarohatladim"},
{"korean":"피","romanization":"pi","uzbek":"Qon","russian":"Кровь","example_kr":"피가 나요","example_uz":"Qon kelyapti"}
]}'::jsonb),
(u5, 3, 'vocabulary', 'Kasalxona va davolash', 'Больница и лечение', '병원과 치료', 15,
'{"vocabulary":[
{"korean":"병원","romanization":"byeongwon","uzbek":"Kasalxona","russian":"Больница","example_kr":"병원에 가야 해요","example_uz":"Kasalxonaga borishim kerak"},
{"korean":"약","romanization":"yak","uzbek":"Dori","russian":"Лекарство","example_kr":"약을 먹으세요","example_uz":"Dori iching"},
{"korean":"의사","romanization":"uisa","uzbek":"Shifokor","russian":"Врач","example_kr":"의사를 만나고 싶어요","example_uz":"Shifokorni ko''rmoqchiman"},
{"korean":"약국","romanization":"yakguk","uzbek":"Dorixona","russian":"Аптека","example_kr":"약국이 어디예요?","example_uz":"Dorixona qayerda?"},
{"korean":"구급차","romanization":"gugeupcha","uzbek":"Tez yordam","russian":"Скорая помощь","example_kr":"구급차를 불러주세요","example_uz":"Tez yordamni chaqiring"},
{"korean":"보험증","romanization":"boheomjeung","uzbek":"Sug''urta kartasi","russian":"Страховая карта","example_kr":"보험증을 가져오세요","example_uz":"Sug''urta kartasini olib keling"}
]}'::jsonb),
(u5, 4, 'vocabulary', 'Xavfsizlik belgilari', 'Знаки безопасности', '안전 표지판', 15,
'{"vocabulary":[
{"korean":"위험","romanization":"wiheom","uzbek":"Xavfli","russian":"Опасно","example_kr":"위험! 들어가지 마세요","example_uz":"Xavfli! Kirmang"},
{"korean":"금지","romanization":"geumji","uzbek":"Taqiqlangan","russian":"Запрещено","example_kr":"출입 금지","example_uz":"Kirish taqiqlangan"},
{"korean":"주의","romanization":"juui","uzbek":"Diqqat","russian":"Внимание","example_kr":"주의하세요","example_uz":"Diqqat qiling"},
{"korean":"비상","romanization":"bisang","uzbek":"Favqulodda","russian":"Аварийный","example_kr":"비상 상황입니다","example_uz":"Favqulodda holat"},
{"korean":"대피","romanization":"daepi","uzbek":"Evakuatsiya","russian":"Эвакуация","example_kr":"대피하세요","example_uz":"Evakuatsiya qiling"},
{"korean":"응급","romanization":"eunggeup","uzbek":"Shoshilinch","russian":"Экстренный","example_kr":"응급 상황이에요","example_uz":"Shoshilinch holat"}
]}'::jsonb),
(u5, 5, 'vocabulary', 'Favqulodda holatlar', 'Экстренные ситуации', '긴급 상황', 15,
'{"vocabulary":[
{"korean":"불","romanization":"bul","uzbek":"Olov","russian":"Огонь","example_kr":"불이야!","example_uz":"Yong''in!"},
{"korean":"도와주세요","romanization":"dowajuseyo","uzbek":"Yordam bering","russian":"Помогите","example_kr":"도와주세요!","example_uz":"Yordam bering!"},
{"korean":"경찰","romanization":"gyeongchal","uzbek":"Politsiya","russian":"Полиция","example_kr":"경찰을 불러주세요","example_uz":"Politsiyani chaqiring"},
{"korean":"사고","romanization":"sago","uzbek":"Baxtsiz hodisa","russian":"Авария","example_kr":"사고가 났어요","example_uz":"Baxtsiz hodisa bo''ldi"},
{"korean":"지진","romanization":"jijin","uzbek":"Zilzila","russian":"Землетрясение","example_kr":"지진이에요! 밖으로 나가세요","example_uz":"Zilzila! Tashqariga chiqing"},
{"korean":"살려주세요","romanization":"sallyeojuseyo","uzbek":"Qutqaring","russian":"Спасите","example_kr":"살려주세요!","example_uz":"Qutqaring!"}
]}'::jsonb),
(u5, 6, 'vocabulary', 'Sog''liq sug''urtasi', 'Медицинское страхование', '건강 보험', 15,
'{"vocabulary":[
{"korean":"건강보험","romanization":"geongang boheom","uzbek":"Sog''liq sug''urtasi","russian":"Мед. страховка","example_kr":"건강보험에 가입하세요","example_uz":"Sog''liq sug''urtasiga yozing"},
{"korean":"진료","romanization":"jillyo","uzbek":"Tibbiy ko''rik","russian":"Мед. осмотр","example_kr":"진료를 받고 싶어요","example_uz":"Tibbiy ko''rik olmoqchiman"},
{"korean":"처방전","romanization":"cheobanggeon","uzbek":"Retsept","russian":"Рецепт","example_kr":"처방전을 받으세요","example_uz":"Retsept oling"},
{"korean":"입원","romanization":"ibwon","uzbek":"Kasalxonaga yotish","russian":"Госпитализация","example_kr":"입원해야 해요","example_uz":"Kasalxonaga yotishim kerak"},
{"korean":"수술","romanization":"susul","uzbek":"Operatsiya","russian":"Операция","example_kr":"수술이 필요해요","example_uz":"Operatsiya kerak"},
{"korean":"퇴원","romanization":"toewon","uzbek":"Kasalxonadan chiqish","russian":"Выписка","example_kr":"내일 퇴원해요","example_uz":"Ertaga kasalxonadan chiqaman"}
]}'::jsonb),
(u5, 7, 'grammar', 'Og''riq bildirish', 'Описание боли', '아픈 곳 말하기', 20,
'{"grammar":{"title_uz":"Og''riq va shikoyat bildirish","title_ru":"Выражение боли и жалоб","explanation_uz":"[Tana a''zosi] + 가/이 + 아파요 = ...im og''riyapti. Masalan: 머리가 아파요 (Boshim og''riyapti). [Belgi] + 이/가 있어요 = ...im bor. Masalan: 열이 있어요 (Isitmam bor). Kasalxonada doktor savollariga shunday javob bering.","explanation_ru":"[Часть тела] + 가/이 + 아파요 = болит... [Симптом] + 이/가 있어요 = есть...","examples":[{"korean":"머리가 아파요","uzbek":"Boshim og''riyapti","russian":"Болит голова"},{"korean":"열이 있어요","uzbek":"Isitmam bor","russian":"Есть температура"},{"korean":"어제부터 기침이 나요","uzbek":"Kechadan beri yo''talim bor","russian":"Кашляю со вчера"}]}}'::jsonb),
(u5, 8, 'grammar', 'Taqiq bildirish', 'Выражение запрета', '금지 표현', 20,
'{"grammar":{"title_uz":"Taqiq: -지 마세요","title_ru":"Запрет: -지 마세요","explanation_uz":"Fe''l + -지 마세요 = ...mang. Masalan: 만지다(tegmoq) → 만지지 마세요 (tegmang). Xavfsizlik belgilarida ko''p uchraydi: 들어가지 마세요 (kirmang), 만지지 마세요 (tegmang). Ish joyidagi ogohlantirishlarni tushunish juda muhim!","explanation_ru":"Глагол + -지 마세요 = не делайте. Часто встречается на знаках безопасности.","examples":[{"korean":"만지지 마세요","uzbek":"Tegmang","russian":"Не трогайте"},{"korean":"들어가지 마세요","uzbek":"Kirmang","russian":"Не входите"},{"korean":"여기에서 담배 피우지 마세요","uzbek":"Bu yerda chekish mumkin emas","russian":"Здесь не курите"}]}}'::jsonb),
(u5, 9, 'grammar', 'Yordam so''rash', 'Просьба о помощи', '도움 요청', 20,
'{"grammar":{"title_uz":"Yordam so''rash iboralari","title_ru":"Фразы для просьбы о помощи","explanation_uz":"Favqulodda holatlarda: 도와주세요! (Yordam bering!), 살려주세요! (Qutqaring!), 119에 전화해 주세요 (119 ga qo''ng''iroq qiling). Kasalxonada: 의사를 불러주세요 (Shifokor chaqiring). -아/어 주세요 = menga ...ing.","explanation_ru":"В экстренных случаях: 도와주세요! 살려주세요! -아/어 주세요 = пожалуйста, сделайте для меня.","examples":[{"korean":"구급차를 불러주세요","uzbek":"Tez yordamni chaqiring","russian":"Вызовите скорую"},{"korean":"경찰을 불러주세요","uzbek":"Politsiya chaqiring","russian":"Вызовите полицию"},{"korean":"통역해 주세요","uzbek":"Tarjima qilib bering","russian":"Переведите, пожалуйста"}]}}'::jsonb),
(u5, 10, 'quiz', 'Salomatlik testi', 'Тест по здоровью', '건강 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"머리가 아파요\" nimani anglatadi?","question_ru":"Что означает \"머리가 아파요\"?","options":["Qo''lim og''riyapti","Boshim og''riyapti","Oyog''im og''riyapti","Ko''zim og''riyapti"],"correct_index":1,"explanation_uz":"머리 = bosh, 아파요 = og''riyapti"},
{"question_uz":"Tez yordam raqami qaysi?","question_ru":"Номер скорой помощи?","options":["112","119","1345","110"],"correct_index":1,"explanation_uz":"119 = o''t o''chirish va tez yordam"},
{"question_uz":"\"약국\" nima?","question_ru":"Что такое \"약국\"?","options":["Kasalxona","Dorixona","Klinika","Laboratoriya"],"correct_index":1,"explanation_uz":"약국 = dorixona"},
{"question_uz":"\"위험\" nima degani?","question_ru":"Что означает \"위험\"?","options":["Xavfsiz","Xavfli","Diqqat","Taqiqlangan"],"correct_index":1,"explanation_uz":"위험 = xavfli"},
{"question_uz":"\"감기에 걸렸어요\" nima?","question_ru":"Что означает \"감기에 걸렸어요\"?","options":["Shamollab qoldim","Boshim og''riyapti","Isitmam bor","Yo''talim bor"],"correct_index":0,"explanation_uz":"감기에 걸렸어요 = shamollab qoldim"}
]}'::jsonb),
(u5, 11, 'quiz', 'Xavfsizlik testi', 'Тест по безопасности', '안전 퀴즈', 25,
'{"quiz":[
{"question_uz":"\"출입 금지\" nima?","question_ru":"Что означает \"출입 금지\"?","options":["Kirish mumkin","Kirish taqiqlangan","Chiqish bu yerda","Ehtiyot bo''ling"],"correct_index":1,"explanation_uz":"출입 = kirish-chiqish, 금지 = taqiqlangan"},
{"question_uz":"\"대피하세요\" nima degani?","question_ru":"Что означает \"대피하세요\"?","options":["Kuting","Evakuatsiya qiling","Ishlang","O''tiring"],"correct_index":1,"explanation_uz":"대피 = evakuatsiya"},
{"question_uz":"\"만지지 마세요\" nima?","question_ru":"Что означает \"만지지 마세요\"?","options":["Kirmang","Tegmang","Chekish mumkin emas","Ovqat yemang"],"correct_index":1,"explanation_uz":"-지 마세요 = ...mang, 만지다 = tegmoq"},
{"question_uz":"\"불이야!\" nima?","question_ru":"Что означает \"불이야!\"?","options":["Suv!","Yordam!","Yong''in!","Zilzila!"],"correct_index":2,"explanation_uz":"불 = olov/yong''in"},
{"question_uz":"Migrant ishchilar yordami uchun qaysi raqamga qo''ng''iroq qilasiz?","question_ru":"По какому номеру звонить для помощи мигрантам?","options":["112","119","1345","1350"],"correct_index":2,"explanation_uz":"1345 = migrant ishchilar uchun ko''p tilli yordam liniyasi"}
]}'::jsonb),
(u5, 12, 'quiz', 'Salomatlik yakuniy test', 'Итоговый тест', '건강 종합 퀴즈', 30,
'{"quiz":[
{"question_uz":"\"구급차를 불러주세요\" nima?","question_ru":"Что означает \"구급차를 불러주세요\"?","options":["Politsiya chaqiring","Tez yordamni chaqiring","Shifokor chaqiring","Tarjimon chaqiring"],"correct_index":1,"explanation_uz":"구급차 = tez yordam mashinasi"},
{"question_uz":"\"건강보험\" nima?","question_ru":"Что такое \"건강보험\"?","options":["Ish sug''urtasi","Sog''liq sug''urtasi","Hayot sug''urtasi","Avtomobil sug''urtasi"],"correct_index":1,"explanation_uz":"건강 = sog''liq, 보험 = sug''urta"},
{"question_uz":"\"처방전\" nima?","question_ru":"Что такое \"처방전\"?","options":["Retsept","Tibbiy ko''rik","Analiz","Sug''urta kartasi"],"correct_index":0,"explanation_uz":"처방전 = shifokor yozgan dori retsepti"},
{"question_uz":"\"통역해 주세요\" nimani anglatadi?","question_ru":"Что означает \"통역해 주세요\"?","options":["Yozing iltimos","Tarjima qilib bering","O''qib bering","Tushuntiring"],"correct_index":1,"explanation_uz":"통역 = og''zaki tarjima, -해 주세요 = qilib bering"},
{"question_uz":"Zilzila bo''lganda nima qilish kerak?","question_ru":"Что делать при землетрясении?","options":["Uyda qoling","Liftga turing","Ochiq joyga chiqing","Ishni davom eting"],"correct_index":2,"explanation_uz":"지진 bo''lganda ochiq joyga chiqish kerak"}
]}'::jsonb);


-- ============ GUIDE CATEGORIES ============
INSERT INTO guide_categories (id, slug, title_uz, title_ru, title_ko, icon, order_index) VALUES
(gc1, 'visa', 'Viza va hujjatlar', 'Виза и документы', '비자 및 서류', 'file-text', 1),
(gc2, 'arrival', 'Kelish', 'Прибытие', '입국', 'plane', 2),
(gc3, 'workplace', 'Ish joyi huquqlari', 'Права на работе', '근로자 권리', 'briefcase', 3),
(gc4, 'housing', 'Uy-joy', 'Жильё', '주거', 'home', 4),
(gc5, 'healthcare', 'Sog''liqni saqlash', 'Здравоохранение', '의료', 'heart-pulse', 5),
(gc6, 'banking', 'Bank xizmatlari', 'Банковские услуги', '은행 서비스', 'landmark', 6),
(gc7, 'emergency', 'Favqulodda holat', 'Экстренные ситуации', '긴급 상황', 'phone', 7),
(gc8, 'return', 'Uyga qaytish', 'Возвращение домой', '귀국', 'undo-2', 8);

-- ============ GUIDE ARTICLES ============
INSERT INTO guide_articles (category_id, slug, title_uz, title_ru, body_uz, body_ru, is_emergency, order_index) VALUES

-- VISA
(gc1, 'e9-visa', 'E-9 ish vizasi jarayoni', 'Процесс получения визы E-9',
'## E-9 ish vizasi (EPS)

E-9 vizasi — Janubiy Koreyada nomalakali ishchilar uchun asosiy ish vizasi. Bu vizani olish uchun quyidagi bosqichlarni bajarishingiz kerak:

### 1-bosqich: EPS-TOPIK imtihoni
O''zbekistonda EPS-TOPIK koreys tili imtihonini topshiring. Imtihon yiliga 1-2 marta o''tkaziladi. Kamida 80 ball to''plashingiz kerak.

### 2-bosqich: Tibbiy ko''rik
Belgilangan kasalxonalarda tibbiy ko''rikdan o''ting. Sil kasalligi, gepatit va boshqa kasalliklar tekshiriladi.

### 3-bosqich: Ish beruvchini kutish
HRD Korea tizimiga ro''yxatdan o''tganingizdan so''ng, koreyalik ish beruvchi sizni tanlashini kuting. Bu jarayon 3 oydan 1 yilgacha davom etishi mumkin.

### 4-bosqich: Shartnoma imzolash
Ish beruvchi tanlangandan so''ng, mehnat shartnomasini o''qib chiqing va imzolang. Shartnomada oylik maosh, ish soatlari, yotoqxona sharoitlari ko''rsatiladi.

### 5-bosqich: Vizaga ariza
O''zbekistondagi Koreya elchixonasiga viza uchun ariza bering. Kerakli hujjatlar: pasport, shartnoma, tibbiy ma''lumotnoma, EPS-TOPIK sertifikati.',

'## Виза E-9 (EPS)

Виза E-9 — основная рабочая виза для неквалифицированных работников в Южной Корее.

### Этап 1: Экзамен EPS-TOPIK
Сдайте экзамен по корейскому языку EPS-TOPIK в Узбекистане. Экзамен проводится 1-2 раза в год. Необходимо набрать минимум 80 баллов.

### Этап 2: Медосмотр
Пройдите медосмотр в назначенных больницах.

### Этап 3: Ожидание работодателя
После регистрации в системе HRD Korea ждите выбора корейским работодателем.

### Этап 4: Подписание контракта
Внимательно прочитайте и подпишите трудовой договор.

### Этап 5: Подача на визу
Подайте документы на визу в посольство Кореи в Узбекистане.', false, 1),

(gc1, 'documents-needed', 'Kerakli hujjatlar ro''yxati', 'Список необходимых документов',
'## Koreyaga borish uchun kerakli hujjatlar

### Asosiy hujjatlar:
- **Pasport** — kamida 6 oy amal qilish muddati qolgan
- **EPS-TOPIK sertifikati** — imtihon natijalari
- **Tibbiy ma''lumotnoma** — belgilangan kasalxonadan
- **Mehnat shartnomasi** — ish beruvchi bilan imzolangan
- **Viza** — E-9 yoki boshqa tegishli viza turi
- **Aviabilet** — borish chiptalari
- **Pasport fotosurati** — 3x4 sm, 6 dona

### Koreyaga kelgandan keyin:
- **Chet ellik ro''yxatga olish** (외국인등록증) — kelganidan 90 kun ichida
- **Bank hisobi ochish** — oylik maosh olish uchun
- **Sog''liq sug''urtasi** — NHIS ga yozilish
- **Telefon raqami** — prepaid SIM karta olish',

'## Необходимые документы для поездки в Корею

### Основные:
- **Паспорт** — действующий минимум 6 месяцев
- **Сертификат EPS-TOPIK**
- **Медицинская справка**
- **Трудовой договор**
- **Виза E-9**
- **Авиабилет**
- **Фото 3x4 — 6 штук**

### После прибытия:
- **Регистрация иностранца** (외국인등록증) — в течение 90 дней
- **Открытие банковского счёта**
- **Медицинская страховка NHIS**
- **Получение SIM-карты**', false, 2),

-- ARRIVAL
(gc2, 'first-steps', 'Koreyaga kelganingizda birinchi qadamlar', 'Первые шаги по прибытии',
'## Koreyaga kelganingizda

### Aeroportda:
1. Immigratsiya nazoratidan o''ting — pasport va viza ko''rsating
2. Yukingizni oling
3. EPS ishchilar uchun — kutib oluvchilar bo''lishi mumkin

### Birinchi hafta:
1. **Yo''nalish bo''yicha ta''lim** — ish beruvchi yoki HRD Korea tomonidan tashkil etiladi (3 kun)
2. **Chet ellik ro''yxatga olish** — yaqin imigratsiya idorasiga boring
3. **Bank hisobi ochish** — pasport va chet ellik kartasi kerak
4. **Telefon** — prepaid SIM karta oling (편의점 da ham sotiladi)
5. **Transport kartasi** — T-money yoki Cashbee kartasini oling

### Muhim eslatma:
Birinchi kelganingizda yotoqxona (기숙사) ish beruvchi tomonidan ta''minlanadi. Ijara haqi oylik maoshdan ushlab qolinishi mumkin — shartnomani tekshiring!',

'## По прибытии в Корею

### В аэропорту:
1. Пройдите иммиграционный контроль
2. Заберите багаж
3. Работники EPS — вас могут встречать

### Первая неделя:
1. **Ориентационное обучение** — 3 дня от работодателя или HRD Korea
2. **Регистрация иностранца** — посетите иммиграционный офис
3. **Открытие счёта** — нужны паспорт и карта иностранца
4. **Телефон** — купите prepaid SIM-карту
5. **Транспортная карта** — T-money или Cashbee', false, 1),

-- WORKPLACE
(gc3, 'worker-rights', 'Ishchi huquqlari va minimal ish haqi', 'Права работников и минимальная зарплата',
'## Koreyada ishchi huquqlari

### Minimal ish haqi (2025)
Minimal soatlik ish haqi: **9,860 von** (taxminan $7.50). Oylik (haftasiga 40 soat): taxminan **2,060,740 von**.

### Ish vaqti
- Standart: haftasiga **40 soat** (kuniga 8 soat)
- Qo''shimcha ish (야근): 50% qo''shimcha to''lov
- Tungi ish (22:00-06:00): 50% qo''shimcha
- Dam olish kunida ish: 50% qo''shimcha

### Sizning huquqlaringiz:
1. **Oylik maosh** o''z vaqtida to''lanishi kerak
2. **Mehnat shartnomasi** o''zbek yoki rus tilida berilishi kerak
3. **Sug''urta** — ish beruvchi sog''liq sug''urtasini ta''minlashi shart
4. **Dam olish** — haftasiga kamida 1 kun
5. **Yillik ta''til** — 1 yildan keyin 15 kun

### Muammo bo''lsa:
- **1350** — Mehnat inspeksiyasi
- **1345** — Ko''p tilli yordam liniyasi
- O''zbekiston elchixonasi: **+82-2-574-6554**',

'## Права работников в Корее

### Минимальная зарплата (2025)
Минимальная почасовая: **9,860 вон** (~$7.50). Месячная (40 часов/нед.): ~**2,060,740 вон**.

### Рабочее время
- Стандарт: **40 часов** в неделю
- Сверхурочные: +50% к оплате
- Ночные (22:00-06:00): +50%
- Выходные: +50%

### Ваши права:
1. Своевременная выплата зарплаты
2. Контракт на понятном языке
3. Медицинская страховка от работодателя
4. Минимум 1 выходной в неделю
5. 15 дней отпуска после 1 года

### При проблемах:
- **1350** — Трудовая инспекция
- **1345** — Многоязычная линия помощи', false, 1),

-- HOUSING
(gc4, 'finding-housing', 'Uy-joy topish', 'Поиск жилья',
'## Koreyada uy-joy topish

### Yotoqxona (기숙사)
Ko''pchilik EPS ishchilar ish beruvchi tomonidan ta''minlangan yotoqxonada yashaydi. Oylik to''lov odatda 200,000-400,000 von. Sharoitlarni shartnomada tekshiring.

### Mustaqil ijara
Agar o''zingiz uy ijaraga olmoqchi bo''lsangiz:
- **원룸 (wonrum)** — 1 xonali kvartira, oylik 300,000-600,000 von
- **보증금 (garov puli)** — odatda 1-5 million von
- **월세 (oylik ijara)** — har oy to''lanadigan summa

### Muhim maslahatlar:
1. Shartnomani DOIM koreys tilini biladigan odam bilan birga o''qing
2. Garov pulini naqd bermang — bank orqali o''tkazing
3. Uy egasining pasportini va uy hujjatlarini tekshiring
4. Uy holatini suratga olib qo''ying (kirishdan oldin)
5. 전세 (jeonse) tizimi — katta garov pul, lekin oylik to''lovsiz',

'## Поиск жилья в Корее

### Общежитие (기숙사)
Большинство работников EPS живут в общежитии от работодателя. Оплата: 200,000-400,000 вон/мес.

### Самостоятельная аренда
- **원룸** — однокомнатная, 300,000-600,000 вон/мес
- **보증금** — залог 1-5 млн вон
- **월세** — ежемесячная оплата

### Важные советы:
1. Читайте договор с переводчиком
2. Залог переводите через банк
3. Проверяйте документы арендодателя
4. Фотографируйте состояние квартиры', false, 1),

-- HEALTHCARE
(gc5, 'health-insurance', 'Sog''liq sug''urtasi (NHI)', 'Медицинское страхование (NHI)',
'## Milliy sog''liq sug''urtasi (NHIS)

### Nima bu?
Koreyada barcha ishchilar Milliy sog''liq sug''urta tizimiga (국민건강보험) qo''shilishi shart. Bu tizim shifokor ko''rigining 70-80% ni qoplaydi.

### Qanday yozilish kerak:
1. Chet ellik ro''yxatga olish kartasini oling
2. NHIS ofisiga boring yoki ish beruvchi orqali ro''yxatdan o''ting
3. Oylik to''lov oylik maoshdan avtomatik ushlab qolinadi

### Nima qoplanadi:
- Shifokor ko''rigi
- Kasalxona yotish
- Dorilar (bir qismi)
- Tibbiy tekshiruvlar

### Dorixona (약국):
- Shifokor retsept (처방전) beradi
- Retsept bilan dorixonaga boring
- Sug''urta dori narxining 30-40% ni qoplaydi

### Muhim:
Agar ish joyida jarohat olsangiz — bu **산재보험** (ish jarohati sug''urtasi) orqali qoplanadi. Ish beruvchiga xabar bering va 산재 ariza to''ldiring!',

'## Национальное медицинское страхование (NHIS)

### Что это?
Все работники в Корее обязаны быть в системе NHIS (국민건강보험). Покрывает 70-80% расходов.

### Как зарегистрироваться:
1. Получите карту иностранца
2. Обратитесь в офис NHIS или через работодателя
3. Оплата автоматически удерживается из зарплаты

### Что покрывает:
- Осмотр врача, госпитализация, лекарства, анализы

### При травме на работе — используйте 산재보험 (страхование производственных травм)!', false, 1),

-- BANKING
(gc6, 'bank-account', 'Bank hisobi ochish', 'Открытие банковского счёта',
'## Koreyada bank hisobi ochish

### Kerakli hujjatlar:
1. Pasport
2. Chet ellik ro''yxatga olish kartasi (외국인등록증)
3. Ish joyi ma''lumotnomasi (ish beruvchidan)
4. Telefon raqami (koreys raqami)

### Tavsiya etilgan banklar:
- **NH Bank (농협)** — EPS ishchilar uchun eng qulay
- **Woori Bank (우리은행)** — ko''p filiallar
- **IBK (기업은행)** — chet elliklar uchun qulay

### Bank hisobi turlari:
- **Oddiy hisob** — oylik maosh olish uchun
- **Jamg''arma hisobi** — pul tejash uchun

### Onlayn banking:
Ko''pchilik banklar mobil ilovaga ega. O''rnatib, pul o''tkazmalarini telefon orqali qilishingiz mumkin.

### Pul o''tkazish (Vatanga):
- Bank orqali: arzon, lekin sekin (2-3 kun)
- Western Union/MoneyGram: tez, lekin qimmatroq
- Maxsus ilovalar (SentBe, Hanpass): eng qulay va arzon',

'## Открытие банковского счёта в Корее

### Необходимые документы:
1. Паспорт
2. Карта иностранца (외국인등록증)
3. Справка с работы
4. Корейский номер телефона

### Рекомендуемые банки:
- **NH Bank** — удобен для EPS
- **Woori Bank** — много отделений
- **IBK** — удобен для иностранцев

### Денежные переводы домой:
- Через банк: дешевле, но 2-3 дня
- Western Union: быстро, но дороже
- Приложения (SentBe, Hanpass): удобно и дёшево', false, 1),

-- EMERGENCY
(gc7, 'emergency-numbers', 'Favqulodda raqamlar', 'Экстренные номера',
'## Favqulodda raqamlar

### Tezkor raqamlar:
- **112** — Politsiya
- **119** — O''t o''chirish va Tez yordam
- **1345** — Chet elliklar uchun ko''p tilli yordam (o''zbek tili ham bor)
- **1350** — Mehnat inspeksiyasi (ish muammolari)
- **1577-0199** — Jinoyatchilikdan himoya markazi

### O''zbekiston elchixonasi:
- **Telefon:** +82-2-574-6554
- **Manzil:** Seoul, Yongsan-gu

### 1345 liniyasi haqida:
Bu liniya 20 dan ortiq tilda xizmat ko''rsatadi. O''zbek tilida ham gaplashishingiz mumkin. Viza masalalari, ish huquqlari, tibbiy yordam — har qanday savol bilan qo''ng''iroq qilishingiz mumkin.

### Favqulodda holatlarda:
1. Xotirjam bo''ling
2. 119 ga qo''ng''iroq qiling
3. Joylashuvingizni ayting (manzil yoki yaqin atrofdagi belgilar)
4. Koreys tilida gap qila olmasangiz, ingliz tilida gapiring yoki 1345 ga qo''ng''iroq qiling',

'## Экстренные номера

### Быстрые номера:
- **112** — Полиция
- **119** — Пожарная/Скорая
- **1345** — Многоязычная помощь (есть узбекский)
- **1350** — Трудовая инспекция
- **1577-0199** — Центр защиты от преступлений

### Посольство Узбекистана:
- **Тел:** +82-2-574-6554
- **Адрес:** Сеул, Ёнсан-гу

### Линия 1345:
Обслуживает на 20+ языках, включая узбекский. Звоните по любым вопросам.', true, 1),

-- RETURN
(gc8, 'return-process', 'Uyga qaytish jarayoni', 'Процесс возвращения домой',
'## Uyga qaytish

### Shartnoma tugaganda:
1. Ish beruvchiga 30 kun oldin xabar bering
2. Yig''ib qolgan ta''til kunlarini ishlating yoki kompensatsiya oling
3. **Qaytish sug''urtasi** (출국만기보험) pulini oling — bu 3+ yil ishlagan ishchilarga beriladi

### Kerakli ishlar:
- Bank hisobini yoping yoki davom ettiring
- Telefon shartnomasini bekor qiling
- Ijaradan chiqish va garov pulini qaytarib oling
- Soliq qaytarilmasini tekshiring

### Aeroportda:
- Reysdan 3 soat oldin boring
- Pasport va chiptallarni tayyorlang

### Qayta kelish:
EPS tizimi bo''yicha 4 yil 10 oy ishlagandan so''ng 6 oy dam olish kerak. Keyin qayta ariza berishingiz mumkin (Sodiq ishchi sifatida).',

'## Возвращение домой

### По окончании контракта:
1. Уведомите работодателя за 30 дней
2. Используйте накопленный отпуск
3. Получите страховку возвращения (출국만기보험)

### Необходимые действия:
- Закройте банковский счёт
- Отмените телефонный контракт
- Выезд из жилья, возврат залога
- Проверьте налоговый возврат

### Повторный въезд:
После 4 лет 10 месяцев — 6 месяцев перерыв, затем повторная заявка.', false, 1);


-- ============ CHECKLIST TEMPLATES ============
INSERT INTO checklist_templates (id, goal, title_uz, title_ru, items) VALUES
(ct1, 'eps_topik', 'EPS ishchi hujjatlari', 'Документы работника EPS',
'[
{"id":"c1","text_uz":"Pasport (6+ oy amal muddati)","text_ru":"Паспорт (действующий 6+ мес.)"},
{"id":"c2","text_uz":"EPS-TOPIK sertifikati","text_ru":"Сертификат EPS-TOPIK"},
{"id":"c3","text_uz":"Tibbiy ko''rik ma''lumotnomasi","text_ru":"Медицинская справка"},
{"id":"c4","text_uz":"Mehnat shartnomasi (imzolangan)","text_ru":"Трудовой договор (подписанный)"},
{"id":"c5","text_uz":"E-9 vizasi","text_ru":"Виза E-9"},
{"id":"c6","text_uz":"Aviabilet","text_ru":"Авиабилет"},
{"id":"c7","text_uz":"Pasport fotosuratlari (3x4, 6 dona)","text_ru":"Фото на паспорт (3x4, 6 шт.)"},
{"id":"c8","text_uz":"Pul (kamida 500,000 von naqd)","text_ru":"Деньги (минимум 500,000 вон наличными)"},
{"id":"c9","text_uz":"Ish beruvchi ma''lumotlari (manzil, telefon)","text_ru":"Данные работодателя (адрес, телефон)"},
{"id":"c10","text_uz":"Elchixona aloqa ma''lumotlari","text_ru":"Контакты посольства"},
{"id":"c11","text_uz":"Sug''urta hujjatlari","text_ru":"Страховые документы"},
{"id":"c12","text_uz":"Nusxa hujjatlar (pasport, shartnoma)","text_ru":"Копии документов"}
]'::jsonb),

(ct2, 'university', 'Talaba hujjatlari', 'Документы студента',
'[
{"id":"s1","text_uz":"Pasport (6+ oy amal muddati)","text_ru":"Паспорт (действующий 6+ мес.)"},
{"id":"s2","text_uz":"Universitet qabul xati","text_ru":"Письмо о зачислении"},
{"id":"s3","text_uz":"Moliyaviy kafolat (bank ko''chirmasi)","text_ru":"Финансовые гарантии (выписка из банка)"},
{"id":"s4","text_uz":"D-2 yoki D-4 vizasi","text_ru":"Виза D-2 или D-4"},
{"id":"s5","text_uz":"Diplom va baholar ro''yxati (apostil)","text_ru":"Диплом и транскрипт (апостиль)"},
{"id":"s6","text_uz":"TOPIK sertifikati (agar bor bo''lsa)","text_ru":"Сертификат TOPIK (если есть)"},
{"id":"s7","text_uz":"Aviabilet","text_ru":"Авиабилет"},
{"id":"s8","text_uz":"Yotoqxona bron qilish","text_ru":"Бронирование общежития"},
{"id":"s9","text_uz":"Sug''urta","text_ru":"Страховка"},
{"id":"s10","text_uz":"Pasport fotosuratlari","text_ru":"Фото на паспорт"}
]'::jsonb),

(ct3, 'business', 'Sayyoh/Biznes hujjatlari', 'Документы туриста/бизнеса',
'[
{"id":"t1","text_uz":"Pasport (6+ oy amal muddati)","text_ru":"Паспорт (действующий 6+ мес.)"},
{"id":"t2","text_uz":"Mehmonxona bron","text_ru":"Бронирование отеля"},
{"id":"t3","text_uz":"Qaytish chiptalari","text_ru":"Обратный билет"},
{"id":"t4","text_uz":"Sayohat sug''urtasi","text_ru":"Туристическая страховка"},
{"id":"t5","text_uz":"Yetarli mablag'' isboti","text_ru":"Подтверждение финансов"},
{"id":"t6","text_uz":"Biznes taklifnomasi (agar kerak)","text_ru":"Деловое приглашение (если нужно)"},
{"id":"t7","text_uz":"Viza (agar kerak bo''lsa)","text_ru":"Виза (если требуется)"},
{"id":"t8","text_uz":"Marshut rejasi","text_ru":"План маршрута"}
]'::jsonb);

-- ============ MOCK TEST ============
INSERT INTO mock_tests (id, title_uz, title_ru, section, time_limit_secs, questions) VALUES
(mt1, 'EPS-TOPIK sinov test - O''qish', 'Пробный тест EPS-TOPIK — Чтение', 'reading', 1500,
'[
{"question_uz":"\"안전모를 착용하세요\" — bu belgi nima degani?","question_ru":"Что означает знак \"안전모를 착용하세요\"?","options":["Qo''lqop kiying","Kaska kiying","Niqob taqing","Ko''zoynak taqing"],"correct_index":1,"explanation_uz":"안전모 = kaska, 착용 = kiyish"},
{"question_uz":"\"출입금지\" yozuvi qayerda bo''ladi?","question_ru":"Где размещается надпись \"출입금지\"?","options":["Oshxona eshigida","Kirish taqiqlangan joyda","Chiqish eshigida","Dam olish xonasida"],"correct_index":1,"explanation_uz":"출입 = kirish-chiqish, 금지 = taqiqlangan"},
{"question_uz":"Ish beruvchi oylik maoshni kechiktirsa nima qilasiz?","question_ru":"Что делать, если работодатель задерживает зарплату?","options":["Kutaman","1350 ga qo''ng''iroq qilaman","Ishdan ketaman","Hech narsa"],"correct_index":1,"explanation_uz":"1350 = mehnat inspeksiyasi"},
{"question_uz":"\"근로계약서\" nima?","question_ru":"Что такое \"근로계약서\"?","options":["Pasport","Mehnat shartnomasi","Sug''urta kartasi","Bank hisobi"],"correct_index":1,"explanation_uz":"근로계약서 = mehnat shartnomasi"},
{"question_uz":"EPS ishchining standart ish haftasi necha soat?","question_ru":"Сколько часов стандартная рабочая неделя?","options":["35 soat","40 soat","45 soat","48 soat"],"correct_index":1,"explanation_uz":"Qonun bo''yicha haftasiga 40 soat"},
{"question_uz":"\"야근 수당\" nima?","question_ru":"Что такое \"야근 수당\"?","options":["Asosiy maosh","Qo''shimcha ish haqi","Ta''til puli","Transport puli"],"correct_index":1,"explanation_uz":"야근 = qo''shimcha ish, 수당 = to''lov"},
{"question_uz":"Koreyada tez yordam raqami qaysi?","question_ru":"Номер скорой помощи в Корее?","options":["911","119","112","1345"],"correct_index":1,"explanation_uz":"119 = o''t o''chirish + tez yordam"},
{"question_uz":"\"보험증을 가져오세요\" — shifokor nima so''rayapti?","question_ru":"Что просит врач: \"보험증을 가져오세요\"?","options":["Pasportni olib keling","Sug''urta kartasini olib keling","Pulni olib keling","Retseptni olib keling"],"correct_index":1,"explanation_uz":"보험증 = sug''urta kartasi"},
{"question_uz":"\"미끄러움 주의\" belgisi nima?","question_ru":"Что означает знак \"미끄러움 주의\"?","options":["Yong''in xavfi","Sirpanish xavfi","Baland kuchlanish","Og''ir yuk"],"correct_index":1,"explanation_uz":"미끄러움 = sirpanish, 주의 = diqqat"},
{"question_uz":"\"퇴근\" nima degani?","question_ru":"Что означает \"퇴근\"?","options":["Ishga kelish","Ishdan ketish","Ta''tilga chiqish","Ish boshlash"],"correct_index":1,"explanation_uz":"퇴근 = ishdan ketish (ish vaqti tugashi)"},
{"question_uz":"\"소화기\" qayerda bo''lishi kerak?","question_ru":"Где должен быть \"소화기\"?","options":["Oshxonada","Har bir qavatda","Faqat ofisda","Faqat zavodda"],"correct_index":1,"explanation_uz":"소화기 = o''t o''chirish apparati, har qavat va xonada bo''lishi kerak"},
{"question_uz":"\"감기에 걸렸어요\" — bu holatda nima qilasiz?","question_ru":"\"감기에 걸렸어요\" — что делать?","options":["Ishga boraman","Dam olaman va dori ichaman","Tez yordamni chaqiraman","Hech narsa"],"correct_index":1,"explanation_uz":"감기 = shamollash, dori ichib dam olish kerak"},
{"question_uz":"\"최저임금\" nima?","question_ru":"Что такое \"최저임금\"?","options":["Eng yuqori maosh","Eng kam ish haqi","O''rtacha maosh","Bonus"],"correct_index":1,"explanation_uz":"최저 = eng kam, 임금 = ish haqi"},
{"question_uz":"Chet ellik ro''yxatga olish kartasini necha kunda olish kerak?","question_ru":"В какой срок нужно получить карту иностранца?","options":["30 kun","60 kun","90 kun","180 kun"],"correct_index":2,"explanation_uz":"Koreyaga kelganidan 90 kun ichida"},
{"question_uz":"\"교통카드를 충전하세요\" nima degani?","question_ru":"Что означает \"교통카드를 충전하세요\"?","options":["Transport kartasini oling","Transport kartasini to''ldiring","Transport kartasini qaytaring","Transport kartasini ko''rsating"],"correct_index":1,"explanation_uz":"충전 = to''ldirish (zaryadlash)"},
{"question_uz":"\"비상구\" belgisining rangi qanday?","question_ru":"Какого цвета знак \"비상구\"?","options":["Qizil","Yashil","Sariq","Ko''k"],"correct_index":1,"explanation_uz":"Favqulodda chiqish belgisi yashil rangda"},
{"question_uz":"Ish joyida jarohat olganda qaysi sug''urta ishlaydi?","question_ru":"Какая страховка при травме на работе?","options":["건강보험","산재보험","자동차보험","여행보험"],"correct_index":1,"explanation_uz":"산재보험 = ish jarohati sug''urtasi"},
{"question_uz":"\"월급날\" nima?","question_ru":"Что такое \"월급날\"?","options":["Ish kuni","Maosh kuni","Ta''til kuni","Dam olish kuni"],"correct_index":1,"explanation_uz":"월급 = oylik maosh, 날 = kun"},
{"question_uz":"\"이 약을 하루에 세 번 드세요\" — shifokor nima deyapti?","question_ru":"Что говорит врач: \"이 약을 하루에 세 번 드세요\"?","options":["Bu dorini kuniga 1 marta iching","Bu dorini kuniga 2 marta iching","Bu dorini kuniga 3 marta iching","Bu dorini kechqurun iching"],"correct_index":2,"explanation_uz":"하루에 = kuniga, 세 번 = 3 marta, 드세요 = iching"},
{"question_uz":"\"사장님께 보고하세요\" nima degani?","question_ru":"Что означает \"사장님께 보고하세요\"?","options":["Direktorga xabar bering","Direktorni kuting","Direktorga qo''ng''iroq qiling","Direktordan so''rang"],"correct_index":0,"explanation_uz":"보고하세요 = xabar bering/hisobot bering"}
]'::jsonb);

END $$;
