import 'package:flutter/material.dart';

import '../base_page.dart';
import 'page_b_provider.dart';

class PageB extends StatelessWidget {
  const PageB({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return BasePage(
      createProvider: (_) => PageBProvider(),
      onReady: (provider) => provider.setInitial(17),
      successBuilder: (context, provider) {
        print('Page B Active: ${ModalRoute.of(context)?.isCurrent}');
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
                    Navigator.pop(context);
                  },
                  child: const Text('Previous Counter Page'),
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
