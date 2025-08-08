import 'package:bloc/bloc.dart';
import 'package:bookapp/feature/Home/Data/Repos/home_repos.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:equatable/equatable.dart';

part 'fetch_books_cubit_state.dart';

class FetchBooksCubit extends Cubit<FetchBooksCubitState> {
  FetchBooksCubit(this.homeRepos) : super(FetchBooksCubitInitial());
  final HomeRepos homeRepos;

  Future<void> fetch_books() async {
    emit(FetchBooksCubitLoaded());

    var result = await homeRepos.fetchBooks();
    result.fold(
      (failure) {
        emit(FetchBooksCubitFailure(failure.errorMessage));
      },
      (books) {
        emit(FetchBooksCubitSuccess(books));
      },
    );
  }
}
