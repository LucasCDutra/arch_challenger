import 'package:arc_challenger/data/models/post_models.dart';

abstract class PostsRemoteDataSources {
  Future<List<PostModels>> get();
}