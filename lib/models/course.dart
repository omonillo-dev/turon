import 'package:material_ui/material_ui.dart';

enum Profession {
  healthcare, // Tibbiyot & Hamshiralik
  it, // IT & Dasturlash
  business, // Biznes & Boshqaruv
  hospitality, // Mehmonxona & Servis
  engineering, // Muhandislik & Sanoat
  all,
}

enum Country {
  germany, // 🇩🇪 Germaniya
  usa, // 🇺🇸 AQSh / Buyuk Britaniya
  japan, // 🇯🇵 Yaponiya
  korea, // 🇰🇷 Janubiy Koreya
  france, // 🇫🇷 Fransiya
  all,
}

class LessonModule {
  final String id;
  final String title;
  final String duration;
  final bool isCompleted;
  final bool isInProgress;
  final String videoUrl;
  final String summaryText;

  const LessonModule({
    required this.id,
    required this.title,
    required this.duration,
    this.isCompleted = false,
    this.isInProgress = false,
    required this.videoUrl,
    required this.summaryText,
  });
}

class CourseModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final Profession profession;
  final Country country;
  final String countryFlag;
  final String targetLanguage;
  final int totalLessons;
  final int completedLessons;
  final double progress; // 0.0 to 1.0
  final List<Color> gradientColors;
  final String iconEmoji;
  final String categoryTag;
  final List<LessonModule> modules;

  const CourseModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.profession,
    required this.country,
    required this.countryFlag,
    required this.targetLanguage,
    required this.totalLessons,
    required this.completedLessons,
    required this.progress,
    required this.gradientColors,
    required this.iconEmoji,
    required this.categoryTag,
    required this.modules,
  });
}

class UserStats {
  final int streakDays;
  final int totalHours;
  final int theoryHours;
  final int practiceHours;
  final List<double> weeklyTheoryData;
  final List<double> weeklyPracticeData;

  const UserStats({
    required this.streakDays,
    required this.totalHours,
    required this.theoryHours,
    required this.practiceHours,
    required this.weeklyTheoryData,
    required this.weeklyPracticeData,
  });
}
