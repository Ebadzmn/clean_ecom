import 'package:equatable/equatable.dart';

abstract class ProductOptionEvent extends Equatable {
  const ProductOptionEvent();

  @override
  List<Object> get props => [];
}

class SelectColor extends ProductOptionEvent {
  final String color;

  const SelectColor(this.color);

  @override
  List<Object> get props => [color];
}

class SelectSize extends ProductOptionEvent {
  final String size;

  const SelectSize(this.size);

  @override
  List<Object> get props => [size];
}

class IncreamentQuantity extends ProductOptionEvent {}

class DecreamentQuantity extends ProductOptionEvent {}
