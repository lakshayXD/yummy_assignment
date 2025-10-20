import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';
import 'package:yummy_assignment/theme/app_colors.dart';
import 'package:yummy_assignment/utils/route_generator.dart';

class AmbianceSelectionScreen extends StatefulWidget {
  @override
  _AmbianceSelectionScreenState createState() =>
      _AmbianceSelectionScreenState();
}

class _AmbianceSelectionScreenState extends State<AmbianceSelectionScreen> {
  String? selected;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: FittedBox(
            child: Text(
              AppConstants.ambienceScreenTitleText,
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ),
          leading: Container(),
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
                      AppConstants.ambienceScreenText,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 28),
                    ...AppConstants.ambianceList.map((ambiance) {
                      final bool isSelected = ambiance == selected;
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
                                    side: BorderSide(color: AppColors.gold, width: 0.4),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    vertical: 20,
                                    horizontal: 20,
                                  ),
                                ),
                                onPressed: () async {
                                  setState(() {
                                    selected = ambiance;
                                  });
                                  Navigator.pushNamed(
                                    context,
                                    RouteGenerator.cuisineSelectionRoute,
                                    arguments: {'ambiance': ambiance},
                                  );
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppConstants.ambianceIconList[AppConstants
                                          .ambianceList
                                          .indexOf(ambiance)],
                                      height: 45,
                                    ),
                                    SizedBox(width: 30),
                                    Expanded(
                                      child: Text(
                                        ambiance,
                                        style: Theme.of(context).textTheme.bodyLarge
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
                            const SizedBox(height: 10,)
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
      ),
    );
  }
}
