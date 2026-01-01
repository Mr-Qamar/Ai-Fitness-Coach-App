import 'package:equatable/equatable.dart';

class HomeToggleState  extends Equatable {
  final bool isFilterActive;
  final bool isSearchFocused;

  const HomeToggleState({
    this.isFilterActive = false,
    this.isSearchFocused = false,
  });

  HomeToggleState copyWith({
    bool? isFilterActive,
    bool? isSearchFocused,
  }) {
    return HomeToggleState(
      isFilterActive: isFilterActive ?? this.isFilterActive,
      isSearchFocused: isSearchFocused ?? this.isSearchFocused,
    );
  }
  
  @override

  List<Object?> get props => [isFilterActive, isSearchFocused];
}




class NavigationState extends Equatable {
  final int selectedIndex;

  const NavigationState({this.selectedIndex = 0});

  NavigationState copyWith({int? selectedIndex}) {
    return NavigationState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
  
  @override
  List<Object?> get props => [selectedIndex];
}

