import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:bookapp/feature/Home/Presentation/Manager/FetchSimilarBooks/fetch_similar_books_cubit.dart';
import 'package:bookapp/feature/Home/Presentation/Views/Widgets/Custom_book_detail_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomBookDetailsView extends StatefulWidget {
  const CustomBookDetailsView({
    super.key,
    required this.bookModel,
  });
  final BookModel bookModel;

  @override
  State<CustomBookDetailsView> createState() => _CustomBookDetailsViewState();
}

class _CustomBookDetailsViewState extends State<CustomBookDetailsView> {
  @override
  void initState() {
    BlocProvider.of<FetchSimilarBooksCubit>(context).fetchsimilarbooks(
        category: widget.bookModel.volumeInfo.categories![0]);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBookDetailsViewbody(
        bookModel: widget.bookModel,
      ),
    );
  }
}
