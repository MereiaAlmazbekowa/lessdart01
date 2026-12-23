import 'package:flutter/material.dart';

void main() => runApp(const InstagramHomeworkApp());

class InstagramHomeworkApp extends StatelessWidget {
  const InstagramHomeworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram post',
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff262626)),
      ),
      home: const FeedScreen(),
    );
  }
}

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  static const ink = Color(0xff171717);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _topBar(),
            const Divider(height: 1, color: Color(0xffeeeeee)),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: const [InstagramPost()],
              ),
            ),
            _bottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _topBar() => SizedBox(
    height: 52,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          const Icon(Icons.camera_alt_outlined, size: 25, color: ink),
          const Spacer(),
          const Text(
            'Instagram',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 25,
              fontWeight: FontWeight.w600,
              letterSpacing: -1.1,
              color: ink,
            ),
          ),
          const Spacer(),
          Transform.rotate(
            angle: -0.5,
            child: const Icon(Icons.send_outlined, size: 24, color: ink),
          ),
        ],
      ),
    ),
  );

  Widget _bottomBar() => Container(
    height: 51,
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(top: BorderSide(color: Color(0xffeeeeee))),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Icon(Icons.home_filled, size: 26, color: ink),
        Icon(Icons.search, size: 27, color: ink),
        Icon(Icons.add_box_outlined, size: 25, color: ink),
        Icon(Icons.favorite_border, size: 26, color: ink),
        CircleAvatar(
          radius: 12,
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=96&h=96&fit=crop&crop=faces',
          ),
        ),
      ],
    ),
  );
}

class InstagramPost extends StatelessWidget {
  const InstagramPost({super.key});

  static const ink = Color(0xff171717);
  static const muted = Color(0xff8e8e8e);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _postHeader(),
        AspectRatio(
          aspectRatio: 0.91,
          child: Image.network(
            'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=1200&h=1320&fit=crop&crop=entropy&auto=format&q=88',
            fit: BoxFit.cover,
            loadingBuilder:
                (context, child, progress) =>
                    progress == null ? child : const _PhotoLoading(),
            errorBuilder: (context, error, stackTrace) => const _PhotoLoading(),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(13, 10, 14, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _actions(),
              const SizedBox(height: 8),
              const Text(
                '1 248 отметок «Нравится»',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: ink,
                ),
              ),
              const SizedBox(height: 5),
              const Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 14, height: 1.35, color: ink),
                  children: [
                    TextSpan(
                      text: 'maria.travels ',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextSpan(
                      text:
                          'Там, где горы встречаются с небом — хочется остановить время 🏔️',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Посмотреть все 38 комментариев',
                style: TextStyle(fontSize: 14, color: muted),
              ),
              const SizedBox(height: 5),
              const Text(
                '2 ЧАСА НАЗАД',
                style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 0.35,
                  color: muted,
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }

  Widget _postHeader() => SizedBox(
    height: 58,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 39,
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Color(0xfff9ce34),
                  Color(0xffee2a7b),
                  Color(0xff6228d7),
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 17,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=120&h=120&fit=crop&crop=faces',
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'maria.travels',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: ink,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Иссык-Куль, Кыргызстан',
                  style: TextStyle(fontSize: 11, color: ink),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, size: 25, color: ink),
        ],
      ),
    ),
  );

  Widget _actions() => const Row(
    children: [
      Icon(Icons.favorite_border, size: 27, color: ink),
      SizedBox(width: 15),
      Icon(Icons.mode_comment_outlined, size: 25, color: ink),
      SizedBox(width: 15),
      Icon(Icons.send_outlined, size: 24, color: ink),
      Spacer(),
      Icon(Icons.bookmark_border, size: 26, color: ink),
    ],
  );
}

class _PhotoLoading extends StatelessWidget {
  const _PhotoLoading();

  @override
  Widget build(BuildContext context) => Container(
    color: const Color(0xffdce6e9),
    child: const Center(
      child: Icon(Icons.landscape_outlined, size: 54, color: Color(0xff91a8ad)),
    ),
  );
}
