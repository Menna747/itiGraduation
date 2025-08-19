import 'package:flutter_bloc/flutter_bloc.dart';

enum NavigationEvent { home, todo, profile }

class NavigationBloc extends Bloc<NavigationEvent, int> {
  NavigationBloc() : super(0) {
    on<NavigationEvent>((event, emit) {
      switch (event) {
        case NavigationEvent.home:
          emit(0);
          break;
        case NavigationEvent.todo:
          emit(1);
          break;
        case NavigationEvent.profile:
          emit(2);
          break;
      }
    });
  }
}
