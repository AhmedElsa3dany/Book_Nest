import 'package:bookapp/Core/Services%20Locator.dart';
import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Data/Repos/homerepo_impl.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/Fetch_BestSeller_Cubit/fetch_best_seller_cubit_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/Fetch_Books_Cubit/fetch_books_cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:bookapp/Core/utilies/approuter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setup_service_locator();
  runApp(const BookApp());
}

class BookApp extends StatelessWidget {
  const BookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchBooksCubit(
            getIt.get<HomerepoImpl>(),
          )..fetch_books(),
        ),
        BlocProvider(
            create: (context) => FetchBestSellerCubit(
                  getIt.get<HomerepoImpl>(),
                )..fetch_BestSeller_books()),
      ],
      child: MaterialApp.router(
        routerConfig: Approuter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
        ),
      ),
    );
  }
}




