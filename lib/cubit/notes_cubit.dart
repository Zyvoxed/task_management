import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note.dart';
import '../repositories/notes_repository.dart';

class NotesCubit extends Cubit<List<Note>> {
  final NotesRepository repository;
  NotesCubit({required this.repository}) : super([]);

  void _saveToStorage(List<Note> notes) {
    repository.save(notes);
  }

  Future<void> load() async {
    final notes = await repository.load();
    emit(notes);
  }

  void add(String title, String text) {
    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      text: text,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );

    final newList = List<Note>.from(state)..add(note);
    emit(newList);
    _saveToStorage(newList);
  }

  void updateWithCompleted(
    String id,
    String newTitle,
    String newText,
    bool completed,
  ) {
    final index = state.indexWhere((note) => note.id == id);
    if (index != -1) {
      final updatedNote = state[index].copyWith(
        title: newTitle,
        text: newText,
        completed: completed,
      );
      final newList = List<Note>.from(state)..[index] = updatedNote;
      emit(newList);
      _saveToStorage(newList);
    }
  }

  void toggleComplete(String id) {
    final index = state.indexWhere((note) => note.id == id);
    if (index != -1) {
      final updatedNote = state[index].copyWith(
        completed: !state[index].completed,
      );
      final newList = List<Note>.from(state)..[index] = updatedNote;
      emit(newList);
      _saveToStorage(newList);
    }
  }

  void delete(String id) {
    final newList = state.where((note) => note.id != id).toList();
    emit(newList);
    _saveToStorage(newList);
  }

  Future<void> clearAll() async {
    emit([]);
    _saveToStorage([]);
  }
}
