import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/error/error_handler.dart';
import '../../domain/entities/home_item.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';
import '../models/home_item_model.dart';

@Injectable(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<HomeItem>>> getHomeItems() async {
    return await ErrorHandler.handleAsyncOperation(() async {
      final models = await _remoteDataSource.getHomeItems();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, HomeItem>> getHomeItem(String id) async {
    return await ErrorHandler.handleAsyncOperation(() async {
      final model = await _remoteDataSource.getHomeItem(id);
      return model.toEntity();
    });
  }

  @override
  Future<Either<Failure, void>> createHomeItem(HomeItem item) async {
    return await ErrorHandler.handleAsyncOperation(() async {
      final model = HomeItemModel.fromEntity(item);
      return await _remoteDataSource.createHomeItem(model);
    });
  }

  @override
  Future<Either<Failure, void>> updateHomeItem(HomeItem item) async {
    return await ErrorHandler.handleAsyncOperation(() async {
      final model = HomeItemModel.fromEntity(item);
      return await _remoteDataSource.updateHomeItem(model);
    });
  }

  @override
  Future<Either<Failure, void>> deleteHomeItem(String id) async {
    return await ErrorHandler.handleAsyncOperation(() async {
      return await _remoteDataSource.deleteHomeItem(id);
    });
  }
}
