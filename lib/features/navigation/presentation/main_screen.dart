import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../home/presentation/home_screen.dart';
import '../../todo/presentation/todo_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../bloc/navigation_bloc.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, int>(
      builder: (context, index) {
        return Scaffold(
          body: IndexedStack(
            index: index,
            children: const [
              HomeScreen(),
              ToDoScreen(),
              ProfileScreen(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: index,
            onTap: (i) {
              if (i == 0) {
                context.read<NavigationBloc>().add(NavigationEvent.home);
              } else if (i == 1) {
                context.read<NavigationBloc>().add(NavigationEvent.todo);
              } else {
                context.read<NavigationBloc>().add(NavigationEvent.profile);
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.check), label: "ToDo"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
            ],
          ),
        );
      },
    );
  }
}
