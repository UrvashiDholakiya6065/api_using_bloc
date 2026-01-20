import 'package:flutter/widgets.dart';

class BlocProvider<T> extends InheritedWidget {
  final T bloc;

  const BlocProvider({
    super.key,
    required this.bloc,
    required super.child,
  });

  static T of<T>(BuildContext context) {
    final provider =
    context.dependOnInheritedWidgetOfExactType<BlocProvider<T>>();
    assert(provider != null, 'BlocProvider not found in context');
    return provider!.bloc;
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) => false;
}
