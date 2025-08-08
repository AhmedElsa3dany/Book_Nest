import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Book_Image.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/custom_Book_Rating.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class BestSellerListViewItem extends StatelessWidget {
  const BestSellerListViewItem({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).push('/bookdetails', extra: bookModel);
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 140,
                child: CustomBookImage(
                  imageurl: bookModel.volumeInfo.imageLinks.thumbnail,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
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
                    Row(
                      children: [
                        Text(
                          'Free',
                          maxLines: 2,
                          style: GoogleFonts.notoSerif(
                            textStyle: const TextStyle(
                              color: kForeign2Color,
                              fontSize: 20,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        CustomBookLanguage(
                          rating: bookModel.volumeInfo.language!,
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
