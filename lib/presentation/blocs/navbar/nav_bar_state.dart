part of 'nav_bar_bloc.dart';

class NavBarState extends Equatable {
  final int currentIndex;

  const NavBarState({required this.currentIndex});

  @override
  List<Object> get props => [currentIndex];
}
