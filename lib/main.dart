import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cubit/notes_cubit.dart';
import 'repositories/notes_repository.dart';
import 'pages/notes_page.dart';

void main() {
  final repo = NotesRepository();
  runApp(MyApp(repository: repo));
}

class MyApp extends StatelessWidget {
  final NotesRepository repository;
  const MyApp({Key? key, required this.repository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes Cubit Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: Colors.grey[100],
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      home: BlocProvider(
        create: (_) => NotesCubit(repository: repository)..load(),
        child: NotesPage(),
      ),
    );
  }
}
