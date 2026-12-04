import 'package:material_ui/material_ui.dart';
import '../models/course.dart';

class MockData {
  static const UserStats sampleStats = UserStats(
    streakDays: 192,
    totalHours: 420,
    theoryHours: 240,
    practiceHours: 180,
    weeklyTheoryData: [45, 60, 30, 80, 50, 75, 90, 40, 65, 85, 55, 70],
    weeklyPracticeData: [30, 40, 55, 45, 70, 50, 60, 80, 45, 60, 75, 50],
  );

  static final List<CourseModel> sampleCourses = [
    CourseModel(
      id: 'c1',
      title: 'Tibbiyot Nemis Tili (Pflege Deutsch B2)',
      subtitle: 'Tibbiy Atamalar & Hamshiralik Muloqoti',
      description:
          'Germaniya shifoxonalarida hamshira va shifokorlar uchun zarur bo\'lgan B2 darajadagi nemis tili, bemorlar bilan muloqot va hujjatlashtirish.',
      profession: Profession.healthcare,
      country: Country.germany,
      countryFlag: '🇩🇪',
      targetLanguage: 'Deutsch B2',
      totalLessons: 16,
      completedLessons: 6,
      progress: 0.38,
      gradientColors: const [
        Color(0xFFFF7E5F),
        Color(0xFFFEB47B),
      ],
      iconEmoji: '🩺',
      categoryTag: 'Tibbiyot & Pflege',
      modules: const [
        LessonModule(
          id: 'm1',
          title: '1. Bemor bilan birinchi muloqot va anamnez olish',
          duration: '12 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video1',
          summaryText:
              'Ushbu darsda Germaniya klinikasida bemor kelganda uni qanday kutib olish, kasallik tarixi (Anamnese) to\'g\'risida nemis tilida savol berish o\'rgatiladi.',
        ),
        LessonModule(
          id: 'm2',
          title: '2. Tibbiy hujjatlar va Pflegedokumentation',
          duration: '18 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video2',
          summaryText:
              'Kunlik Pflegedokumentation jurnalini to\'ldirish, bemor kun tartibi va hayotiy ko\'rsatkichlarini nemis atamalarida yozib borish.',
        ),
        LessonModule(
          id: 'm3',
          title: '3. Shifokor bilan muloqot & Übergabe jarayoni',
          duration: '15 min',
          isInProgress: true,
          videoUrl: 'https://sample.com/video3',
          summaryText:
              'Navbatchilikni topshirish (Übergabe) va shifokor ko\'rsatmalarini aniq tushunib, nemis tilida hisobot berish.',
        ),
        LessonModule(
          id: 'm4',
          title: '4. Favqulodda holatlar (Notfall) va Dori-darmonlar',
          duration: '22 min',
          videoUrl: 'https://sample.com/video4',
          summaryText:
              'Favqulodda vaziyatlarda tezkor nemischa iboralar, dorilar nomlanishi va dozani tushuntirish.',
        ),
        LessonModule(
          id: 'm5',
          title: '5. Jarrohlik bo\'limi va Reanimatsiya atamalari',
          duration: '20 min',
          videoUrl: 'https://sample.com/video5',
          summaryText:
              'Operatsiya xonasidagi va post-operatsion parvarish nemis tili leksikasi.',
        ),
      ],
    ),
    CourseModel(
      id: 'c2',
      title: 'IT & Software English (USA Tech Standard)',
      subtitle: 'Software Architecture & Agile Communication',
      description:
          'AQSh va Yevropa IT kompaniyalari uchun Tech English: Daily Standup, Code Review, System Design taqdimoti va Slack muloqoti.',
      profession: Profession.it,
      country: Country.usa,
      countryFlag: '🇺🇸',
      targetLanguage: 'English C1',
      totalLessons: 12,
      completedLessons: 4,
      progress: 0.33,
      gradientColors: const [
        Color(0xFF4E65FF),
        Color(0xFF92EFFD),
      ],
      iconEmoji: '💻',
      categoryTag: 'IT & Engineering',
      modules: const [
        LessonModule(
          id: 'm2_1',
          title: '1. Master the Tech Daily Standup & Sprint Planning',
          duration: '10 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video2_1',
          summaryText:
              'Learn idiomatic phrases for explaining blockers, task progress, and sprint commitments in Silicon Valley style.',
        ),
        LessonModule(
          id: 'm2_2',
          title: '2. Professional Code Review & Pull Request Dialogue',
          duration: '14 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video2_2',
          summaryText:
              'How to write respectful, constructive PR feedback and defend architectural choices in English.',
        ),
        LessonModule(
          id: 'm2_3',
          title: '3. Pitching System Architecture & Tech Specs',
          duration: '25 min',
          isInProgress: true,
          videoUrl: 'https://sample.com/video2_3',
          summaryText:
              'Presenting high-level designs, microservices, scalability tradeoffs, and API specifications confidently.',
        ),
        LessonModule(
          id: 'm2_4',
          title: '4. Behavioral Interview & Salary Negotiation in Tech',
          duration: '20 min',
          videoUrl: 'https://sample.com/video2_4',
          summaryText:
              'Cracking STAR-method behavioral questions for Senior Engineer & Lead roles in US tech companies.',
        ),
      ],
    ),
    CourseModel(
      id: 'c3',
      title: 'Kompaniya va Biznes Yapon Tili (Keigo & Tokutei Ginou)',
      subtitle: 'Biznes Odob-axloqi & Ishchi Vizasi Yapon Tili',
      description:
          'Yaponiya korxonalarida ishlash uchun rasmiy biznes yapon tili (Keigo), elektron xatlar yozish va Tokutei Ginou imtihoniga tayyorgarlik.',
      profession: Profession.business,
      country: Country.japan,
      countryFlag: '🇯🇵',
      targetLanguage: 'N3 - N2 Business',
      totalLessons: 18,
      completedLessons: 9,
      progress: 0.50,
      gradientColors: const [
        Color(0xFFFF512F),
        Color(0xFFDD2476),
      ],
      iconEmoji: '💼',
      categoryTag: 'Biznes & Ish',
      modules: const [
        LessonModule(
          id: 'm3_1',
          title: '1. Sonkeigo va Kenjougo: Hurmat va Kamtarinlik shakllari',
          duration: '16 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video3_1',
          summaryText:
              'Yapon biznesida boshliq va mijozlar bilan muloqotda Sonkeigo hamda Kenjougo fe\'l shakllaridan to\'g\'ri foydalanish.',
        ),
        LessonModule(
          id: 'm3_2',
          title: '2. Yapon Biznes Vizitka (Meishi) va Mijozlarni Kutib Olish',
          duration: '11 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video3_2',
          summaryText:
              'Vizitka berish va olish etikasi, uchrashuv zallarida o\'tirish tartibi (Kamiza/Shimoza).',
        ),
      ],
    ),
    CourseModel(
      id: 'c4',
      title: 'Koreya Mehmonxona & Servis Koreys Tili',
      subtitle: 'Hotel & Hospitality Korean (TOPIK 4+)',
      description:
          'Seul va Seju mehmonxonalarida mehmonlarga xizmat ko\'rsatish, bron qilish, muammolarni hal qilish va rasmiy koreys tili.',
      profession: Profession.hospitality,
      country: Country.korea,
      countryFlag: '🇰🇷',
      targetLanguage: 'Korean TOPIK 4',
      totalLessons: 14,
      completedLessons: 2,
      progress: 0.14,
      gradientColors: const [
        Color(0xFF00B09B),
        Color(0xFF96C93D),
      ],
      iconEmoji: '🏨',
      categoryTag: 'Servis & Tourism',
      modules: const [
        LessonModule(
          id: 'm4_1',
          title: '1. Checking-in & Guest Welcome Rituals in Korean',
          duration: '15 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video4_1',
          summaryText:
              'Mehmonlarni oliy darajada kutib olish va jadvallarni koreys tilida tushuntirish.',
        ),
      ],
    ),
    CourseModel(
      id: 'c5',
      title: 'Fransuz Oshpazlik & Restoran San\'ati',
      subtitle: 'Culinary Terms & Restaurant French in Paris',
      description:
          'Parij restoranlari va shirinlik sexlarida ishlaydigan oshpazlar hamda barmenlar uchun maxsus fransuz tili va oshpazlik terminologiyasi.',
      profession: Profession.hospitality,
      country: Country.france,
      countryFlag: '🇫🇷',
      targetLanguage: 'Français B1',
      totalLessons: 10,
      completedLessons: 1,
      progress: 0.10,
      gradientColors: const [
        Color(0xFF8E2DE2),
        Color(0xFF4A00E0),
      ],
      iconEmoji: '🧑‍🍳',
      categoryTag: 'Culinary Art',
      modules: const [
        LessonModule(
          id: 'm5_1',
          title: '1. Cuisine Terminology & Kitchen Brigade Hierarchy',
          duration: '14 min',
          isCompleted: true,
          videoUrl: 'https://sample.com/video5_1',
          summaryText:
              'Fransuz oshxonasidagi barcha retsept va pichoq ishlov berish terminlari.',
        ),
      ],
    ),
  ];
}
