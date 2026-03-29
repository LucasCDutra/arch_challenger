import 'package:arc_challenger/data/datasources/posts_remote_datasources.dart';
import 'package:arc_challenger/domain/entities/post_entity.dart';
import 'package:arc_challenger/domain/respositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostsRemoteDataSources dataSources;
  PostRepositoryImpl({required this.dataSources});

  @override
  Future<List<PostEntity>> get() async {
    final result = await dataSources.get();
    return result
        .map(
          (e) => PostEntity(
            userId: e.userId,
            id: e.id,
            title: e.title,
            body: e.body,
          ),
        )
        .toList();
  }
}
