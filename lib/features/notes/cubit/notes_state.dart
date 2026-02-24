part of 'notes_cubit.dart';

abstract class NotesState {}

/// Initial / idle state.
class NotesInitial extends NotesState {}

/// API call in progress.
class NotesLoading extends NotesState {}

/// Notes list fetched successfully.
class NotesLoaded extends NotesState {
  final List notes;
  NotesLoaded(this.notes);
}

/// A CRUD operation (add/edit/delete) succeeded.
class NoteOperationSuccess extends NotesState {}

/// Any operation failed.
class NotesError extends NotesState {
  final String message;
  NotesError(this.message);
}
