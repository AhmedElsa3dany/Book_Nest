part of 'fetch_best_seller_cubit_cubit.dart';

sealed class FetchBestSellerCubitState extends Equatable {
  const FetchBestSellerCubitState();

  @override
  List<Object> get props => [];
}

final class FetchBestSellerCubitInitial extends FetchBestSellerCubitState {}

final class FetchBestSellerCubitLoaded extends FetchBestSellerCubitState {}

final class FetchBestSellerCubitFailure extends FetchBestSellerCubitState {
  final String errorMessage;

  const FetchBestSellerCubitFailure(this.errorMessage);
}

final class FetchBestSellerCubitSuccess extends FetchBestSellerCubitState {
  final List<BookModel> books;

  const FetchBestSellerCubitSuccess(this.books);
}
