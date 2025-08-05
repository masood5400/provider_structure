import 'package:flutter/material.dart';

import '../base_page.dart';
import 'page_a_provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return BasePage(
      createProvider: (_) => PageAProvider(),
      onReady: (provider) => provider.setInitial(9),
      onEvent: (context, message) {},
      successBuilder: (context, provider) {
        print('Page A Active: ${ModalRoute.of(context)?.isCurrent}');
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(title),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('You have pushed the button this many times:'),
                Text(
                  '${provider.counter}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/pageB');
                  },
                  child: const Text('Next Counter Page'),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: provider.incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
