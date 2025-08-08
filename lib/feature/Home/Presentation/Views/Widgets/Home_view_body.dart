import 'package:bookapp/costants.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Best_seller_list_view.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_App_bar.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_Divider.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_list_view.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SafeArea(
                  child: CustomAppBar(),
                ),
                const CustomListView(),
                const SizedBox(
                  height: 30,
                ),
                const CustomDivider(),
                Padding(
                  padding: const EdgeInsets.only(left: 20, top: 10),
                  child: Text(
                    'BOOKS',
                    style: GoogleFonts.lumanosimo(
                      textStyle: const TextStyle(
                        color: kForeign2Color,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: BestSellerListView(),
        ),
      ],
    );
  }
}
