import 'package:equatable/equatable.dart';

abstract class HomeToggleEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SearchToggleEvent extends HomeToggleEvent {
  final bool isActive;
  SearchToggleEvent(this.isActive);
  
  @override
  List<Object?> get props =>[isActive];
}

class FilterToggleEvent extends HomeToggleEvent {
  
}



abstract class NavigationEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NavigationItemSelectedEvent extends NavigationEvent {
  final int index;
  NavigationItemSelectedEvent(this.index);

  @override
  List<Object?> get props => [index];
}

