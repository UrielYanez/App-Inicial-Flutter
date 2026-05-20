import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {
  static const String name = 'button-screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Botones')),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Regresar'),
        icon: Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () => context.pop(),
      ),
      body: _ButtonsView(),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, child: Text('Elevated Button')),

            ElevatedButton(
              onPressed: null,
              child: Text('Elevated Button Disabled'),
            ),

            ElevatedButton.icon(
              onPressed: () {},
              label: Text('Elevated Button with Icon'),
              icon: Icon(Icons.access_alarm_rounded),
            ),

            FilledButton(onPressed: () {}, child: Text('Filled Button')),

            FilledButton.icon(
              onPressed: () {},
              label: Text('Filled Button with Icon'),
              icon: Icon(Icons.terminal),
            ),

            OutlinedButton(onPressed: () {}, child: Text('Outlined Button')),

            OutlinedButton.icon(
              onPressed: () {},
              label: Text('Outlined Button with Icon'),
              icon: Icon(Icons.accessibility_new),
            ),

            TextButton(onPressed: () {}, child: Text('Text Button')),

            TextButton.icon(
              onPressed: () {},
              label: Text('Text Button with Icon'),
              icon: Icon(Icons.info),
            ),

            IconButton(onPressed: () {}, icon: Icon(Icons.minimize)),

            IconButton(
              onPressed: () {},
              icon: Icon(Icons.minimize),
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(colors.primary),
                iconColor: WidgetStatePropertyAll(Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
