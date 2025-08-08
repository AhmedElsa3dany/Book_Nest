import 'package:bookapp/Core/Errors/Failure.dart';
import 'package:bookapp/Core/utilies/ApiServices.dart';
import 'package:bookapp/feature/Home/Data/Repos/home_repos.dart';
import 'package:bookapp/feature/Home/Data/models/book_model/book_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomerepoImpl implements HomeRepos {
  final Apiservices apiservices;

  HomerepoImpl(this.apiservices);

  Future<Either<Failure, List<BookModel>>> fetchBooks() async {
    try {
      var data = await apiservices.get(
          endpoint:
              'volumes?Filtering=free-ebooks&Sorting=newest&q=computer science');

      List<BookModel> bookList = [];

      for (var item in data["items"]) {
        bookList.add(BookModel.fromJson(item));
      }

      return right(bookList);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }

      return left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<BookModel>>> fetchBestsellerBooks() async {
    try {
      var data = await apiservices.get(
          endpoint: 'volumes?Filtering=free-ebooks&q=subject:Programming');
      List<BookModel> book_list = [];

      for (var item in data["items"]) {
        book_list.add(BookModel.fromJson(item));
      }
      return right(book_list);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }

      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks(
      {required String category}) async {
    try {
      var data = await apiservices.get(
          endpoint:
              'volumes?Filtering=free-ebooks&Sorting=relevance &q=subject:Programming');
      List<BookModel> book_list = [];

      for (var item in data["items"]) {
        book_list.add(BookModel.fromJson(item));
      }
      return right(book_list);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }

      return left(ServerFailure(e.toString()));
    }
  }
}
