import 'package:bloc/bloc.dart';
import 'package:bookapp/feature/Home/Data/Repos/home_repos.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:equatable/equatable.dart';

part 'fetch_similar_books_state.dart';

class FetchSimilarBooksCubit extends Cubit<FetchSimilarBooksState> {
  FetchSimilarBooksCubit(this.homeRepos) : super(FetchSimilarBooksInitial());
  final HomeRepos homeRepos;

  Future<void> fetchsimilarbooks({required String category}) async {
    emit(FetchSimilarBooksLoaded());

    var result = await homeRepos.fetchSimilarBooks(category: category);
    result.fold(
      (failure) {
        emit(FetchSimilarBooksFailure(failure.errorMessage));
      },
      (books) {
        emit(FetchSimilarBooksSuccess(books));
      },
    );
  }
}
