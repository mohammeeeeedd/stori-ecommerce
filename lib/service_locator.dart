import 'package:flutter_ecommerce/data/auth/datasources/aut_firebase_service.dart';
import 'package:flutter_ecommerce/data/auth/reposatory_imp/reposatory_imp.dart';
import 'package:flutter_ecommerce/data/category/datasourses/category_data.dart';
import 'package:flutter_ecommerce/data/category/repository/category_repo_imp.dart';
import 'package:flutter_ecommerce/data/order/datasources/order_firebase_service.dart';
import 'package:flutter_ecommerce/data/order/repository_imp/order_repo_imp.dart';
import 'package:flutter_ecommerce/data/product/datasources/product_data_service.dart';
import 'package:flutter_ecommerce/data/product/repository_imp/product_repo_imp.dart';
import 'package:flutter_ecommerce/domain/auth/reposatory/auth_repo.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/get_ages.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/get_user_usecase.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/isloadding_usecase.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/logout_usecase.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/reset_password_usecase.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/signin_usecase.dart';
import 'package:flutter_ecommerce/domain/auth/usecase/signup_usecase.dart';
import 'package:flutter_ecommerce/domain/category/repository/categort.dart';
import 'package:flutter_ecommerce/domain/category/usecase/category_usecase.dart';
import 'package:flutter_ecommerce/domain/order/repository/order_repo.dart';
import 'package:flutter_ecommerce/domain/order/usecases/get_orders_usecase.dart';
import 'package:flutter_ecommerce/domain/order/usecases/order_registeration_usecase.dart';
import 'package:flutter_ecommerce/domain/order/usecases/order_usecase.dart';
import 'package:flutter_ecommerce/domain/order/usecases/product_cart_usecase.dart';
import 'package:flutter_ecommerce/domain/order/usecases/remove_order_usecase.dart';
import 'package:flutter_ecommerce/domain/product/Repository/product_repo.dart';
import 'package:flutter_ecommerce/domain/product/usecases/add_or_remove_favorite.dart';
import 'package:flutter_ecommerce/domain/product/usecases/get_favorite_product_usecase.dart';
import 'package:flutter_ecommerce/domain/product/usecases/is_favorite_usecase.dart';
import 'package:flutter_ecommerce/domain/product/usecases/newin_usecase.dart';
import 'package:flutter_ecommerce/domain/product/usecases/product_by_categoryid_usecase.dart';
import 'package:flutter_ecommerce/domain/product/usecases/search_product.dart';
import 'package:flutter_ecommerce/domain/product/usecases/top_selling_usecase.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initializedependences() async {
  //Services
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceImp());
  sl.registerSingleton<CategoryFirebaseService>(CategoryFirebaseServiceImp());
  sl.registerSingleton<ProductDataService>(ProductDataServiceImp());
  sl.registerSingleton<OrderFirebaseService>(OrderFirebaseServiceImp());

  //repositories
  sl.registerSingleton<AuthRepo>(AuthReposatoryImp());
  sl.registerSingleton<CategoryRepository>(CategoryRepoImp());
  sl.registerSingleton<ProductRepository>(ProductRepositoryImp());
  sl.registerSingleton<OrderRepository>(OrderRepoImp());

  //usecase
  sl.registerSingleton<SignupUsecase>(SignupUsecase());

  sl.registerSingleton<GetAgesUsecase>(GetAgesUsecase());

  sl.registerSingleton<SigninUsecase>(SigninUsecase());

  sl.registerSingleton<SendPasswordResetEmailUseCase>(
    SendPasswordResetEmailUseCase(),
  );

  sl.registerSingleton<IsloaddingUsecase>(IsloaddingUsecase());

  sl.registerSingleton<GetUserUsecase>(GetUserUsecase());

  sl.registerSingleton<LogoutUsecase>(LogoutUsecase());

  sl.registerSingleton<GetCategoriesUsecase>(GetCategoriesUsecase());

  sl.registerSingleton<TopSellingUsecase>(TopSellingUsecase());

  sl.registerSingleton<NewinUsecase>(NewinUsecase());

  sl.registerSingleton<ProductByCategoryidUsecase>(
    ProductByCategoryidUsecase(),
  );
  sl.registerSingleton<SearchProductUsecase>(SearchProductUsecase());
  sl.registerSingleton<AddToCartUsecase>(AddToCartUsecase());
  sl.registerSingleton<GetProductCartUsecase>(GetProductCartUsecase());
  sl.registerSingleton<RemoveOrderUsecase>(RemoveOrderUsecase());
  sl.registerSingleton<OrderRegisterationUsecase>(OrderRegisterationUsecase());
  sl.registerSingleton<AddOrRemoveFavorireUsecase>(
    AddOrRemoveFavorireUsecase(),
  );
  sl.registerSingleton<IsFavoriteUsecase>(IsFavoriteUsecase());
  sl.registerSingleton<GetFavoriteProductUsecase>(GetFavoriteProductUsecase());
  sl.registerSingleton<GetOrdersUsecase>(GetOrdersUsecase());
}
