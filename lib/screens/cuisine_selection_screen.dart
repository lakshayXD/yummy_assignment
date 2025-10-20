import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';
import 'package:yummy_assignment/theme/app_colors.dart';
import 'package:yummy_assignment/utils/route_generator.dart';
import 'package:yummy_assignment/utils/utilities.dart';
import 'package:yummy_assignment/widgets/animated_listview.dart';

class CuisineSelectionScreen extends StatefulWidget {
  final String ambiance;

  const CuisineSelectionScreen({Key? key, required this.ambiance})
    : super(key: key);

  @override
  _CuisineSelectionScreenState createState() => _CuisineSelectionScreenState();
}

class _CuisineSelectionScreenState extends State<CuisineSelectionScreen>
    with SingleTickerProviderStateMixin {
  List<String> selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppConstants.cuisineScreenTitleText,
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: selected.isEmpty
                        ? () => Utilities.showTopSnackBar(
                            AppConstants.selectCuisineText,
                          )
                        : () {
                            Navigator.pushNamed(
                              context,
                              RouteGenerator.dietarySelectionRoute,
                              arguments: {
                                'selectedCuisines': selected,
                                'ambiance': widget.ambiance,
                              },
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selected.isEmpty
                          ? AppColors.grey
                          : AppColors.gold,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    child: Text(
                      AppConstants.nextButtonText,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                AppConstants.cuisineScreenText,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Expanded(
                child: AnimatedListView(
                  itemCount: AppConstants.cuisinesList.length,
                  listItemBuilder: (index, context) {
                    final cuisine = AppConstants.cuisinesList[index];
                    final isSelected = selected.contains(cuisine.name);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: _buildCuisineButton(context, cuisine, isSelected),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCuisineButton(
    BuildContext context,
    CuisineItem cuisine,
    bool isSelected,
  ) {
    return InkWell(
      onTap: () async {
        setState(() {
          if (isSelected) {
            selected.remove(cuisine.name);
          } else {
            selected.add(cuisine.name);
          }
        });
        await Future.delayed(const Duration(milliseconds: 300));
      },
      borderRadius: BorderRadius.circular(30),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: (cuisine.alignment == Alignment.centerRight)
                      ? [AppColors.gold, AppColors.card]
                      : [AppColors.card, AppColors.gold],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          color: isSelected ? null : AppColors.secondaryGrey,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          children: [
            Positioned(
              left: cuisine.alignment == Alignment.centerLeft ? 20 : null,
              right: cuisine.alignment == Alignment.centerRight ? 20 : null,
              top: 0,
              bottom: 0,
              child: Image.asset(
                cuisine.image,
                height: 100,
                width: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.1),
                    ),
                    child: Utilities.getLottieIcon(
                      cuisine.image,
                      AppConstants.primaryIconSize,
                      AppConstants.primaryIconSize,
                    ),
                  );
                },
              ),
            ),
            Align(
              alignment: cuisine.alignment == Alignment.centerLeft
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  cuisine.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CuisineItem {
  final String name;
  final String image;
  final Alignment alignment;

  CuisineItem({
    required this.name,
    required this.image,
    required this.alignment,
  });
}
