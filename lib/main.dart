import 'package:course_php/auth/login.dart';
import 'package:course_php/auth/signip.dart';
import 'package:course_php/auth/success.dart';
import 'package:course_php/features/auth/cubit/auth_cubit.dart';
import 'package:course_php/features/notes/cubit/notes_cubit.dart';
import 'package:course_php/home.dart';
import 'package:course_php/notes/add_notes.dart';
import 'package:course_php/notes/edit_notes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final String initialRoute =
      prefs.getString('id') == null ? '/login' : '/home';
  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => NotesCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: initialRoute,
        routes: {
          '/signup': (context) => const Signup(),
          '/login': (context) => const Login(),
          '/home': (context) => const Home(),
          '/success': (context) => const Success(),
          '/add_notes': (context) => const AddNotes(),
          '/edit_notes': (context) => const EditNotes(),
        },
      ),
    );
  }
}
