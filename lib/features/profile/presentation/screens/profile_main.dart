import 'package:final_year_project/features/login/presentation/bloc/google_auth_bloc.dart';
import 'package:final_year_project/features/profile/data/database/local_database.dart';
import 'package:final_year_project/cores/bmi_calculator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_year_project/cores/theme.dart';

class ProfileMain extends StatefulWidget {
  const ProfileMain({super.key});

  @override
  State<ProfileMain> createState() => _ProfileMainState();
}

class _ProfileMainState extends State<ProfileMain> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final LocalDatabase _localDb = LocalDatabase();
  
  User? _currentUser;
  String _username = '';
  String _profileImageUrl = '';
  double _weight = 0.0;
  int _heightFeet = 0;
  int _heightInches = 0;
  double _bmi = 0.0;
  bool _isLoading = true;
  
  // Weekly schedule exercises
  final List<String> _workoutCategories = [
    'Belly Fit',
    'leg & lower body',
    'Arms & Upper body',
    'Chest & Back',
    'Neck & Chin',
    'cardio/Full body',
  ];
  
  Map<String, bool> _scheduleStatus = {};
  DateTime? _weekStartDate;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() => _isLoading = true);
    
    try {
      _currentUser = _auth.currentUser;
      if (_currentUser == null) {
        // No signed-in user — ensure loading state cleared and stop further processing
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // Get username and profile image from Firebase Auth
      if (!mounted) return;
      setState(() {
        _username = _currentUser!.displayName ?? 'User';
        _profileImageUrl = _currentUser!.photoURL ?? '';
      });

      // Load user profile data from local database
      final profileData = await _localDb.getUserProfile(_currentUser!.uid);
      if (profileData != null) {
        setState(() {
          _weight = (profileData['weight'] ?? 0.0).toDouble();
          _heightFeet = profileData['height_feet'] ?? 0;
          _heightInches = profileData['height_inches'] ?? 0;
          _bmi = (profileData['bmi'] ?? 0.0).toDouble();
        });
      } else {
        // Ensure a profile row exists so updates work correctly per-user
        try {
          await _localDb.saveUserProfile(userId: _currentUser!.uid);
        } catch (e) {
          print('Error saving user profile: $e');
        }
      }

      // Load schedule data
      await _loadScheduleData();
    } catch (e) {
      print('Error loading user data: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _loadScheduleData() async {
    if (_currentUser == null) return;

    try {
      // Get current week start date from database
      DateTime? weekStart = await _localDb.getCurrentWeekStartDate(_currentUser!.uid);
      
      // Check if we need to reset (new week or all completed)
      if (weekStart != null) {
        // Load all statuses
        final statuses = await _localDb.getScheduleStatus(_currentUser!.uid, weekStart);
        final allDone = _workoutCategories.every((cat) => statuses[cat] == true);

        if (_isNewWeek(weekStart) || allDone) {
          // Reset schedule for new week
          await _resetSchedule();
        } else {
          setState(() {
            _weekStartDate = weekStart;
            _scheduleStatus = statuses;
          });
        }
      } else {
        // Initialize schedule
        await _resetSchedule();
      }
    } catch (e) {
      print('Error loading schedule: $e');
      await _resetSchedule();
    }
  }

  bool _isNewWeek(DateTime weekStart) {
    final now = DateTime.now();
    final weekEnd = weekStart.add(const Duration(days: 7));
    return now.isAfter(weekEnd);
  }

  Future<void> _resetSchedule() async {
    if (_currentUser == null) return;

    final newWeekStart = DateTime.now();
    
    // Delete old schedule if exists
    if (_weekStartDate != null) {
      await _localDb.deleteScheduleForWeek(_currentUser!.uid, _weekStartDate!);
    }

    if (!mounted) return;
    setState(() {
      _weekStartDate = newWeekStart;
      _scheduleStatus = {
        for (var category in _workoutCategories) category: false,
      };
    });

    // Save all exercises as not completed
    for (var category in _workoutCategories) {
      await _localDb.saveScheduleStatus(
        userId: _currentUser!.uid,
        weekStartDate: newWeekStart,
        exerciseCategory: category,
        isCompleted: false,
      );
    }
  }

  Future<void> _updateScheduleStatus(String category, bool value) async {
    if (!mounted || _currentUser == null || _weekStartDate == null) return;

    setState(() {
      _scheduleStatus[category] = value;
    });

    await _localDb.saveScheduleStatus(
      userId: _currentUser!.uid,
      weekStartDate: _weekStartDate!,
      exerciseCategory: category,
      isCompleted: value,
    );

    // Check if all exercises are completed
    final allCompleted = _workoutCategories.every(
      (cat) => _scheduleStatus[cat] == true,
    );

    if (allCompleted) {
      // Show completion message and reset
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🎉 Great job! You completed all exercises for this week!'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      
      // Reset schedule after a short delay
      Future.delayed(const Duration(seconds: 1), () {
        _resetSchedule();
      });
    }
  }

  Future<void> _updateWeight() async {
    if (_currentUser == null) return;

    final controller = TextEditingController(text: _weight > 0 ? _weight.toString() : '');
    
    final result = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Weight'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Weight (kg)',
            hintText: 'Enter your weight',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final weight = double.tryParse(controller.text);
              if (weight != null && weight > 0) {
                Navigator.pop(context, weight);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() => _weight = result);
      await _localDb.updateUserWeight(_currentUser!.uid, result);
      
      // Calculate and save BMI
      _calculateAndSaveBMI();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Weight updated successfully!')),
        );
      }
    }
  }

  Future<void> _updateHeight() async {
    if (_currentUser == null) return;

    final feetController = TextEditingController(
      text: _heightFeet > 0 ? _heightFeet.toString() : '',
    );
    final inchesController = TextEditingController(
      text: _heightInches > 0 ? _heightInches.toString() : '',
    );

    final result = await showDialog<Map<String, int>>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Height'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: feetController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Feet',
                hintText: 'e.g., 5',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: inchesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Inches',
                hintText: 'e.g., 10',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final feet = int.tryParse(feetController.text);
              final inches = int.tryParse(inchesController.text);
              if (feet != null && feet >= 0 && inches != null && inches >= 0 && inches < 12) {
                Navigator.pop(context, {'feet': feet, 'inches': inches});
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() {
        _heightFeet = result['feet']!;
        _heightInches = result['inches']!;
      });
      await _localDb.updateUserHeight(
        _currentUser!.uid,
        _heightFeet,
        _heightInches,
      );
      
      // Calculate and save BMI
      _calculateAndSaveBMI();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Height updated successfully!')),
        );
      }
    }
  }

  void _calculateAndSaveBMI() async {
    if (_currentUser == null || _weight <= 0 || (_heightFeet == 0 && _heightInches == 0)) {
      return;
    }

    final calculatedBMI = BMICalculator.calculateBMI(_weight, _heightFeet, _heightInches);
    setState(() => _bmi = calculatedBMI);
    
    await _localDb.updateUserBMI(_currentUser!.uid, calculatedBMI);
  }

  void _showBMIInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('BMI Information'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_bmi > 0)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _bmi < 18.5
                          ? Color(0xFFFF6B6B).withOpacity(0.1)
                          : _bmi < 25
                              ? Color(0xFF51CF66).withOpacity(0.1)
                              : _bmi < 30
                                  ? Color(0xFFFFD43B).withOpacity(0.1)
                                  : Color(0xFFFF8C42).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _bmi < 18.5
                            ? Color(0xFFFF6B6B)
                            : _bmi < 25
                                ? Color(0xFF51CF66)
                                : _bmi < 30
                                    ? Color(0xFFFFD43B)
                                    : Color(0xFFFF8C42),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Your BMI: ${_bmi.toStringAsFixed(1)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Category: ${BMICalculator.getBMICategory(_bmi)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              const Text(
                'BMI (Body Mass Index) Calculation:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              const Text(
                'BMI = Weight (kg) / Height (m)²\n\n'
                'The formula uses your weight in kilograms divided by your height in meters squared.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 16),
              const Text(
                'BMI Categories:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              const Text(
                '• Underweight: < 18.5\n'
                '• Normal Weight: 18.5 - 24.9\n'
                '• Overweight: 25 - 29.9\n'
                '• Obese: ≥ 30',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 16),
              const Text(
                'Low BMI (Underweight) - What it Means:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              const Text(
                'A BMI below 18.5 indicates insufficient body weight. This may be associated with:\n\n'
                '• Nutritional deficiencies\n'
                '• Weakened immune system\n'
                '• Reduced bone density\n'
                '• Hormonal imbalances\n\n'
                'To improve low BMI:\n'
                '1. Increase caloric intake with nutrient-dense foods\n'
                '2. Eat frequent, smaller meals\n'
                '3. Include protein-rich foods\n'
                '4. Add healthy fats (nuts, seeds, avocados)\n'
                '5. Regular exercise to build muscle mass\n'
                '6. Consult a nutritionist for personalized advice',
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      context.read<AuthBloc>().add(SignOutWithGoogleEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LogoutSuccessState) {
          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
        } else if (state is LogoutFailureState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Logout failed: ${state.errorMessage}')),
          );
        }
      },
      child: Scaffold(
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // Profile Header with Username and Profile Pic
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                          decoration: BoxDecoration(
                             gradient: LinearGradient(
                colors: AppGradients.blue,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Profile Picture
                              CircleAvatar(
                                radius: 50,
                                backgroundColor: AppGradients.blue[0].withOpacity(0.15),
                                backgroundImage: _profileImageUrl.isNotEmpty
                                    ? NetworkImage(_profileImageUrl)
                                    : null,
                                child: _profileImageUrl.isEmpty
                                    ? Icon(Icons.person, size: 50, color: AppGradients.blue[1])
                                    : null,
                              ),
                              const SizedBox(height: 16),
                              // Username
                              Text(
                                _username,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Logout Button
                              ElevatedButton.icon(
                                onPressed: _handleLogout,
                                icon: const Icon(Icons.logout),
                                label: const Text('Logout'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepOrangeAccent,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // User Information Section
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                             gradient: LinearGradient(
                colors: AppGradients.blue,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'User Information',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white
                                ),
                              ),
                              const SizedBox(height: 20),
                              // Weight
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Weight:',
                                    style: TextStyle(fontSize: 16,color: Colors.white),
                                    
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        _weight > 0 ? '${_weight.toStringAsFixed(1)} kg' : 'Not set',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        onPressed: _updateWeight,
                                        icon: const Icon(Icons.edit),
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Divider(),
                              // Height
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Height:',
                                    style: TextStyle(fontSize: 16,color: Colors.white),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        _heightFeet > 0 || _heightInches > 0
                                            ? '$_heightFeet\' $_heightInches"'
                                            : 'Not set',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        onPressed: _updateHeight,
                                        icon: const Icon(Icons.edit),
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Divider(),
                              // BMI
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        const Text(
                                          'BMI:',
                                          style: TextStyle(fontSize: 16, color: Colors.white),
                                        ),
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          onTap: _showBMIInfo,
                                          child: MouseRegion(
                                            cursor: SystemMouseCursors.click,
                                            child: Icon(
                                              Icons.info_outline,
                                              size: 20,
                                              color: Colors.blueAccent.shade100,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: _bmi == 0
                                          ? Colors.grey.withOpacity(0.3)
                                          : _bmi < 18.5
                                              ? Color(0xFFFF6B6B).withOpacity(0.2)
                                              : _bmi < 25
                                                  ? Color(0xFF51CF66).withOpacity(0.2)
                                                  : _bmi < 30
                                                      ? Color(0xFFFFD43B).withOpacity(0.2)
                                                      : Color(0xFFFF8C42).withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: _bmi == 0
                                            ? Colors.grey
                                            : _bmi < 18.5
                                                ? Color(0xFFFF6B6B)
                                                : _bmi < 25
                                                    ? Color(0xFF51CF66)
                                                    : _bmi < 30
                                                        ? Color(0xFFFFD43B)
                                                        : Color(0xFFFF8C42),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          _bmi > 0 ? _bmi.toStringAsFixed(1) : 'N/A',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: _bmi == 0
                                                ? Colors.grey
                                                : _bmi < 18.5
                                                    ? Color(0xFFFF6B6B)
                                                    : _bmi < 25
                                                        ? Color(0xFF51CF66)
                                                        : _bmi < 30
                                                            ? Color(0xFFFFD43B)
                                                            : Color(0xFFFF8C42),
                                          ),
                                        ),
                                        if (_bmi > 0)
                                          Text(
                                            BMICalculator.getBMICategory(_bmi),
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: _bmi < 18.5
                                                  ? Color(0xFFFF6B6B)
                                                  : _bmi < 25
                                                      ? Color(0xFF51CF66)
                                                      : _bmi < 30
                                                          ? Color(0xFFFFD43B)
                                                          : Color(0xFFFF8C42),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Weekly Schedule Section
                        Padding(
                          padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 24),
                          child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                             gradient: LinearGradient(
                colors: AppGradients.blue,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Weekly Schedule',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white
                                    ),
                                  ),
                                  if (_weekStartDate != null)
                                    GestureDetector(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text('Week Information',style: TextStyle(color: Colors.white),),
                                            content: Text('"Week of ${_weekStartDate!.day}/${_weekStartDate!.month}" indicates the start date for this week. Tasks shown below are for the 7-day period starting from this date.'),
                                            actions: [
                                              TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
                                            ],
                                          ),
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Text(
                                            'Week of ${_weekStartDate!.day}/${_weekStartDate!.month}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Icon(Icons.info_outline, size: 16, color: Colors.grey.shade500),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              ..._workoutCategories.map((category) {
                                final isCompleted = _scheduleStatus[category] ?? false;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isCompleted
                                      ? Colors.green.shade50
                                            : Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isCompleted
                                            ? AppColors.success
                                            : Colors.grey.shade300,
                                        width: 2,
                                      ),
                                    ),
                                    child: CheckboxListTile(
                                      title: Text(
                                        category,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          decoration: isCompleted
                                              ? TextDecoration.lineThrough
                                              : null,
                                          color: isCompleted
                                              ? AppColors.success.withOpacity(0.9)
                                              : Colors.black,
                                        ),
                                      ),
                                      value: isCompleted,
                                      onChanged: (value) {
                                        _updateScheduleStatus(
                                          category,
                                          value ?? false,
                                        );
                                      },
                                      activeColor: AppColors.success,
                                      checkColor: Colors.white,
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
