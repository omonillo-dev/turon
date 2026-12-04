import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import 'glass_card.dart';

class TimeSpentChartWidget extends StatefulWidget {
  final UserStats stats;

  const TimeSpentChartWidget({
    super.key,
    required this.stats,
  });

  @override
  State<TimeSpentChartWidget> createState() => _TimeSpentChartWidgetState();
}

class _TimeSpentChartWidgetState extends State<TimeSpentChartWidget> {
  String selectedPeriod = 'Ushbu oy';

  @override
  Widget build(BuildContext context) {
    final theoryData = widget.stats.weeklyTheoryData;
    final practiceData = widget.stats.weeklyPracticeData;

    return GlassCard(
      borderRadius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row with Title and Dropdown Filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Vaqt Sarfi',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textWhite,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedPeriod,
                    dropdownColor: AppColors.surfaceLight,
                    icon: const Icon(
                      CupertinoIcons.chevron_down,
                      color: AppColors.textGrey,
                      size: 16,
                    ),
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    isDense: true,
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedPeriod = newValue;
                        });
                      }
                    },
                    items: <String>['Ushbu oy', 'Shu hafta', 'Shu yil']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Custom Bar Chart Visual representation
          SizedBox(
            height: 140,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(theoryData.length, (index) {
                final theoryHeight = (theoryData[index] / 100) * 120;
                final practiceHeight = (practiceData[index] / 100) * 120;

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Pink / Magenta bar (Theory)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      width: 7,
                      height: theoryHeight,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEC4899),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 4),
                    // Cyan bar (Practice)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      width: 7,
                      height: practiceHeight,
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 18),

          // Legend Row
          Row(
            children: [
              _buildLegendItem(const Color(0xFFEC4899), 'Nazariya & Lug\'at'),
              const SizedBox(width: 20),
              _buildLegendItem(const Color(0xFF38BDF8), 'Video & Amaliyot'),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white10),
          const SizedBox(height: 12),

          // Summary Stats Row (420h Total, 180h Practice, 240h Theory)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatColumn('${widget.stats.totalHours}soat', 'Jami Vaqt'),
              _buildStatColumn(
                  '${widget.stats.practiceHours}soat', 'Amaliyot'),
              _buildStatColumn(
                  '${widget.stats.theoryHours}soat', 'Nazariya'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textWhite,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
