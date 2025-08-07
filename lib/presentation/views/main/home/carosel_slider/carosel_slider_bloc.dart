import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'carosel_slider_event.dart';
part 'carosel_slider_state.dart';

class CaroselSliderBloc extends Bloc<CaroselSliderEvent, CaroselSliderState> {
  CaroselSliderBloc() : super(const LoadCaroselSliderState()) {
    on<loadCaroselSliderEvent>(_onLoad);
  }

  Future<void> _onLoad(
      loadCaroselSliderEvent event, Emitter<CaroselSliderState> emit) async {
    emit(const LoadCaroselSliderState(isLoading: true));

    try {
      await Future.delayed(const Duration(seconds: 2));

      final images = [
        'https://images.pexels.com/photos/1054777/pexels-photo-1054777.jpeg',
        'https://images.pexels.com/photos/33307530/pexels-photo-33307530.jpeg',
        'https://images.pexels.com/photos/33313980/pexels-photo-33313980.jpeg',
      ];
      emit(LoadCaroselSliderState(images: images));
    } catch (e) {
      emit(const LoadCaroselSliderState(error: 'Failed to load'));
    }
  }
}
