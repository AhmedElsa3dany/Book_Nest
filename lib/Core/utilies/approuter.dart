import 'package:bookapp/Core/Services%20Locator.dart';
import 'package:bookapp/feature/Home/Data/Repos/homerepo_impl.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/FetchSimilarBooks/fetch_similar_books_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Home_view.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Custom_book_details_view.dart';
import 'package:bookapp/feature/Search/presentation/view/Search_view.dart';
import 'package:bookapp/feature/splash/presentation/View/Widgets/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class Approuter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/bookdetails',
        builder: (context, state) => BlocProvider(
          create: (context) =>
              FetchSimilarBooksCubit(getIt.get<HomerepoImpl>()),
          child: CustomBookDetailsView(
            bookModel: state.extra as BookModel,
          ),
        ),
      ),
      GoRoute(
        path: '/homeview',
        builder: (context, state) => HomeView(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => SplashView(),
      ),
      GoRoute(
        path: '/searchview',
        builder: (context, state) => SearchView(),
      ),
    ],
  );
}
