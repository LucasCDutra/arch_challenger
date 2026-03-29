import 'package:arc_challenger/data/datasources/posts_remote_datasources_imp.dart';
import 'package:arc_challenger/data/repositories/post_repository_impl.dart';
import 'package:arc_challenger/domain/usecases/get_post_usecases.dart';
import 'package:arc_challenger/presentation/cubit/posts_cubit.dart';
import 'package:arc_challenger/presentation/pages/posts_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home:  PostsPage(cubit: PostsCubit(GetPostUsecases(PostRepositoryImpl(dataSources: PostsRemoteDatasourcesImp())))),
    );
  }
}
