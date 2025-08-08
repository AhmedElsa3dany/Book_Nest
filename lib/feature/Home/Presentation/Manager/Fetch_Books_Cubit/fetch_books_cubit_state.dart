part of 'fetch_books_cubit_cubit.dart';

sealed class FetchBooksCubitState extends Equatable {
  const FetchBooksCubitState();

  @override
  List<Object> get props => [];
}

final class FetchBooksCubitInitial extends FetchBooksCubitState {}

final class FetchBooksCubitLoaded extends FetchBooksCubitState {}

final class FetchBooksCubitFailure extends FetchBooksCubitState {
  final String errorMessage;

 const FetchBooksCubitFailure(this.errorMessage);
}

final class FetchBooksCubitSuccess extends FetchBooksCubitState {
  final List<BookModel> books;

 const FetchBooksCubitSuccess(this.books);
}
