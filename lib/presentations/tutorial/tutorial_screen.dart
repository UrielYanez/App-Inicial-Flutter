import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;
  final Color background;

  SlideInfo({
    required this.title,
    required this.caption,
    required this.imageUrl,
    required this.background,
  });
}

final slides = <SlideInfo>[
  SlideInfo(
    title: 'Busca la comida',
    caption:
        'Lorem adipisicing laborum ad culpa sint culpa est et velit labore. Officia eu dolore tempor consectetur incididunt veniam laborum quis deserunt officia eiusmod do voluptate dolor. Reprehenderit amet nulla esse ut elit nisi veniam officia. Elit quis est id consectetur quis ipsum aliqua consequat fugiat enim aute dolore voluptate deserunt. Irure aliqua fugiat officia eu sint in fugiat dolore Lorem veniam adipisicing.',
    imageUrl: 'assets/images/1.png',
    background: Colors.purple[800]!,
  ),
  SlideInfo(
    title: 'Entrega rápida',
    caption:
        'Lorem adipisicing laborum ad culpa sint culpa est et velit labore. Officia eu dolore tempor consectetur incididunt veniam laborum quis deserunt officia eiusmod do voluptate dolor. Reprehenderit amet nulla esse ut elit nisi veniam officia. Elit quis est id consectetur quis ipsum aliqua consequat fugiat enim aute dolore voluptate deserunt. Irure aliqua fugiat officia eu sint in fugiat dolore Lorem veniam adipisicing.',
    imageUrl: 'assets/images/2.png',
    background: Colors.lightBlue[800]!,
  ),
  SlideInfo(
    title: 'Disfruta la comida',
    caption:
        'Lorem adipisicing laborum ad culpa sint culpa est et velit labore. Officia eu dolore tempor consectetur incididunt veniam laborum quis deserunt officia eiusmod do voluptate dolor. Reprehenderit amet nulla esse ut elit nisi veniam officia. Elit quis est id consectetur quis ipsum aliqua consequat fugiat enim aute dolore voluptate deserunt. Irure aliqua fugiat officia eu sint in fugiat dolore Lorem veniam adipisicing.',
    imageUrl: 'assets/images/3.png',
    background: Colors.amber[800]!,
  ),
];

class TutorialScreen extends StatefulWidget {
  static const String name = 'Tutorial Screen';

  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final pageController = PageController();
  bool endReached = false;

  @override
  void initState() {
    super.initState();

    pageController.addListener(() {
      final page = pageController.page ?? 0;

      if (!endReached && page >= (slides.length - 1.5)) {
        setState(() {
          endReached = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[800]!,
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            physics: BouncingScrollPhysics(),
            children: slides
                .map((slideData) => _Slide(slide: slideData))
                .toList(),
          ),

          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              onPressed: () => context.pop(),
              child: Text('Salir'),
            ),
          ),

          endReached
              ? Positioned(
                  bottom: 30,
                  right: 30,
                  child: FadeInRight(
                    from: 15,
                    delay: Duration(seconds: 1),
                    child: FilledButton(
                      onPressed: () => context.pop(),
                      child: Text('Comenzar'),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideInfo slide;

  const _Slide({required this.slide});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;

    return Container(
      color: slide.background,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FlutterLogo(size: 100),
              SizedBox(height: 20),
              Text(slide.title, style: titleStyle),
              SizedBox(height: 20),
              Align(child: Text(slide.caption, style: captionStyle)),
            ],
          ),
        ),
      ),
    );
  }
}
