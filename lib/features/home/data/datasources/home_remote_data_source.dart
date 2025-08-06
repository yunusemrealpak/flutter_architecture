import 'package:injectable/injectable.dart';
import 'package:network_module/network_module.dart';
import '../models/home_item_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<HomeItemModel>> getHomeItems();
  Future<HomeItemModel> getHomeItem(String id);
  Future<void> createHomeItem(HomeItemModel item);
  Future<void> updateHomeItem(HomeItemModel item);
  Future<void> deleteHomeItem(String id);
}

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<List<HomeItemModel>> getHomeItems() async {
    final response = await _dioClient.get('/posts');
    
    if (response.data is List) {
      return (response.data as List)
          .map((json) => HomeItemModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw const NetworkExceptions(
        message: 'Invalid response format',
        type: NetworkExceptionType.unknown,
      );
    }
  }

  @override
  Future<HomeItemModel> getHomeItem(String id) async {
    final response = await _dioClient.get('/posts/$id');
    
    if (response.data is Map<String, dynamic>) {
      return HomeItemModel.fromJson(response.data as Map<String, dynamic>);
    } else {
      throw const NetworkExceptions(
        message: 'Invalid response format',
        type: NetworkExceptionType.unknown,
      );
    }
  }

  @override
  Future<void> createHomeItem(HomeItemModel item) async {
    await _dioClient.post(
      '/posts',
      data: item.toJson(),
    );
  }

  @override
  Future<void> updateHomeItem(HomeItemModel item) async {
    await _dioClient.put(
      '/posts/${item.id}',
      data: item.toJson(),
    );
  }

  @override
  Future<void> deleteHomeItem(String id) async {
    await _dioClient.delete('/posts/$id');
  }
}