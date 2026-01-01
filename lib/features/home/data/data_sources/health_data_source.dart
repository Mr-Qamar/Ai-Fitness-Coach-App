import 'dart:io';
import 'package:health/health.dart';
import 'package:permission_handler/permission_handler.dart';

class HealthDataSource {
  final Health _health = Health();

  // Initialize health plugin
  Future<void> initialize() async {
    _health.configure();
    if (Platform.isAndroid) {
      await _health.getHealthConnectSdkStatus();
    }
  }

  // Request permissions for health data
  Future<bool> requestPermissions() async {
    // Request activity recognition permission for steps
    final activityStatus = await Permission.activityRecognition.request();
    
    // Request location permission for workouts
    if (Platform.isAndroid) {
      await Permission.location.request();
    }
    
    // Request health data permissions
    final types = [
      HealthDataType.STEPS,
      HealthDataType.ACTIVE_ENERGY_BURNED,
      HealthDataType.HEART_RATE,
      HealthDataType.WORKOUT,
    ];

    final permissions = types
        .map((type) => HealthDataAccess.READ_WRITE)
        .toList();

    bool? hasPermissions = await _health.hasPermissions(types, permissions: permissions);
    
    // Always request to ensure we have permissions
    hasPermissions = false;
    
    bool authorized = false;
    if (!hasPermissions) {
      try {
        authorized = await _health.requestAuthorization(types, permissions: permissions);
        
        // Request access to read historic data
        await _health.requestHealthDataHistoryAuthorization();
        
        // Request access in background
        await _health.requestHealthDataInBackgroundAuthorization();
      } catch (e) {
        print('Error requesting permissions: $e');
        return false;
      }
    }
    
    return activityStatus.isGranted && authorized;
  }

  // Check if permissions are granted
  Future<bool> hasPermissions() async {
    final types = [
      HealthDataType.STEPS,
      HealthDataType.ACTIVE_ENERGY_BURNED,
      HealthDataType.HEART_RATE,
    ];
    
    final permissions = types
        .map((type) => HealthDataAccess.READ_WRITE)
        .toList();
    
    final hasHealthPermissions = await _health.hasPermissions(types, permissions: permissions);
    final activityStatus = await Permission.activityRecognition.status;
    
    return hasHealthPermissions == true && activityStatus.isGranted;
  }

  // Get today's steps
  Future<int> getTodaySteps() async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      // Check permissions first
      bool? stepsPermission = await _health.hasPermissions([HealthDataType.STEPS]);
      if (stepsPermission != true) {
        stepsPermission = await _health.requestAuthorization([HealthDataType.STEPS]);
      }

      if (stepsPermission == true) {
        final steps = await _health.getTotalStepsInInterval(today, now);
        return steps ?? 0;
      }

      return 0;
    } catch (e) {
      print('Error fetching steps: $e');
      return 0;
    }
  }

  // Get today's calories burned
  Future<double> getTodayCalories() async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final calories = await _health.getHealthDataFromTypes(
        types: [HealthDataType.ACTIVE_ENERGY_BURNED],
        startTime: today,
        endTime: now,
      );

      double totalCalories = 0.0;
      for (var data in calories) {
        if (data.value is NumericHealthValue) {
          totalCalories += (data.value as NumericHealthValue).numericValue;
        }
      }

      return totalCalories;
    } catch (e) {
      print('Error fetching calories: $e');
      return 0.0;
    }
  }

  // Calculate heart points (Google Fit heart points)
  // Heart points are calculated based on moderate to vigorous activity
  // 1 heart point = 1 minute of moderate activity or 2 minutes of light activity
  Future<int> getTodayHeartPoints() async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      // Get workout data for heart points calculation
      final workouts = await _health.getHealthDataFromTypes(
        types: [HealthDataType.WORKOUT],
        startTime: today,
        endTime: now,
      );

      int heartPoints = 0;
      
      for (var workout in workouts) {
        if (workout.value is WorkoutHealthValue) {
          final workoutValue = workout.value as WorkoutHealthValue;
          final duration = workout.dateTo.difference(workout.dateFrom).inMinutes;
          
          // Calculate heart points based on workout type and intensity
          // Moderate intensity: 1 point per minute
          // Vigorous intensity: 2 points per minute
          final activityType = workoutValue.workoutActivityType;
          
          // Calculate heart points based on activity type
          // Running and high intensity activities: 2 points per minute (vigorous)
          // Walking and other activities: 1 point per minute (moderate)
          if (activityType == HealthWorkoutActivityType.RUNNING ||
              activityType == HealthWorkoutActivityType.HIGH_INTENSITY_INTERVAL_TRAINING) {
            heartPoints += (duration * 2).round(); // Vigorous
          } else {
            // Default moderate intensity (1 point per minute)
            heartPoints += duration;
          }
        }
      }

      // Also calculate from steps (rough estimate: 100 steps = 1 heart point)
      final steps = await getTodaySteps();
      heartPoints += (steps / 100).round();

      return heartPoints;
    } catch (e) {
      print('Error calculating heart points: $e');
      // Fallback: estimate from steps
      final steps = await getTodaySteps();
      return (steps / 100).round();
    }
  }

  // Get all health data for today
  Future<Map<String, dynamic>> getTodayHealthData() async {
    await initialize();
    
    final hasPerms = await hasPermissions();
    if (!hasPerms) {
      await requestPermissions();
    }

    final steps = await getTodaySteps();
    final calories = await getTodayCalories();
    final heartPoints = await getTodayHeartPoints();

    return {
      'steps': steps,
      'calories': calories.round(),
      'heartPoints': heartPoints,
    };
  }
}
