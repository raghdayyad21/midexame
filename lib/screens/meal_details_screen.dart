import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:midexams/model/meal_details_model.dart';
import 'package:midexams/service/api_service.dart';
import 'package:midexams/widget/cached_image.dart';
import 'package:midexams/widget/chip_meal.dart';

class MealDetailsScreen extends StatefulWidget {
  const MealDetailsScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  final String mealId;
  final String mealName; 

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  static const _green = Color(0xFF0B6B52);

  final _service = GetIt.instance<ApiService>();
  late Future<MealDetailsModel> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getMealDetails(widget.mealId);
  }

  void _retry() {
    setState(() {
      _future = _service.getMealDetails(widget.mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 56,
        backgroundColor: _green,
        foregroundColor: Colors.white,
        centerTitle: false,
        title: Text(
          widget.mealName,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<MealDetailsModel>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: _green));
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Failed to load meal details'),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: _retry, child: const Text('Retry')),
                ],
              ),
            );
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CachedImage(
                  imageUrl: meal.strMealThumb,
                  imageWidth: double.infinity,
                  imageHeight: 220,
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (meal.strCategory.isNotEmpty)
                            ChipMeal(label: meal.strCategory),
                          if (meal.strArea.isNotEmpty)
                            ChipMeal(label: meal.strArea),
                        ],
                      ),
                      const SizedBox(height: 22),

                     
                      const Text(
                        'Instructions',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Text(
                        meal.strInstructions,
                        style: const TextStyle(fontSize: 14, height: 1.6),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

