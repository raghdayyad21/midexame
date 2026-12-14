import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:midexams/model/meal_model.dart';
import 'package:midexams/screens/meal_details_screen.dart';
import 'package:midexams/service/init_getit.dart';
import 'package:midexams/service/navigation_service.dart';
import 'package:midexams/widget/meal_card.dart';

import '../repository/meals_repo.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  final String categoryId;
  final String categoryName; // للعنوان في الـ AppBar فقط
     
  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  static const _green = Color(0xFF0B6B52);

  final MealsRepo _repo = GetIt.instance<MealsRepo>();
  late Future<List<MealModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getMealsByCategoryId(widget.categoryId);
  }

  void _retry() {
    setState(() {
      _future = _repo.getMealsByCategoryId(widget.categoryId);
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
          widget.categoryName,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<List<MealModel>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: _green));
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Failed to load meals'),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: _retry, child: const Text('Retry')),
                ],
              ),
            );
          }

          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const Center(child: Text('No meals found'));
          }

          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              return MealCard(
                title: meal.strMeal,
                imageUrl: meal.strMealThumb,
                onTap: () {
        getIt<NavigationService>().showScreen(MealDetailsScreen(
                    mealId: meal.idMeal,
                    mealName: meal.strMeal,
                  ));
                },
              );
            },
          );
        },
      ),
    );
  }
}