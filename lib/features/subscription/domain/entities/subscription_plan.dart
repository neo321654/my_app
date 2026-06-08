import 'package:equatable/equatable.dart';

class SubscriptionPlan extends Equatable {
  const SubscriptionPlan({
    required this.id,
    required this.title,
    required this.price,
    required this.isPopular,
  });

  final String id;
  final String title;
  final String price;
  final bool isPopular;

  @override
  List<Object?> get props => [id, title, price, isPopular];
}
