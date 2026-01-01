import 'package:final_year_project/features/home/presentation/bloc/home_events.dart';
import 'package:final_year_project/features/home/presentation/bloc/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeToggleBloc extends Bloc<HomeToggleEvent,HomeToggleState >{
  HomeToggleBloc() : super(const HomeToggleState()){
    on<SearchToggleEvent>((event, emit) {
      emit(state.copyWith(isSearchFocused: event.isActive));
    });
    on<FilterToggleEvent>((event, emit) {
      emit(state.copyWith(isFilterActive: !state.isFilterActive));
    });
  }
  


}

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(const NavigationState()) {
    on<NavigationItemSelectedEvent>((event, emit) {
      emit(state.copyWith(selectedIndex: event.index));
    });
  }
}
