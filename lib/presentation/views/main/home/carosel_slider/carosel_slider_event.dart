part of 'carosel_slider_bloc.dart';

abstract class CaroselSliderEvent extends Equatable {
  const CaroselSliderEvent();

  @override
  List<Object> get props => [];
}

class loadCaroselSliderEvent extends CaroselSliderEvent {}
