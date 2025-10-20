import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';

class AnimatedListView extends StatefulWidget {
  final int itemCount;
  final EdgeInsetsGeometry? padding;
  final void Function(int)? builderLogic;
  final Widget Function(int, BuildContext) listItemBuilder;

  const AnimatedListView(
      {super.key, required this.itemCount, this.padding, this.builderLogic, required this.listItemBuilder});

  @override
  State<AnimatedListView> createState() => _AnimatedListViewState();
}

class _AnimatedListViewState extends State<AnimatedListView>
    with SingleTickerProviderStateMixin {

  late AnimationController _animationController;
  final List<Animation<double>> _animations = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    );
    for (int i = 0; i < AppConstants.cuisinesList.length; i++) {
      final start = i * 0.1;
      final end = start + 0.5;
      _animations.add(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            start,
            end > 1.0 ? 1.0 : end,
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    }
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return
      Scrollbar(
        thumbVisibility: true,
        thickness: 2,
        child: ListView.builder(
          itemCount: widget.itemCount,
          padding: widget.padding,
          itemBuilder: (context, index) {
            if(widget.builderLogic != null) {
              widget.builderLogic!(index);
            }
            return AnimatedBuilder(
              animation: _animations[index],
              builder: (context, child) {
                return FadeTransition(
                  opacity: _animations[index],
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset(0, 0.5),
                      end: Offset.zero,
                    ).animate(_animations[index]),
                    child: widget.listItemBuilder(index, context),
                  ),
                );
              },
            );
          },
        ),
      );
  }
}
