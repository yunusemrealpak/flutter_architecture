import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/home_item.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeItem>>> getHomeItems();
  Future<Either<Failure, HomeItem>> getHomeItem(String id);
  Future<Either<Failure, void>> createHomeItem(HomeItem item);
  Future<Either<Failure, void>> updateHomeItem(HomeItem item);
  Future<Either<Failure, void>> deleteHomeItem(String id);
}