import 'package:flutter/material.dart';
import 'package:final_year_project/cores/theme.dart';

class StepsCard extends StatelessWidget{
  final int steps;
  final double? caloriesOverride;
  final double? heartPointsOverride;

  const StepsCard({super.key, required this.steps , this.caloriesOverride, this.heartPointsOverride});

  // Constants for simple estimation formulas
  // average step length in meters (adult average ~0.78m)
 static const double _stepLengthMeters = 0.67;      // tuned for 5.98 km in 8900 steps
static const double _kcalPerKm = 281.0;            // tuned for 1680 kcal in 5.98 km
static const double _heartPointsPerKm = 24.4;      // tuned for 146 heart points in 5.98 km
static const double _avgSpeedMetersPerSec = 1.25;  // for time tracking

  double _distanceKm(int steps) => (steps * _stepLengthMeters) / 1000.0;
  double _caloriesFromKm(double km) => km * _kcalPerKm;
  double _heartPointsFromKm(double km) => km * _heartPointsPerKm;

  String _formatDuration(Duration d) {
    if (d.inHours > 0) {
      return '${d.inHours}h ${d.inMinutes.remainder(60)}m';
    } else if (d.inMinutes > 0) {
      return '${d.inMinutes}m ${d.inSeconds.remainder(60)}s';
    } else {
      return '${d.inSeconds}s';
    }
  }

  @override
  Widget build(BuildContext context) {

      final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
    final double distanceKm = _distanceKm(steps);
    final double calories = caloriesOverride ?? _caloriesFromKm(distanceKm);
    final double heartPoints = heartPointsOverride ?? _heartPointsFromKm(distanceKm);

    return Container(
      child: Stack(children: [
        // Main Steps Tile
        Positioned(
          left: 24,
          right: 24,
          top: height * 0.04,
          height: height * 0.34,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppGradients.blue,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(25)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  // Left info
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Text('Steps', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 8),
                        Text(
                          steps.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '${distanceKm.toStringAsFixed(2)} km',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                                  ),
                                ),
                                const SizedBox(width: 8),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Est. time: ${_formatDuration(Duration(seconds: (distanceKm * 1000 / _avgSpeedMetersPerSec).round()))}',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
      
                  // Right illustration (placeholder image)
                  SizedBox(
                    width: width * 0.4,
                    child: Image.asset('assets/walking_icon.png', fit: BoxFit.contain,),
                  ),
                ],
              ),
            ),
          ),
        ),
      
        // Small stat cards under the main tile (calories & heart points)
        Positioned(
          left: 24,
          right: 24,
          top: height * 0.40,
          height: height * 0.16,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: AppGradients.orange, begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Calories', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 8),
                      Text('${calories.toStringAsFixed(0)} cal', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                      const SizedBox(height: 6),
                      Text('${distanceKm.toStringAsFixed(2)} km', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(left: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: AppGradients.purple, begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Heart Points', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          
                          Text('${heartPoints.toStringAsFixed(0)} pts /', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                          Padding(
                            padding: const EdgeInsets.only(top:  8.0),
                            child: Text('150 pts', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 6),
                      Text('${distanceKm.toStringAsFixed(2)} km', style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],),
    );
  
  }
}