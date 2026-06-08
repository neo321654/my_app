import 'package:equatable/equatable.dart';

import '../../domain/entities/home_item.dart';

class HomeState extends Equatable {
  const HomeState({
    this.items = const [],
    this.isResetting = false,
    this.isSubscriptionReset = false,
    this.hasError = false,
  });

  const HomeState.initial() : this();

  const HomeState.loaded(List<HomeItem> items) : this(items: items);

  final List<HomeItem> items;
  final bool isResetting;
  final bool isSubscriptionReset;
  final bool hasError;

  HomeState copyWith({
    List<HomeItem>? items,
    bool? isResetting,
    bool? isSubscriptionReset,
    bool? hasError,
  }) {
    return HomeState(
      items: items ?? this.items,
      isResetting: isResetting ?? this.isResetting,
      isSubscriptionReset: isSubscriptionReset ?? this.isSubscriptionReset,
      hasError: hasError ?? this.hasError,
    );
  }

  @override
  List<Object?> get props =>
      [items, isResetting, isSubscriptionReset, hasError];
}
