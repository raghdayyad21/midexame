import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:midexams/model/catogrey_model.dart';
import 'package:midexams/screens/meals_screen.dart';
import 'package:midexams/service/api_service.dart';
import 'package:midexams/service/init_getit.dart';
import 'package:midexams/service/navigation_service.dart';
import 'package:midexams/widget/category_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  static const _green = Color(0xFF0B6B52);

  final _service = GetIt.instance<ApiService>();
  late Future<List<CategoryModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getCategories();
  }

  void _retry() {
    setState(() {
      _future = _service.getCategories();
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
        title: const Text(
          'Categories',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<List<CategoryModel>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: _green),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Failed to load categories'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retry,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final categories = snapshot.data ?? [];

          if (categories.isEmpty) {
            return const Center(child: Text('No categories found'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 180,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryCard(
                title: category.strCategory,
                imageUrl: category.strCategoryThumb,
                onTap: () {
                 getIt<NavigationService>().showScreen(MealsScreen(
                        categoryId: category.idCategory,
                        categoryName: category.strCategory,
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