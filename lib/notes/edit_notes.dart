import 'dart:io';

import 'package:course_php/componets/customtextform.dart';
import 'package:course_php/componets/vaild.dart';
import 'package:course_php/core/constants/app_links.dart';
import 'package:course_php/features/notes/cubit/notes_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class EditNotes extends StatefulWidget {
  final dynamic notes;
  const EditNotes({super.key, this.notes});

  @override
  State<EditNotes> createState() => _EditNotesState();
}

/// StatefulWidget is kept here only to manage local UI state (picked image).
/// All business logic is handled by NotesCubit.
class _EditNotesState extends State<EditNotes> {
  final GlobalKey<FormState> formstate = GlobalKey<FormState>();
  final TextEditingController title = TextEditingController();
  final TextEditingController content = TextEditingController();

  File? myfile;

  @override
  void initState() {
    title.text = widget.notes['notes_title'];
    content.text = widget.notes['notes_content'];
    super.initState();
  }

  Future<void> pickImage(ImageSource source) async {
    final XFile? xfile = await ImagePicker().pickImage(source: source);
    if (xfile != null) {
      setState(() => myfile = File(xfile.path));
    }
    if (!mounted) return;
    Navigator.of(context).pop();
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
          appBar: AppBar(title: const Text('Edit Notes')),
          body: state is NotesLoading
              ? const Center(child: CircularProgressIndicator())
              : Container(
                  padding: const EdgeInsets.all(15),
                  child: Form(
                    key: formstate,
                    child: ListView(
                      children: [
                        /// Title
                        CustomtextformSign(
                          hint: 'Title',
                          myController: title,
                          valid: (val) => validInput(val!, 5, 50),
                        ),

                        const SizedBox(height: 15),

                        /// Content
                        CustomtextformSign(
                          hint: 'Content',
                          myController: content,
                          valid: (val) => validInput(val!, 5, 500),
                        ),

                        const SizedBox(height: 20),

                        /// Change image button
                        MaterialButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) => SizedBox(
                                height: 150,
                                child: Column(
                                  children: [
                                    const SizedBox(height: 15),
                                    InkWell(
                                      onTap: () =>
                                          pickImage(ImageSource.gallery),
                                      child: const Padding(
                                        padding: EdgeInsets.all(15),
                                        child: Text(
                                          "Change Image From Gallery",
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      ),
                                    ),
                                    const Divider(),
                                    InkWell(
                                      onTap: () =>
                                          pickImage(ImageSource.camera),
                                      child: const Padding(
                                        padding: EdgeInsets.all(15),
                                        child: Text(
                                          "Change Image From Camera",
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          color: Colors.orange,
                          textColor: Colors.white,
                          child: const Text("Change Image"),
                        ),

                        const SizedBox(height: 15),

                        /// Image display
                        if (myfile != null)
                          Image.file(myfile!, height: 150)
                        else
                          Image.network(
                            "$kImageBaseUrl${widget.notes['notes_image']}",
                            height: 150,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.image_not_supported,
                                size: 80,
                              );
                            },
                          ),

                        const SizedBox(height: 30),

                        /// Save button
                        MaterialButton(
                          onPressed: () {
                            if (formstate.currentState!.validate()) {
                              context.read<NotesCubit>().editNote(
                                    noteId: widget.notes['notes_id'].toString(),
                                    title: title.text,
                                    content: content.text,
                                    image: myfile,
                                  );
                            }
                          },
                          color: Colors.blue,
                          textColor: Colors.white,
                          child: const Text('Save Changes'),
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
