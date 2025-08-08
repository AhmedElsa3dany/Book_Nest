import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ButtonAction extends StatelessWidget {
  const ButtonAction({super.key, required this.bookModel});
  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: CustomButton(
            textcolor: Colors.black,
            fontsize: 25,
            text: "Free",
            backgroundcolor: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(bookModel.volumeInfo.previewLink!);
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
            child: CustomButton(
              textcolor: Colors.white,
              fontsize: 25,
              text: getText(bookModel),
              backgroundcolor: kForeign3Color,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String getText(BookModel bookModel) {
    if (bookModel.volumeInfo.previewLink == null) {
      return "InValid";
    } else {
      return "Preview";
    }
  }
}
