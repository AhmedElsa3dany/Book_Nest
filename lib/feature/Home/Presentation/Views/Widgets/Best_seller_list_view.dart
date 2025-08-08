import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/Fetch_BestSeller_Cubit/fetch_best_seller_cubit_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Best_Seller_list_view_item.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/custom_CircularProgressIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchBestSellerCubit, FetchBestSellerCubitState>(
      builder: (context, state) {
        if (state is FetchBestSellerCubitSuccess) {
          return ListView.builder(
            shrinkWrap: true,
            itemCount: state.books.length,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return BestSellerListViewItem(bookModel: state.books[index]);
            },
          );
        } else if (state is FetchBestSellerCubitFailure) {
          return Center(
            child: Text(
              state.errorMessage,
              style: GoogleFonts.notoSerif(
                textStyle: const TextStyle(
                  color: kForeignColor,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        } else if (state is FetchBestSellerCubitLoaded) {
          return const Center(
            child: CustomCircularprogressindicator(),
          );
        } else {
          return Container(); // Or any fallback widget
        }
      },
    );
  }
}
