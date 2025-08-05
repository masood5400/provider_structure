// فایل base_page.dart آپدیت شده

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// main.dart را برای دسترسی به routeObserver ایمپورت کنید
import 'exception_utils.dart';
import 'main.dart';
import 'base_provider.dart';

// SuccessBuilder and ErrorBuilder typedefs
typedef SuccessBuilder<T> = Widget Function(BuildContext context, T provider);
typedef ErrorBuilder<T> = Widget Function(BuildContext context, T provider, String? errorMessage);

class BasePage<T extends BaseProvider> extends StatefulWidget {
  /// Constructor parameters:
  /// [createProvider]: Function to create the provider instance.
  /// [onReady]: Callback when the provider is ready.
  /// [successBuilder]: Builder for the success state.
  /// [loadingWidget]: Widget to show while loading.
  /// [errorBuilder]: Builder for the error state.
  /// [onEvent]: Callback for events.
  final T Function(BuildContext) createProvider;
  final Function(T provider) onReady;
  final SuccessBuilder<T> successBuilder;
  final Widget? loadingWidget;
  final ErrorBuilder<T>? errorBuilder;
  final Function(BuildContext context, String message)? onEvent;

  const BasePage({
    Key? key,
    required this.createProvider,
    required this.onReady,
    required this.successBuilder,
    this.loadingWidget,
    this.errorBuilder,
    this.onEvent,
  }) : super(key: key);

  @override
  _BasePageState<T> createState() => _BasePageState<T>();
}

// mixin RouteAware را به State اضافه کنید
class _BasePageState<T extends BaseProvider> extends State<BasePage<T>> {
  late T _provider;
  StreamSubscription? _eventSubscription;

  @override
  void initState() {
    super.initState();
    _provider = widget.createProvider(context);

    if (widget.onEvent != null) {
      _eventSubscription = _provider.events.listen((message) {
        if (ModalRoute.of(context)?.isCurrent ?? false) {
          // فقط اگر صفحه فعال است رویداد را نشان بده
          ExceptionUtils.handleException(context, message);
          widget.onEvent!(context, message);
        }
      });
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onReady(_provider);
    });
  }

  // متد didChangeDependencies برای اشتراک گرفتن در RouteObserver
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    // لغو اشتراک
    _eventSubscription?.cancel();
    _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _provider,
      child: Consumer<T>(
        builder: (context, provider, child) {
          // <<<< مهم‌ترین بخش برای بهینه‌سازی >>>>
          // اگر صفحه در پس‌زمینه است، یک ویجت خالی و بی‌هزینه رندر کن
          if (!(ModalRoute.of(context)?.isCurrent ?? false)) {
            return const SizedBox.shrink();
          }

          // اگر صفحه فعال است، منطق قبلی را اجرا کن
          switch (provider.state) {
            case ViewState.loading:
            case ViewState.initial:
              return widget.loadingWidget ?? const Center(child: CircularProgressIndicator());
            case ViewState.error:
              // Error handling logic
              return Center(child: Text(provider.errorMessage ?? "Error"));
            case ViewState.success:
              return widget.successBuilder(context, provider);
          }
        },
      ),
    );
  }
}
