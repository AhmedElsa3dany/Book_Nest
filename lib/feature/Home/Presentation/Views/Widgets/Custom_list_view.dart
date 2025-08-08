import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/Fetch_Books_Cubit/fetch_books_cubit_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Book_Image.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/custom_CircularProgressIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomListView extends StatelessWidget {
  const CustomListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchBooksCubit, FetchBooksCubitState>(
      builder: (context, state) {
        if (state is FetchBooksCubitSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.35,
            child: ListView.builder(
              itemCount: state.books.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    GoRouter.of(context)
                        .push('/bookdetails', extra: state.books[index]);
                  },
                  child: CustomBookImage(
                    imageurl:
                        state.books[index].volumeInfo.imageLinks.thumbnail,
                  ),
                );
              },
            ),
          );
        } else if (state is FetchBooksCubitFailure) {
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
        } else {
          return const CustomCircularprogressindicator();
        }
      },
    );
  }
}
