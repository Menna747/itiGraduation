import 'package:flutter_bloc/flutter_bloc.dart';

class ToDoEvent {
  final String task;
  ToDoEvent(this.task);
}

class ToggleEvent {
  final int index;
  ToggleEvent(this.index);
}

class ToDoState {
  final List<Map<String, dynamic>> todos;
  ToDoState(this.todos);
}

class ToDoBloc extends Bloc<dynamic, ToDoState> {
  ToDoBloc() : super(ToDoState([])) {
    on<ToDoEvent>((event, emit) {
      final updated = List<Map<String, dynamic>>.from(state.todos)
        ..add({"task": event.task, "done": false});
      emit(ToDoState(updated));
    });

    on<ToggleEvent>((event, emit) {
      final updated = List<Map<String, dynamic>>.from(state.todos);
      updated[event.index]["done"] = !updated[event.index]["done"];
      emit(ToDoState(updated));
    });
  }
}
