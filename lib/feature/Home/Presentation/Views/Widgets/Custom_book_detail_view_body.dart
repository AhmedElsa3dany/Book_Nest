import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Books_details_list_view.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Button_action.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Book_Image.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_bookdetails_appbar.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/custom_Book_Rating.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomBookDetailsViewbody extends StatelessWidget {
  const CustomBookDetailsViewbody({
    super.key,
    required this.bookModel,
  });
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            children: [
              const SafeArea(
                child: CustomBookdetailsAppbar(),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 120, vertical: 40),
                child: CustomBookImage(
                  imageurl: bookModel.volumeInfo.imageLinks.thumbnail,
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  bookModel.volumeInfo.title!,
                  maxLines: 2,
                  style: GoogleFonts.notoSerif(
                    textStyle: const TextStyle(
                      color: kForeignColor,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Text(
                bookModel.volumeInfo.authors![0],
                maxLines: 2,
                style: GoogleFonts.kalnia(
                  textStyle: const TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 120),
                child: CustomBookLanguage(
                  mainAxisAlignment: MainAxisAlignment.center,
                  rating: bookModel.volumeInfo.language!,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: ButtonAction(
                  bookModel: bookModel,
                ),
              ),
              const SizedBox(
                height: 35,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'you can also like',
                    style: GoogleFonts.kaushanScript(
                      textStyle: const TextStyle(
                        color: kForeignColor,
                        fontSize: 23,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              ),
              const BooksDetailsListView(),
            ],
          ),
        ),
      ],
    );
  }
}

