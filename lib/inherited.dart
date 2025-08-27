import 'package:flutter/material.dart';


class CounterInherited extends InheritedWidget {
  final int counter;
  final VoidCallback increment;

  const CounterInherited({
    Key? key,
    required this.counter,
    required this.increment,
    required Widget child,
  }) : super(key: key, child: child);

  
  static CounterInherited of(BuildContext context) {
    final CounterInherited? result =
        context.dependOnInheritedWidgetOfExactType<CounterInherited>();
    assert(result != null, 'No CounterInherited found in context');
    return result!;
  }

  
  @override
  bool updateShouldNotify(CounterInherited oldWidget) {
    return oldWidget.counter != counter;
  }
}


class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CounterInherited(
      counter: _counter,
      increment: _increment,
      child: Scaffold(
        appBar: AppBar(title: const Text("InheritedWidget Example")),
        body: const Center(
          child: CounterText(),
        ),
        floatingActionButton: const IncrementButton(),
      ),
    );
  }
}


class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = CounterInherited.of(context);
    return Text(
      "Counter: ${inherited.counter}",
      style: const TextStyle(fontSize: 30),
    );
  }
}


class IncrementButton extends StatelessWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = CounterInherited.of(context);
    return FloatingActionButton(
      onPressed: inherited.increment,
      child: const Icon(Icons.add),
    );
  }
}


void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    ),
  );
}
