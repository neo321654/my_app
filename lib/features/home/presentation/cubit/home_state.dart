import 'package:equatable/equatable.dart';

import '../../domain/entities/home_item.dart';

class HomeState extends Equatable {
  const HomeState({
    this.items = const [],
    this.isResetting = false,
    this.isExiting = false,
    this.isSubscriptionReset = false,
    this.isSessionCleared = false,
    this.hasError = false,
    this.errorMessage,
  });

  const HomeState.initial() : this();

  const HomeState.loaded(List<HomeItem> items) : this(items: items);

  final List<HomeItem> items;
  final bool isResetting;
  final bool isExiting;
  final bool isSubscriptionReset;
  final bool isSessionCleared;
  final bool hasError;
  final String? errorMessage;

  HomeState copyWith({
    List<HomeItem>? items,
    bool? isResetting,
    bool? isExiting,
    bool? isSubscriptionReset,
    bool? isSessionCleared,
    bool? hasError,
    String? errorMessage,
  }) {
    return HomeState(
      items: items ?? this.items,
      isResetting: isResetting ?? this.isResetting,
      isExiting: isExiting ?? this.isExiting,
      isSubscriptionReset: isSubscriptionReset ?? this.isSubscriptionReset,
      isSessionCleared: isSessionCleared ?? this.isSessionCleared,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        items,
        isResetting,
        isExiting,
        isSubscriptionReset,
        isSessionCleared,
        hasError,
        errorMessage,
      ];
}
