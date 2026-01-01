class MealData {
  static const List<String> dietMotivations = [
    "🍽️ Fuel your body with the right nutrients to achieve your goals!",
    "💪 Consistency is key - every meal counts towards your fitness journey!",
    "🥗 Eat well, feel well! Your body deserves the best nutrition.",
    "🌟 Small changes in your diet lead to big transformations!",
    "⚡ Proper nutrition is 70% of your fitness success!",
  ];

  static const Map<String, Map<int, Map<String, String>>> mealPlans = {
    'Weight Loss': {
      1: {
        'breakfast': 'Daliya (porridge) + apple slices',
        'lunch': 'Grilled chicken tikka + cucumber salad',
        'dinner': 'Moong daal + chapati (whole wheat)',
      },
      2: {
        'breakfast': 'Boiled eggs + green tea',
        'lunch': 'Fish curry (light oil) + brown rice',
        'dinner': 'Chicken yakhni soup + salad',
      },
      3: {
        'breakfast': 'Yogurt + chia seeds + papaya',
        'lunch': 'Vegetable curry + chapati',
        'dinner': 'Lentil soup + salad',
      },
      4: {
        'breakfast': 'Smoothie (banana + skim milk)',
        'lunch': 'Grilled chicken breast + mixed sabzi',
        'dinner': 'Fish tikka + salad',
      },
      5: {
        'breakfast': 'Omelet (egg whites + spinach)',
        'lunch': 'Moong daal + chapati',
        'dinner': 'Chicken stew + brown rice',
      },
      6: {
        'breakfast': 'Oats + honey + walnuts',
        'lunch': 'Grilled fish + salad',
        'dinner': 'Vegetable soup + chapati',
      },
      7: {
        'breakfast': 'Boiled corn + green tea',
        'lunch': 'Chicken curry (low oil) + chapati',
        'dinner': 'Lentil curry + cucumber salad',
      },
    },
    'Weight Gain': {
      1: {
        'breakfast': 'Paratha + omelet + lassi',
        'lunch': 'Chicken biryani + raita',
        'dinner': 'Mutton karahi + chapati',
      },
      2: {
        'breakfast': 'Halwa + milk + boiled eggs',
        'lunch': 'Beef qeema + naan',
        'dinner': 'Chicken pulao + yogurt',
      },
      3: {
        'breakfast': 'Omelet + paratha + chai',
        'lunch': 'Chicken curry + rice',
        'dinner': 'Beef stew + chapati',
      },
      4: {
        'breakfast': 'Protein smoothie (banana + peanut butter + milk)',
        'lunch': 'Mutton curry + naan',
        'dinner': 'Chicken biryani + salad',
      },
      5: {
        'breakfast': 'Paratha + fried eggs + chai',
        'lunch': 'Beef kebab + rice',
        'dinner': 'Fish curry + chapati',
      },
      6: {
        'breakfast': 'Halwa puri + lassi',
        'lunch': 'Chicken karahi + naan',
        'dinner': 'Beef pulao + yogurt',
      },
      7: {
        'breakfast': 'Omelet + paratha + milkshake',
        'lunch': 'Mutton stew + rice',
        'dinner': 'Chicken curry + chapati',
      },
    },
    'General Fitness': {
      1: {
        'breakfast': 'Chana chaat + boiled egg + tea',
        'lunch': 'Chicken curry + chapati + salad',
        'dinner': 'Grilled fish + mixed sabzi',
      },
      2: {
        'breakfast': 'Yogurt + honey + fruit',
        'lunch': 'Vegetable pulao + raita',
        'dinner': 'Chicken stew + brown rice',
      },
      3: {
        'breakfast': 'Oatmeal + nuts + dates',
        'lunch': 'Chicken wrap + salad',
        'dinner': 'Fish curry + chapati',
      },
      4: {
        'breakfast': 'Smoothie bowl (banana + yogurt + nuts)',
        'lunch': 'Lentil curry + chapati',
        'dinner': 'Chicken stir fry + veggies',
      },
      5: {
        'breakfast': 'Omelet + toast + tea',
        'lunch': 'Vegetable curry + rice',
        'dinner': 'Grilled chicken + roasted veggies',
      },
      6: {
        'breakfast': 'Yogurt + granola + fruit',
        'lunch': 'Chicken pulao + salad',
        'dinner': 'Fish tikka + chapati',
      },
      7: {
        'breakfast': 'Chana chaat + boiled egg',
        'lunch': 'Chicken curry + chapati',
        'dinner': 'Vegetable soup + grilled chicken',
      },
    },
  };

  static const List<String> categories = ['Weight Loss', 'Weight Gain', 'General Fitness'];

  static String getMeal(String category, int day, String mealType) {
    return mealPlans[category]?[day]?[mealType.toLowerCase()] ?? 'No meal available';
  }

  static Map<String, String> getDayMeals(String category, int day) {
    return mealPlans[category]?[day] ?? {};
  }
}

