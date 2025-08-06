import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/home_item.dart';
import '../repositories/home_repository.dart';

@injectable
class GetHomeItems implements UseCase<List<HomeItem>, NoParams> {
  const GetHomeItems(this._repository);

  final HomeRepository _repository;

  @override
  Future<Either<Failure, List<HomeItem>>> call(NoParams params) async {
    return await _repository.getHomeItems();
  }
}