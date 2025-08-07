part of 'carosel_slider_bloc.dart';

abstract class CaroselSliderState extends Equatable {
  const CaroselSliderState();

  @override
  List<Object> get props => [];
}

final class CaroselSliderInitial extends CaroselSliderState {}

class LoadCaroselSliderState extends CaroselSliderState {
  final List<String> images;
  final bool isLoading;
  final String error;

  const LoadCaroselSliderState(
      {this.images = const [], this.isLoading = false, this.error = ''});

  LoadCaroselSliderState copyWith(
      {List<String>? images, bool? isLoading, String? error}) {
    return LoadCaroselSliderState(
        images: images ?? this.images,
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error);
  }

  @override
  List<Object> get props => [images, isLoading, error];
}
