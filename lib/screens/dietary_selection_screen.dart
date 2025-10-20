import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';
import 'package:yummy_assignment/theme/app_colors.dart';
import 'package:yummy_assignment/utils/route_generator.dart';
import 'package:yummy_assignment/utils/utilities.dart';

class DietarySelectionScreen extends StatefulWidget {
  final String ambiance;
  final List<String> selectedCuisines;

  const DietarySelectionScreen({
    Key? key,
    required this.ambiance,
    required this.selectedCuisines,
  }) : super(key: key);

  @override
  _DietarySelectionScreenState createState() => _DietarySelectionScreenState();
}

class _DietarySelectionScreenState extends State<DietarySelectionScreen> {
  List<String> selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: FittedBox(
          child: Text(
            AppConstants.dietScreenTitleText,
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ElevatedButton(
              onPressed: selected.isEmpty
                  ? () => Utilities.showTopSnackBar(
                      AppConstants.selectCuisineText,
                    )
                  : () {
                      Navigator.pushNamed(
                        context,
                        RouteGenerator.homePageRoute,
                        arguments: {
                          'ambiance': widget.ambiance,
                          'cuisines': widget.selectedCuisines,
                          'dietary': selected,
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
              child: const Text(
                'Next',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.padding),
          child: Scrollbar(
            thickness: 2,
            thumbVisibility: true,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppConstants.dietScreenText,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 28),
                  ...AppConstants.dietList.map((diet) {
                    final bool isSelected = selected.contains(diet);
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            margin: EdgeInsets.only(bottom: 12),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? AppColors.gold
                                    : AppColors.card,
                                foregroundColor: AppColors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  side: BorderSide(
                                    color: AppColors.gold,
                                    width: 0.4,
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 20,
                                  horizontal: 20,
                                ),
                              ),
                              onPressed: () async {
                                setState(() {
                                  if (isSelected) {
                                    selected.remove(diet);
                                  } else {
                                    selected.add(diet);
                                  }
                                });
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    AppConstants.dietIconList[AppConstants
                                        .dietList
                                        .indexOf(diet)],
                                    height: 45,
                                  ),
                                  SizedBox(width: 30),
                                  Expanded(
                                    child: Text(
                                      diet,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: isSelected
                                                ? AppColors.card
                                                : AppColors.gold,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
