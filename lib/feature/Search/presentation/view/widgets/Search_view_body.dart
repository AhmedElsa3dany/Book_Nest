import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Search/presentation/view/widgets/Custom_text_field.dart';
import 'package:bookapp/feature/Search/presentation/view/widgets/Search_Result_list_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SafeArea(
            child: CustomTextField(),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            'Search Results',
            style: GoogleFonts.kaushanScript(
              textStyle: const TextStyle(
                color: kForeignColor,
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Expanded(
            child: SearchResultListView(),
          ),
        ],
      ),
    );
  }
}
