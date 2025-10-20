import 'package:flutter/cupertino.dart';
import 'package:yummy_assignment/screens/cuisine_selection_screen.dart';

class AppConstants {
  static const double padding = 20.0;
  static const double borderRadius = 18.0;
  static const double primaryIconSize = 40.0;

  ///Asset Constants
  static const String businessVibeIcon = 'assets/icons/business_vibe_icon.png';
  static const String chillVibeIcon = 'assets/icons/chill_vibe_icon.png';
  static const String fineDiningVibeIcon =
      'assets/icons/fine_dining_vibe_icon.png';
  static const String romanticVibeIcon = 'assets/icons/romantic_vibe_icon.png';
  static const String trendyVibeIcon = 'assets/icons/trendy_vibe_icon.png';
  static const String vegetarianIcon = 'assets/icons/vegetarian_icon.png';
  static const String veganIcon = 'assets/icons/vegan_icon.png';
  static const String halalIcon = 'assets/icons/halal_icon.png';
  static const String pescatarianIcon = 'assets/icons/pescatarian_icon.png';
  static const String ketoIcon = 'assets/icons/keto_icon.png';
  static const String allergiesIcon = 'assets/icons/allergies_icon.png';
  static const String noResultsIcon = 'assets/icons/no_results_icon.png';

  static const String americanFoodIcon =
      'assets/lottie_icons/american_food.json';
  static const String indianFoodIcon = 'assets/lottie_icons/indian_food.json';
  static const String italianFoodIcon = 'assets/lottie_icons/italian_food.json';
  static const String mexicanFoodIcon = 'assets/lottie_icons/mexican_food.json';
  static const String japaneseFoodIcon =
      'assets/lottie_icons/japanese_food.json';

  ///Text Constants
  static const String ambienceScreenTitleText = 'Pick Your Vibe';
  static const String dietScreenTitleText = 'Tailor Your Preference';
  static const String cuisineScreenTitleText = 'What are you in the mood for?';
  static const String searchBarHintText = 'Search restaurants...';
  static const String ambienceScreenText =
      'Discover restaurants that match your mood';
  static const String dietScreenText =
      'Discover restaurants that cater to your diet';
  static const String cuisineScreenText =
      'Discover restaurants that serve your favourite cuisine';
  static const String selectAmbienceText =
      'Pick the kind of vibe you’re in the mood for!';
  static const String selectCuisineText =
      'Pick the cuisines that set the mood for your meal!';
  static const String notFoundText =
      'No restaurants match these filters. Try adjusting your search or removing some filters.';
  static const String topRatedText = 'Top Rated';

  static const String nextButtonText = 'Next';
  static const List<String> ambianceList = [
    'Chill',
    'Romantic',
    'Fine Dining',
    'Trendy',
    'Business',
  ];
  static const List<String> dietList = [
    'Vegetarian',
    'Vegan',
    'Halal',
    'Pescatarian',
    'Keto',
    'Allergies',
  ];
  static const List<String> ambianceIconList = [
    chillVibeIcon,
    romanticVibeIcon,
    fineDiningVibeIcon,
    trendyVibeIcon,
    businessVibeIcon,
  ];
  static const List<String> dietIconList = [
    vegetarianIcon,
    veganIcon,
    halalIcon,
    pescatarianIcon,
    ketoIcon,
    allergiesIcon,
  ];
  static final List<CuisineItem> cuisinesList = [
    CuisineItem(
      name: 'American',
      image: americanFoodIcon, // burger and fries image
      alignment: Alignment.centerRight,
    ),
    CuisineItem(
      name: 'Italian',
      image: italianFoodIcon, // pizza image
      alignment: Alignment.centerLeft,
    ),
    CuisineItem(
      name: 'Mexican',
      image: mexicanFoodIcon, // tacos image
      alignment: Alignment.centerRight,
    ),
    CuisineItem(
      name: 'Indian',
      image: indianFoodIcon, // curry image
      alignment: Alignment.centerLeft,
    ),
    CuisineItem(
      name: 'Japanese',
      image: japaneseFoodIcon, // sushi/ramen image
      alignment: Alignment.centerRight,
    ),
  ];
}
