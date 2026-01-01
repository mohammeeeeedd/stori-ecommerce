import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce/data/category/datasourses/category_data.dart';
import 'package:flutter_ecommerce/data/category/models/category_model.dart';
import 'package:flutter_ecommerce/domain/category/repository/categort.dart';
import 'package:flutter_ecommerce/service_locator.dart';

class CategoryRepoImp extends CategoryRepository {
  @override
  Future<Either> getCategories() async {
    var categories = await sl<CategoryFirebaseService>().getCategories();
    return categories.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(
          List.from(
            data,
          ).map((e) => CategoryModel.fromMap(e).toEntity()).toList(),
        );
      },
    );
  }
}
