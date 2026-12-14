import 'package:cupertino_ui/cupertino_ui.dart';

/// Synchronous provider — built on first read unless [Provider.provide]d in a scope.
///
/// ```dart
/// final controllerProvider = provider(
///   (c) => Controller(c(repositoryProvider)),
/// );
/// ```
Provider<T> provider<T extends Object>(T Function(BuildContext f) create) =>
    Provider<T>._(create);

/// Marker: no factory — must [Provider.provide] in [ProviderScope.overrides] after async init.
Provider<T> lazyProvider<T extends Object>() => Provider<T>._lazy();

class Provider<T extends Object> {
  Provider._(this._create) : lazy = false;

  Provider._lazy() : _create = null, lazy = true;

  final T Function(BuildContext f)? _create;
  final bool lazy;

  /// `notesStoreProvider(context)`
  T call(BuildContext context) => ProviderScope.of(context).read(this, context);

  /// Inject a ready instance (required for [lazyProvider], optional for [provider]).
  Override<T> provide(T value) => Override._(this, value);
}

class Override<T extends Object> {
  Override._(this.provider, this.value);

  final Provider provider;
  final T value;
}

/// `context.call(notesStoreProvider)`
extension ProviderContext on BuildContext {
  T call<T extends Object>(Provider<T> provider) => provider(this);
}

class ProviderContainer {
  ProviderContainer({this.parent, List<Override> overrides = const []}) {
    for (final o in overrides) {
      _cache[o.provider] = o.value;
    }
  }

  final ProviderContainer? parent;
  final Map<Provider, Object> _cache = {};

  T read<T extends Object>(Provider<T> provider, BuildContext context) {
    final cached = _cache[provider];
    if (cached is T) return cached;

    if (parent != null && parent!._cache.containsKey(provider)) {
      return parent!.read(provider, context);
    }

    if (provider.lazy) {
      throw StateError(
        'Lazy provider for $T was not provided. '
        'Register it in ProviderScope overrides after async init.',
      );
    }

    final create = provider._create;
    if (create == null) {
      throw StateError('Provider for $T has no factory.');
    }

    final value = create(context);
    _cache[provider] = value;
    return value;
  }
}

/// Root / nested DI scope with optional overrides.
class ProviderScope extends StatefulWidget {
  const ProviderScope({
    super.key,
    this.overrides = const [],
    required this.child,
  });

  final List<Override> overrides;
  final Widget child;

  static ProviderContainer of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<_InheritedScope>();
    assert(scope != null, 'Wrap your app in ProviderScope.');
    return scope!.container;
  }

  @override
  State<ProviderScope> createState() => _ProviderScopeState();
}

class _ProviderScopeState extends State<ProviderScope> {
  ProviderContainer? _container;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final parentWidget = context
        .getElementForInheritedWidgetOfExactType<_InheritedScope>()
        ?.widget;
    final parent = parentWidget is _InheritedScope
        ? parentWidget.container
        : null;

    _container ??= ProviderContainer(
      parent: parent,
      overrides: widget.overrides,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedScope(
      container: _container!,
      child: widget.child,
    );
  }
}

class _InheritedScope extends InheritedWidget {
  const _InheritedScope({
    required this.container,
    required super.child,
  });

  final ProviderContainer container;

  @override
  bool updateShouldNotify(_InheritedScope oldWidget) =>
      !identical(container, oldWidget.container);
}