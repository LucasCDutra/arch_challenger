import 'package:arc_challenger/data/datasources/posts_remote_datasources.dart';
import 'package:arc_challenger/data/models/post_models.dart';
import 'package:dio/dio.dart';

class PostsRemoteDatasourcesImp implements PostsRemoteDataSources {
  final String apiUrl = 'https://jsonplaceholder.typicode.com';

  @override
  Future<List<PostModels>> get() async {
    final dio = await Dio();

    final respose = await dio.get('$apiUrl/posts');

    if (respose.statusCode == 200) {
      final List data = respose.data as List;
      return data.map((e) => PostModels.fromJson(e)).toList();
    } else {
      throw Exception('Errorao carregar posts');
    }
  }
}
