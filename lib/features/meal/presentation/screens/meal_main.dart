import 'package:final_year_project/features/meal/data/meal_data.dart';
import 'package:final_year_project/features/profile/data/database/local_database.dart';
import 'package:final_year_project/cores/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class MealMain extends StatefulWidget {
  const MealMain({super.key});

  @override
  State<MealMain> createState() => _MealMainState();
}

class _MealMainState extends State<MealMain> with SingleTickerProviderStateMixin {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final LocalDatabase _localDb = LocalDatabase();
  
  String _selectedCategory = MealData.categories[0];
  int _selectedDay = 1;
  Map<String, bool> _mealStatus = {};
  
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadMealStatus();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadMealStatus() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final status = await _localDb.getDayMealStatus(
        userId: user.uid,
        category: _selectedCategory,
        day: _selectedDay,
      );
      setState(() {
        _mealStatus = status;
      });
    } catch (e) {
      print('Error loading meal status: $e');
    }
  }

  Future<void> _toggleMealStatus(String mealType) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final currentStatus = _mealStatus[mealType.toLowerCase()] ?? false;
    final newStatus = !currentStatus;

    try {
      await _localDb.markMealCompleted(
        userId: user.uid,
        category: _selectedCategory,
        day: _selectedDay,
        mealType: mealType,
        isCompleted: newStatus,
      );

      setState(() {
        _mealStatus[mealType.toLowerCase()] = newStatus;
      });
    } catch (e) {
      print('Error updating meal status: $e');
    }
  }

  String _getCurrentMotivation() {
    final random = Random();
    return MealData.dietMotivations[random.nextInt(MealData.dietMotivations.length)];
  }

  List<String> _getMealTypes() => ['breakfast', 'lunch', 'dinner'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
          children: [
            // App Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Meal Plan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                ],
              ),
            ),

            // Motivation Banner
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: AppGradients.orange,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.emoji_events, color: Colors.white, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _getCurrentMotivation(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Category Selection
            Container(
              height: 50,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: MealData.categories.length,
                itemBuilder: (context, index) {
                  final category = MealData.categories[index];
                  final isSelected = _selectedCategory == category;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                        _selectedDay = 1;
                      });
                      _loadMealStatus();
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.accent : Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: isSelected ? AppColors.accent : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Day Selector
            Container(
              height: 50,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 7,
                itemBuilder: (context, index) {
                  final day = index + 1;
                  final isSelected = _selectedDay == day;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDay = day;
                      });
                      _loadMealStatus();
                    },
                    child: Container(
                      width: 50,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.deepOrange.shade400 : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? Colors.deepOrange.shade400 : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Day $day',
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Meal Tabs
            TabBar(
              controller: _tabController,
              labelColor: Colors.deepOrange.shade400,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.deepOrange.shade400,
              tabs: const [
                Tab(text: 'Breakfast'),
                Tab(text: 'Lunch'),
                Tab(text: 'Dinner'),
              ],
            ),

            // Meal Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: _getMealTypes().map((mealType) {
                  return _buildMealContent(mealType);
                }).toList(),
              ),
            ),
          ],
        ),
    );
  }

  Widget _buildMealContent(String mealType) {
    final meal = MealData.getMeal(_selectedCategory, _selectedDay, mealType);
    final isCompleted = _mealStatus[mealType.toLowerCase()] ?? false;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    mealType.toUpperCase(),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange.shade400,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => _toggleMealStatus(mealType),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? Colors.green.shade400
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: isCompleted ? Colors.white : Colors.grey.shade600,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isCompleted ? 'Completed' : 'Mark Complete',
                          style: TextStyle(
                            color: isCompleted ? Colors.white : Colors.grey.shade600,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 29),

            // Meal Details
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.restaurant_menu, color: Colors.deepOrange.shade400, size: 24),
                      const SizedBox(width: 12),
                      const Text(
                        'Meal Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    meal,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 29),

            // Nutrition Tips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb, color: Colors.amber.shade700, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _getNutritionTip(mealType),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.blue.shade900,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getNutritionTip(String mealType) {
    switch (mealType.toLowerCase()) {
      case 'breakfast':
        return 'Start your day with a nutritious breakfast to fuel your metabolism!';
      case 'lunch':
        return 'A balanced lunch provides sustained energy for the rest of your day.';
      case 'dinner':
        return 'Keep dinner light and early for better digestion and sleep quality.';
      default:
        return 'Stay consistent with your meal plan for best results!';
    }
  }
}

