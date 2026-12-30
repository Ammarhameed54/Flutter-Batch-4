import 'package:flutter_application_apis/riverpod/provider/posts_stream_notifeir.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class PostStreamWithStreamNotifier extends ConsumerWidget {
  const PostStreamWithStreamNotifier({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final provider = ref.watch(postStreamProvider);
    return Scaffold(
      body: provider.when(
        loading: () => Center(
          child: CircularProgressIndicator(),
        ),

       error: (error, stackTrace) => Center(child: Text(error.toString())),

        data: (data) {
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final post = data[index];

              return ListTile(
                title: Text(post['title']),
                subtitle: Text(post['body']),
              );
            },
          );
        },
      ),
    );
  }
}