import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:yummy_assignment/constants/mock_data.dart';
import '../screens/ambiance_selection_screen.dart';
import '../screens/cuisine_selection_screen.dart';
import '../screens/dietary_selection_screen.dart';
import '../screens/homepage.dart';
import '../screens/restaurant_detail_screen.dart';

class RouteGenerator {
  static const Duration _pageTransitionDuration = Duration(milliseconds: 300);

  /// Routes
  static const String ambianceSelectionRoute = '/ambiance_selection';
  static const String cuisineSelectionRoute = '/cuisine_selection';
  static const String dietarySelectionRoute = '/dietary_selection';
  static const String homePageRoute = '/homepage';
  static const String restaurantDetailRoute = '/restaurant_detail';

  /// Initial Route
  static const String initialRoute = ambianceSelectionRoute;

  /// Current Route
  static String? currentRouteName;

  /// Generates routes
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;
    currentRouteName = settings.name;
    log("Navigating to ${settings.name} with args: ${args ?? ''}");

    switch (settings.name) {
      case ambianceSelectionRoute:
        return _route(AmbianceSelectionScreen());

      case cuisineSelectionRoute:
        if (args is Map<String, dynamic>) {
          return _route(CuisineSelectionScreen(
            ambiance: args['ambiance'] ?? '',
          ));
        }
        return _errorRoute(settings.name);

      case dietarySelectionRoute:
        if (args is Map<String, dynamic>) {
          return _route(DietarySelectionScreen(
            ambiance: args['ambiance'] ?? '',
            selectedCuisines: args['selectedCuisines'] is List<String>
                ? args['selectedCuisines']
                : [],
          ));
        }
        return _errorRoute(settings.name);

      case homePageRoute:
        if (args is Map<String, dynamic>) {
          return _route(HomePage(
            ambiance: args['ambiance'] ?? '',
            cuisines: args['cuisines'] is List<String> ? args['cuisines'] : [],
            dietary: args['dietary'] is List<Dietary> ? args['dietary'] : [],
          ));
        }
        return _errorRoute(settings.name);

      case restaurantDetailRoute:
        if (args is Map<String, dynamic> && args['restaurant'] is RestaurantModel) {
          return _route(RestaurantDetailScreen(
            restaurant: args['restaurant'],
          ));
        }
        return _errorRoute(settings.name);

      default:
        return _errorRoute(settings.name);
    }
  }

  /// Wraps a widget in a page transition
  static PageTransition _route(Widget widget) => PageTransition(
    type: PageTransitionType.rightToLeft,
    child: widget,
    duration: _pageTransitionDuration,
  );

  /// Fallback route for unknown routes
  static Route<dynamic> _errorRoute(String? name) {
    return _route(
      Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            '⚠️ No route defined for "$name"',
            style: const TextStyle(color: Colors.redAccent, fontSize: 16),
          ),
        ),
      ),
    );
  }
}