import 'package:bloc/bloc.dart';
import 'package:bookapp/feature/Home/Data/Repos/home_repos.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:equatable/equatable.dart';

part 'fetch_best_seller_cubit_state.dart';

class FetchBestSellerCubit extends Cubit<FetchBestSellerCubitState> {
  FetchBestSellerCubit(this.homeRepos) : super(FetchBestSellerCubitInitial());
  final HomeRepos homeRepos;

  Future<void> fetch_BestSeller_books() async {
    emit(FetchBestSellerCubitLoaded());

    var result = await homeRepos.fetchBooks();
    result.fold(
      (failure) {
        emit(FetchBestSellerCubitFailure(failure.errorMessage));
      },
      (books) {
        emit(FetchBestSellerCubitSuccess(books));
      },
    );
  }

  fetchBestsellerBooks() {}
}
