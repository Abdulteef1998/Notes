import 'package:course_php/componets/card_notes.dart';
import 'package:course_php/features/notes/cubit/notes_cubit.dart';
import 'package:course_php/model/note_model.dart';
import 'package:course_php/notes/edit_notes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ViewNotes extends StatefulWidget {
  const ViewNotes({super.key});

  @override
  State<ViewNotes> createState() => _ViewNotesState();
}

class _ViewNotesState extends State<ViewNotes> {
  @override
  void initState() {
    super.initState();
    context.read<NotesCubit>().fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (ctx, state) {
        return Scaffold(
          appBar: AppBar(title: const Text("View Notes")),
          body: state is NotesLoading
              ? const Center(child: CircularProgressIndicator())
              : state is NotesLoaded && state.notes.isEmpty
                  ? const Center(child: Text("No Data"))
                  : state is NotesLoaded
                      ? ListView.builder(
                          itemCount: state.notes.length,
                          itemBuilder: (ctx2, index) {
                            return CardNotes(
                              noteModel: NoteModel.fromJson(state.notes[index]),
                              onTap: () async {
                                await Navigator.of(ctx2).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditNotes(notes: state.notes[index]),
                                  ),
                                );
                                if (!ctx2.mounted) return;
                                ctx2
                                    .read<NotesCubit>()
                                    .fetchNotes(); // Refresh after edit
                              },
                              onDelete: () {
                                ctx2.read<NotesCubit>().deleteNote(
                                      noteId: state.notes[index]['notes_id']
                                          .toString(),
                                    );
                              },
                            );
                          },
                        )
                      : const SizedBox.shrink(),
        );
      },
    );
  }
}
