import 'dart:io';

import 'package:course_php/componets/customtextform.dart';
import 'package:course_php/componets/vaild.dart';
import 'package:course_php/features/notes/cubit/notes_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddNotes extends StatefulWidget {
  const AddNotes({super.key});

  @override
  State<AddNotes> createState() => _AddNotesState();
}

/// StatefulWidget is kept here only to manage local UI state (picked image).
/// All business logic is handled by NotesCubit.
class _AddNotesState extends State<AddNotes> {
  File? myfile;
  final GlobalKey<FormState> formstate = GlobalKey<FormState>();
  final TextEditingController title = TextEditingController();
  final TextEditingController content = TextEditingController();

  Future<void> pickImage(ImageSource source) async {
    final XFile? xfile = await ImagePicker().pickImage(source: source);
    if (xfile != null) {
      setState(() => myfile = File(xfile.path));
    }
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    title.dispose();
    content.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotesCubit, NotesState>(
      listener: (context, state) {
        if (state is NoteOperationSuccess) {
          Navigator.of(context).pushReplacementNamed('/home');
        } else if (state is NotesError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Add Notes')),
          body: state is NotesLoading
              ? const Center(child: CircularProgressIndicator())
              : Padding(
                  padding: const EdgeInsets.all(15),
                  child: Form(
                    key: formstate,
                    child: ListView(
                      children: [
                        CustomtextformSign(
                          hint: 'Title',
                          myController: title,
                          valid: (val) => validInput(val!, 5, 50),
                        ),
                        const SizedBox(height: 15),
                        CustomtextformSign(
                          hint: 'Content',
                          myController: content,
                          valid: (val) => validInput(val!, 5, 500),
                        ),
                        const SizedBox(height: 15),
                        MaterialButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (_) => SizedBox(
                                height: 150,
                                child: Column(
                                  children: [
                                    ListTile(
                                      leading: const Icon(Icons.photo),
                                      title: const Text("Gallery"),
                                      onTap: () =>
                                          pickImage(ImageSource.gallery),
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.camera_alt),
                                      title: const Text("Camera"),
                                      onTap: () =>
                                          pickImage(ImageSource.camera),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          color: Colors.blue,
                          textColor: Colors.white,
                          child: const Text('Choose Image'),
                        ),
                        if (myfile != null) ...[
                          const SizedBox(height: 10),
                          Image.file(myfile!, height: 150),
                        ],
                        const SizedBox(height: 25),
                        MaterialButton(
                          onPressed: () {
                            if (formstate.currentState!.validate()) {
                              context.read<NotesCubit>().addNote(
                                    title: title.text,
                                    content: content.text,
                                    image: myfile,
                                  );
                            }
                          },
                          color: Colors.blue,
                          textColor: Colors.white,
                          child: const Text('Add Notes'),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
