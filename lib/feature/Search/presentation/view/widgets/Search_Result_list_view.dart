import 'package:flutter/material.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 10,
      //physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return null;

        // return const //BestSellerListViewItem();
      },
    );
  }
}
