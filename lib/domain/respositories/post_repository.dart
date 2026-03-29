import 'package:arc_challenger/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<List<PostEntity>> get();
}
