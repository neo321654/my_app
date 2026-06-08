import 'package:equatable/equatable.dart';

class OnboardingState extends Equatable {
  const OnboardingState({
    this.currentPage = 0,
    this.isLoading = false,
    this.isCompleted = false,
    this.hasError = false,
  });

  const OnboardingState.initial() : this();

  final int currentPage;
  final bool isLoading;
  final bool isCompleted;
  final bool hasError;

  OnboardingState copyWith({
    int? currentPage,
    bool? isLoading,
    bool? isCompleted,
    bool? hasError,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      isCompleted: isCompleted ?? this.isCompleted,
      hasError: hasError ?? this.hasError,
    );
  }

  @override
  List<Object?> get props => [currentPage, isLoading, isCompleted, hasError];
}
