import 'package:equatable/equatable.dart';

abstract class ProductOptionState extends Equatable {
  final String? selectedColor;
  final String? selectedSize;
  final int quantity;

  const ProductOptionState({
    this.selectedColor,
    this.selectedSize,
    this.quantity = 1,
  });

  @override
  List<Object?> get props => [selectedColor, selectedSize, quantity];
}

class ProductOptionInitial extends ProductOptionState {
  const ProductOptionInitial({
    super.selectedColor,
    super.selectedSize,
    super.quantity,
  });

  ProductOptionInitial copyWith({
    String? selectedColor,
    String? selectedSize,
    int? quantity,
  }) {
    return ProductOptionInitial(
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      quantity: quantity ?? this.quantity,
    );
  }
}
