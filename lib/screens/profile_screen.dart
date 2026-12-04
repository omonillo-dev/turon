import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Profession currentProfession = Profession.healthcare;
  Country currentCountry = Country.germany;
  int dailyGoalMinutes = 30;

  final Map<Profession, String> professionLabels = {
    Profession.healthcare: '🩺 Tibbiyot & Hamshiralik (Pflege)',
    Profession.it: '💻 IT & Dasturlash (Software Eng)',
    Profession.business: '💼 Biznes & Boshqaruv (Keigo/Business)',
    Profession.hospitality: '🏨 Mehmonxona & Servis (Hospitality)',
    Profession.engineering: '🏗️ Muhandislik & Sanoat (Engineering)',
  };

  final Map<Country, String> countryLabels = {
    Country.germany: '🇩🇪 Germaniya (Deutsch B1-C1)',
    Country.usa: '🇺🇸 AQSh / B. Britaniya (English)',
    Country.japan: '🇯🇵 Yaponiya (Yapon tili N3-N2)',
    Country.korea: '🇰🇷 Janubiy Koreya (Korean TOPIK)',
    Country.france: '🇫🇷 Fransiya (Fransuz tili)',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                'Foydalanuvchi Profili',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textWhite,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 20),

              // User Info Card
              GlassCard(
                borderRadius: 28,
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primaryPurple,
                            AppColors.primaryPink,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryPurple.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('👨‍⚕️', style: TextStyle(fontSize: 32)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Sardorbek Rahimov',
                            style: TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Nemis tili hamshiralik kursi talabasi',
                            style: TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        CupertinoIcons.pencil,
                        color: AppColors.primaryPurple,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Target Settings Header
              const Text(
                'Maqsadli Yo\'nalish va Mamlakat',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(height: 14),

              // Profession Selector Card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sizning Kasbingiz:',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<Profession>(
                          value: currentProfession,
                          isExpanded: true,
                          dropdownColor: AppColors.surfaceLight,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                currentProfession = val;
                              });
                            }
                          },
                          items: professionLabels.entries.map((entry) {
                            return DropdownMenuItem<Profession>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Country Selector Card
              GlassCard(
                borderRadius: 20,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Maqsadli Davlat:',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<Country>(
                          value: currentCountry,
                          isExpanded: true,
                          dropdownColor: AppColors.surfaceLight,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                currentCountry = val;
                              });
                            }
                          },
                          items: countryLabels.entries.map((entry) {
                            return DropdownMenuItem<Country>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Settings List Items
              _buildSettingTile(
                CupertinoIcons.arrow_down_square,
                'Oflayn Video Darslar',
                '3.4 GB',
              ),
              _buildSettingTile(
                CupertinoIcons.bell,
                'Kunlik Eslatmalar',
                'Har kuni 20:00',
              ),
              _buildSettingTile(
                CupertinoIcons.star,
                'Sertifikatlarni Yuklab Olish',
                '2 ta',
              ),
              _buildSettingTile(
                CupertinoIcons.question_circle,
                'Yordam va Qo\'llab-quvvatlash',
                '',
              ),

              const SizedBox(height: 100), // Space for floating nav bar
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String trailingText) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryPurple, size: 20),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              trailingText,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
            const SizedBox(width: 6),
            const Icon(
              CupertinoIcons.chevron_right,
              color: AppColors.textMuted,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
