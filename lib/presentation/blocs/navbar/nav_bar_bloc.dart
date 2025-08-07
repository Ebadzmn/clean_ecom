import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'nav_bar_event.dart';
part 'nav_bar_state.dart';

class NavBarBloc extends Bloc<NavBarEvent, NavBarState> {
  NavBarBloc() : super(const NavBarState(currentIndex: 0)) {
    on<ChangeTabEvent>((event, emit) {
      emit(NavBarState(currentIndex: event.index));
    });
  }
}
