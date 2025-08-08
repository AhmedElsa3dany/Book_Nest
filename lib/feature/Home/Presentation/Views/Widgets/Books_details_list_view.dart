import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/FetchSimilarBooks/fetch_similar_books_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Book_Image.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/custom_CircularProgressIndicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class BooksDetailsListView extends StatelessWidget {
  const BooksDetailsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchSimilarBooksCubit, FetchSimilarBooksState>(
      builder: (context, state) {
        if (state is FetchSimilarBooksSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.2,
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
        } else if (state is FetchSimilarBooksFailure) {
          return Center(
            child: Text(
              state.errormessage,
              style: GoogleFonts.notoSerif(
                textStyle: const TextStyle(
                  color: kForeignColor,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        } else if (state is FetchSimilarBooksLoaded) {
          return const Center(
            child: CustomCircularprogressindicator(),
          );
        } else {
          return Container();
        }
      },
    );
  }
}
