import 'package:final_year_project/features/home/presentation/screens/steps_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:final_year_project/features/home/data/data_sources/health_data_source.dart';

class HomeHealthActivity extends StatefulWidget {
  const HomeHealthActivity({super.key});

  @override
  State<HomeHealthActivity> createState() => _HomeHealthActivityState();
}

class _HomeHealthActivityState extends State<HomeHealthActivity> {
  final HealthDataSource _healthDataSource = HealthDataSource();
  
  int _steps = 0;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadHealthData();
  }

  Future<void> _loadHealthData() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final hasPermissions = await _healthDataSource.hasPermissions();
      if (!hasPermissions) {
        await _healthDataSource.requestPermissions();
      }

      final healthData = await _healthDataSource.getTodayHealthData();
      
      setState(() {
        _steps = healthData['steps'] ?? 0;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading health data: $e');
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    
    return Positioned(
      top: height * 0.18,
      left: 0,
      right: 0,
      bottom: MediaQuery.of(context).padding.bottom + 16,
      child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      const Text('Error loading health data'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadHealthData,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadHealthData,
                  child: StepsCard(
                    steps: _steps,
                  ),
                
                    ),
                  );
    //             ),
    // );
  }

}

class ActivityGridCard extends StatelessWidget {
  final String iconPath;
  final String activityName;
  final String value;
  final String timestamp;
  final Color timestampColor;
  final String unit;
  final List<Color> gradientColors;
  final bool isLarge;

  const ActivityGridCard({
    super.key,
    required this.iconPath,
    required this.activityName,
    required this.value,
    required this.timestamp,
    required this.timestampColor,
    required this.unit,
    required this.gradientColors,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    final double iconSize = isLarge ? 48 : 32;
    final double titleSize = isLarge ? 20 : 16;
    final double valueSize = isLarge ? 42 : 32;
    final EdgeInsetsGeometry padding = EdgeInsets.all(isLarge ? 24 : 20);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gradientColors[0].withValues(alpha: isLarge ? 0.16 : 0.1),
            gradientColors[1].withValues(alpha: isLarge ? 0.12 : 0.05),
          ],
        ),
        color: Colors.white,
        borderRadius: BorderRadius.circular(isLarge ? 20 : 24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Icon and name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(isLarge ? 16 : 12),
                  decoration: BoxDecoration(
                    color: timestampColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset(
                    iconPath,
                    width: iconSize,
                    height: iconSize,
                  ),
                ),
                SizedBox(height: isLarge ? 16 : 12),
                Text(
                  activityName,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            
            // Value and unit
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Flexible(
                      child: Text(
                        value,
                        style: GoogleFonts.courierPrime(
                          fontSize: valueSize,
                          fontWeight: FontWeight.bold,
                          color: timestampColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        unit,
                        style: TextStyle(
                          fontSize: isLarge ? 16 : 14,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: timestampColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    timestamp,
                    style: TextStyle(
                      fontSize: 12,
                      color: timestampColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
