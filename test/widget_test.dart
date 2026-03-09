import 'package:estudo_flutter/domain/entities/post_entity.dart';
import 'package:estudo_flutter/presentation/posts/widgets/post_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('PostListTile exibe título e corpo do post', (WidgetTester tester) async {
    const post = PostEntity(
      id: 1,
      title: 'Título do Post',
      body: 'Corpo do post para teste.',
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PostListTile(post: post),
        ),
      ),
    );
    expect(find.text('Título do Post'), findsOneWidget);
    expect(find.text('Corpo do post para teste.'), findsOneWidget);
  });
}
