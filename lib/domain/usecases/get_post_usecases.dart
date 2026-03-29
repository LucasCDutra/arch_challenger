import 'package:arc_challenger/domain/entities/post_entity.dart';
import 'package:arc_challenger/domain/respositories/post_repository.dart';

class GetPostUsecases {
  final PostRepository _repository;
  GetPostUsecases(this._repository);


  Future<List<PostEntity>> call() async {
    return await _repository.get();
  }
}