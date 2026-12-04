import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import '../data/mock_data.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class CoursesScreen extends StatefulWidget {
  final Function(CourseModel) onSelectCourse;

  const CoursesScreen({super.key, required this.onSelectCourse});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  String searchQuery = '';
  Profession selectedProfession = Profession.all;
  Country selectedCountry = Country.all;

  @override
  Widget build(BuildContext context) {
    final filteredCourses = MockData.sampleCourses.where((course) {
      final matchesSearch =
          course.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          course.description.toLowerCase().contains(searchQuery.toLowerCase());

      final matchesProfession =
          selectedProfession == Profession.all ||
          course.profession == selectedProfession;

      final matchesCountry =
          selectedCountry == Country.all || course.country == selectedCountry;

      return matchesSearch && matchesProfession && matchesCountry;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // iOS Physics
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: "Darsliklar" + iOS Action Icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Darsliklar',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textWhite,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: const Icon(
                          CupertinoIcons.slider_horizontal_3,
                          color: AppColors.textWhite,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: const Icon(
                          CupertinoIcons.search,
                          color: AppColors.textWhite,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Search TextField with iOS styling
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: TextField(
                  style: const TextStyle(color: AppColors.textWhite),
                  onChanged: (val) {
                    setState(() {
                      searchQuery = val;
                    });
                  },
                  decoration: const InputDecoration(
                    icon: Icon(
                      CupertinoIcons.search,
                      color: AppColors.textGrey,
                      size: 20,
                    ),
                    hintText: 'Kasb, til yoki davlat bo\'yicha qidiruv...',
                    hintStyle: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Profession Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: [
                    _buildProfessionChip('Barchasi', Profession.all),
                    _buildProfessionChip('🩺 Tibbiyot', Profession.healthcare),
                    _buildProfessionChip('💻 IT & Dasturlash', Profession.it),
                    _buildProfessionChip('💼 Biznes', Profession.business),
                    _buildProfessionChip('🏨 Servis', Profession.hospitality),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Country Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: [
                    _buildCountryChip('🌐 Barcha davlatlar', Country.all),
                    _buildCountryChip('🇩🇪 Germaniya', Country.germany),
                    _buildCountryChip('🇺🇸 AQSh', Country.usa),
                    _buildCountryChip('🇯🇵 Yaponiya', Country.japan),
                    _buildCountryChip('🇰🇷 J. Koreya', Country.korea),
                    _buildCountryChip('🇫🇷 Fransiya', Country.france),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Promotional Premium Banner
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4C1D95), Color(0xFF7C3AED)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Barcha Kasbiy Kurslarga Kirish!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Xalqaro sertifikatlar va AI Konspekt imkoniyati',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.purple.shade900,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                            ),
                            child: const Text(
                              'Azo bo\'lish',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text('🏆', style: TextStyle(fontSize: 52)),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Section Title
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tavsiya Etilgan Kurslar (${filteredCourses.length})',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Course List with Rich Gradient Cards
              if (filteredCourses.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Text(
                      'Mos keluvchi kurs topilmadi',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredCourses.length,
                  itemBuilder: (context, index) {
                    final course = filteredCourses[index];
                    return CourseCardGradient(
                      course: course,
                      onTap: () => widget.onSelectCourse(course),
                    );
                  },
                ),

              const SizedBox(height: 100), // Space for floating nav bar
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfessionChip(String label, Profession profession) {
    final isSelected = selectedProfession == profession;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedProfession = profession;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryPurple : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryPurple
                : Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textGrey,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildCountryChip(String label, Country country) {
    final isSelected = selectedCountry == country;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCountry = country;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryPink.withValues(alpha: 0.25)
              : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryPink
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primaryPink : AppColors.textMuted,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
