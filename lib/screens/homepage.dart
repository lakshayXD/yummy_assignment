import 'package:flutter/material.dart';
import 'package:yummy_assignment/constants/app_constants.dart';
import 'package:yummy_assignment/constants/mock_data.dart';
import 'package:yummy_assignment/theme/app_colors.dart';
import 'package:yummy_assignment/utils/route_generator.dart';
import 'package:yummy_assignment/widgets/restaurant_card.dart';

class HomePage extends StatefulWidget {
  final String ambiance;
  final List<String> cuisines;
  final List<Dietary> dietary;

  const HomePage({
    Key? key,
    required this.ambiance,
    required this.cuisines,
    required this.dietary,
  }) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool loading = false;
  List<RestaurantModel> filtered = [];
  List<String> suggestions = [];
  String searchQuery = '';
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _applyFilters();
  }

  void _onSearchChanged(String value) {
    final q = value.trim();
    if (q.isEmpty) {
      setState(() {
        suggestions = [];
      });
      return;
    }
    final lower = q.toLowerCase();
    final list = sampleRestaurants
        .where((r) => r.name.toLowerCase().contains(lower))
        .map((r) => r.name)
        .toSet()
        .toList();
    setState(() {
      suggestions = list.take(5).toList();
    });
  }

  void _onSearchSubmitted(String value) {
    setState(() {
      searchQuery = value.trim();
      suggestions = [];
      _focusNode.unfocus();
    });
    _applyFilters();
  }

  void _applyFilters() {
    setState(() {
      loading = true;
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      final filteredResults = sampleRestaurants.where((r) {
        final matchCuisine =
            widget.cuisines.any(
              (c) => r.cuisine.toLowerCase().contains(c.toLowerCase()),
            ) ||
            widget.cuisines.isEmpty;

        final matchDiet =
            widget.dietary.isEmpty ||
            r.menu.any((m) => m.tags.any((t) => widget.dietary.contains(t)));

        final matchSearch = searchQuery.isEmpty
            ? true
            : r.name.toLowerCase().contains(searchQuery.toLowerCase());

        return matchCuisine && matchDiet && matchSearch;
      }).toList();

      setState(() {
        filtered = filteredResults;
        loading = false;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final showSuggestions =
        _controller.text.trim().isNotEmpty &&
        suggestions.isNotEmpty &&
        !loading;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.topRatedText),
        automaticallyImplyLeading: false,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator(color: AppColors.gold))
          : RefreshIndicator(
              onRefresh: () async => _applyFilters(),
              child: Scrollbar(
                thickness: 4,
                thumbVisibility: true,
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              TextField(
                                controller: _controller,
                                focusNode: _focusNode,
                                onChanged: _onSearchChanged,
                                onSubmitted: _onSearchSubmitted,
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: AppConstants.searchBarHintText,
                                  hintStyle: TextStyle(color: AppColors.muted),
                                  prefixIcon: const Icon(
                                    Icons.search,
                                    color: Colors.white70,
                                  ),
                                  filled: true,
                                  fillColor: AppColors.card,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                              ),
                              if (showSuggestions)
                                Positioned(
                                  top: 56,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors.card,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: suggestions.map((s) {
                                        return ListTile(
                                          title: Text(
                                            s,
                                            style: const TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                          onTap: () {
                                            _controller.text = s;
                                            setState(() {
                                              searchQuery = s;
                                              suggestions = [];
                                              _focusNode.unfocus();
                                            });
                                            _applyFilters();
                                          },
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Showing restaurants for ${widget.cuisines.join(', ')} • ${widget.ambiance}',
                            style: TextStyle(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...filtered.map(
                      (r) => RestaurantCard(
                        restaurant: r,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            RouteGenerator.restaurantDetailRoute,
                            arguments: {'restaurant': r},
                          );
                        },
                      ),
                    ),
                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              const Text(
                                AppConstants.notFoundText,
                                style: TextStyle(color: AppColors.muted),
                              ),
                              const SizedBox(height: 30,),
                              Image.asset(
                                AppConstants.noResultsIcon,
                                height: 160,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
