import 'package:arc_challenger/domain/usecases/get_post_usecases.dart';
import 'package:arc_challenger/presentation/states/posts_states.dart';
import 'package:bloc/bloc.dart';

class PostsCubit extends Cubit<PostsStates> {
  final GetPostUsecases _useCase;

  PostsCubit(this._useCase) : super(IddleState());

  Future<void> load() async {
    try {
      emit(LoadingState());
      final posts = await _useCase();
      if (posts.isEmpty) {
        emit(EmptyState());
      } else {
        emit(PostsLoadedState(posts));
      }
    } catch (e) {
      emit(ErrorState(message: e.toString()));
    }
  }
}
