import 'package:flutter_ecommerce/domain/category/Entity/category_entity.dart';

abstract class CategoriesDisplayStates {}

class CategoriesLoadingState extends CategoriesDisplayStates {}

class CategoriesLoadedState extends CategoriesDisplayStates {
  final List<CategoryEntity> categories;
  CategoriesLoadedState({required this.categories});
}

class CategoriesErrorState extends CategoriesDisplayStates {}
