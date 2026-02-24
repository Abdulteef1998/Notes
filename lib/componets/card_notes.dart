import 'package:course_php/model/note_model.dart';
import 'package:flutter/material.dart';

class CardNotes extends StatelessWidget {
  final void Function() onTap;
  final NoteModel noteModel;
  final void Function() onDelete;
  const CardNotes({
    super.key,
    required this.onTap,
    required this.noteModel,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Image.network(
                "http://10.0.2.2:8081/coursephp/upload/${noteModel.notesImage}",
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 50);
                },
              ),
            ),
            Expanded(
              flex: 2,
              child: ListTile(
                title: Text('${noteModel.notesTitle}'),
                subtitle: Text('${noteModel.notesContent}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: onDelete,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
