import 'package:flutter_application_apis/riverpod/provider/riverpod_async_notifier_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class RiverpodPostView extends ConsumerWidget {
  const RiverpodPostView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //
    final posts = ref.watch(postsProvider);

    return Scaffold(
      body: posts.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(error.toString())),

        data: (data) => ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final post = data[index];
            final title = post['title'];
            final body = post['body'];
            return ListTile(title: Text(title), subtitle: Text(body));
          },
        ),
      ),
    );
  }
}



// 2


class RiverpodPostViewProvider extends ConsumerWidget {
  const RiverpodPostViewProvider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //
    final posts = ref.watch(postFutureProvider);

    return Scaffold(
      body: posts.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(error.toString())),

        data: (data) => ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final post = data[index];
            final title = post['title'];
            final body = post['body'];
            return ListTile(title: Text(title), subtitle: Text(body));
          },
        ),
      ),
    );
  }
}
