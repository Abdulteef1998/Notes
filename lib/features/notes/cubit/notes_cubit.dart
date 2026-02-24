import 'dart:io';

import 'package:course_php/features/notes/data/notes_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notes_state.dart';

/// Manages all notes CRUD state.
class NotesCubit extends Cubit<NotesState> {
  final NotesService _notesService = NotesService();

  NotesCubit() : super(NotesInitial());

  // ─── Fetch Notes ─────────────────────────────────────────
  Future<void> fetchNotes() async {
    emit(NotesLoading());
    final userId = await _notesService.getUserId();
    final response = await _notesService.fetchNotes(userId: userId ?? '');

    if (response['status'] == 'success') {
      emit(NotesLoaded(response['data']));
    } else {
      emit(NotesLoaded([]));
    }
  }

  // ─── Add Note ────────────────────────────────────────────
  Future<void> addNote({
    required String title,
    required String content,
    File? image,
  }) async {
    emit(NotesLoading());
    final userId = await _notesService.getUserId();
    final response = await _notesService.addNote(
      title: title,
      content: content,
      userId: userId ?? '0',
      image: image,
    );

    if (response['status'] == 'success') {
      emit(NoteOperationSuccess());
    } else {
      emit(NotesError(response['message'] ?? 'فشل في إضافة الملاحظة'));
    }
  }

  // ─── Edit Note ───────────────────────────────────────────
  Future<void> editNote({
    required String noteId,
    required String title,
    required String content,
    File? image,
  }) async {
    emit(NotesLoading());
    final response = await _notesService.editNote(
      noteId: noteId,
      title: title,
      content: content,
      image: image,
    );

    if (response['status'] == 'success') {
      emit(NoteOperationSuccess());
    } else {
      emit(NotesError('حدث خطأ أثناء التعديل'));
    }
  }

  // ─── Delete Note ─────────────────────────────────────────
  Future<void> deleteNote({required String noteId}) async {
    final response = await _notesService.deleteNote(noteId: noteId);
    if (response['status'] == 'success') {
      fetchNotes(); // Refresh list after deletion
    }
  }
}
