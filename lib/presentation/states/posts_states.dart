import 'package:arc_challenger/domain/entities/post_entity.dart';

sealed class PostsStates {
  const PostsStates();
}


class IddleState extends PostsStates {}

class LoadingState extends PostsStates {}

class PostsLoadedState extends PostsStates {
  final List<PostEntity> posts;

 const PostsLoadedState(this.posts);
}

class EmptyState extends PostsStates {}

class ErrorState extends PostsStates {
  final String? message;
  const ErrorState({this.message});
}