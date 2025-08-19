import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/utils/app_colors.dart';
import 'features/navigation/bloc/navigation_bloc.dart';
import 'features/todo/bloc/todo_bloc.dart';
import 'features/profile/bloc/theme_cubit.dart';
import 'features/auth/presentation/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NavigationBloc()),
        BlocProvider(create: (_) => ToDoBloc()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDark) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Student Project',
            theme: ThemeData(
              brightness: isDark ? Brightness.dark : Brightness.light,
              primaryColor: AppColors.pink,
              appBarTheme: AppBarTheme(
                backgroundColor: AppColors.pink,
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.pink,
                ),
              ),
            ),
            home: LoginScreen(),
          );
        },
      ),
    );
  }
}
