class BMICalculator {
  /// Calculate BMI from weight (kg) and height (feet and inches)
  /// Returns BMI value rounded to 1 decimal place
  static double calculateBMI(double weight, int heightFeet, int heightInches) {
    if (weight <= 0 || heightFeet == 0 && heightInches == 0) {
      return 0.0;
    }

    // Convert feet and inches to centimeters
    double totalHeightInches = (heightFeet * 12).toDouble() + heightInches;
    double heightInCm = totalHeightInches * 2.54;

    // BMI formula: weight (kg) / (height (m))^2
    double heightInMeters = heightInCm / 100;
    double bmi = weight / (heightInMeters * heightInMeters);

    return double.parse(bmi.toStringAsFixed(1));
  }

  /// Get BMI category
  static String getBMICategory(double bmi) {
    if (bmi == 0) return 'Not calculated';
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal Weight';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  /// Get BMI category color
  static String getBMICategoryColor(double bmi) {
    if (bmi == 0) return '#CCCCCC';
    if (bmi < 18.5) return '#FF6B6B'; // Red for underweight
    if (bmi < 25) return '#51CF66'; // Green for normal
    if (bmi < 30) return '#FFD43B'; // Yellow for overweight
    return '#FF8C42'; // Orange for obese
  }

  /// Get detailed BMI information
  static String getBMIInfo() {
    return '''
BMI (Body Mass Index) is a measure of body fat based on height and weight.

**BMI Categories:**
• Underweight: BMI < 18.5
  Low BMI indicates insufficient body weight relative to height, which may require nutritional improvement.
  
• Normal Weight: BMI 18.5 - 24.9
  This is the healthy weight range.
  
• Overweight: BMI 25 - 29.9
  Slightly above healthy weight range.
  
• Obese: BMI ≥ 30
  Significantly above healthy weight range.

**Calculation:**
BMI = Weight (kg) / Height (m)²

**Low BMI (Underweight):**
A BMI below 18.5 indicates underweight status. This may be associated with:
- Nutritional deficiencies
- Weakened immune system
- Reduced bone density
- Hormonal imbalances

To improve low BMI:
1. Increase caloric intake with nutrient-dense foods
2. Eat frequent, smaller meals
3. Include protein-rich foods
4. Add healthy fats (nuts, seeds, avocados)
5. Consider consulting a nutritionist
6. Regular exercise to build muscle mass

Note: BMI is a screening tool and does not directly measure body fat. Consult healthcare professionals for personalized advice.
    ''';
  }
}
