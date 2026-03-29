import 'package:arc_challenger/presentation/cubit/posts_cubit.dart';
import 'package:arc_challenger/presentation/states/posts_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsPage extends StatefulWidget {
  final PostsCubit cubit;
  const PostsPage({super.key, required this.cubit});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  @override
  void initState() {
    super.initState();

    widget.cubit.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Posts Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<PostsCubit, PostsStates>(
          bloc: widget.cubit,
          builder: (context, state) {
        
            switch (state) {
              case IddleState():
                return const Center(child: Text('Press the button to load posts'));
              case LoadingState():
                return const Center(child: CircularProgressIndicator());
              case PostsLoadedState(:final posts):
                return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric( vertical:2.0),
                      child: Card(
                        child: ListTile(
                          title: Text(post.title, maxLines: 1,),
                          subtitle: Text(post.body,maxLines: 2,),
                          trailing: Text('User ID: ${post.userId} - Post ID: ${post.id}'),
                        ),
                      ),
                    );
                  },
                );
              case EmptyState():
                return const Center(child: Text('No posts found'));
              case ErrorState():
                final message = state .message ?? 'An error occurred';
                return Center(child: Text(message));
            }
        
          },
        ),
      ),
    );
  }
}
