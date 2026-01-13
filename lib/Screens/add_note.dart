import 'package:flutter/material.dart';
import 'package:my_diary_app/Model/notes.dart';
import 'package:my_diary_app/Repository/note_repository.dart';

class AddNote extends StatefulWidget {
  final  Note? note;
  const AddNote({super.key, this.note});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  TextEditingController titleController = TextEditingController();
  TextEditingController detailController = TextEditingController();

@override
  void initState() {
    if (widget.note != null) {
      titleController.text = widget.note!.title;
      detailController.text = widget.note!.description;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Note'),
        centerTitle: true,
        actions: [
          widget.note != null ?
           IconButton(onPressed: (){
             showDialog(context: context, builder:(context) {
               return AlertDialog(
                 backgroundColor: Colors.green[50],
                title: const Text('Delete Note',style: TextStyle(color: Colors.black),),
                content: const Text('Are you sure you want to delete this note?',style: TextStyle(color: Colors.black54),),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      _deleteNote();
                    },
                    child: const Text('Delete'),
                  ),
                ],
               );
             });
           },
          icon: const Icon(Icons.delete_outlined),
          ): const SizedBox(),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: widget.note == null ? _insertNote : _updateNote,
          ),
        ],
      ),
      body: Column(
        
        children: [
          Padding(padding:  EdgeInsets.only(top: 15.0)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
                
              controller: titleController,
              decoration: InputDecoration(
                
                hintText: 'Title',
                contentPadding: EdgeInsets.all(15.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),
          SizedBox(height: 15.0),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: detailController,
                decoration: InputDecoration(
                  hintText: 'Detail',
                  contentPadding: EdgeInsets.all(15.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                maxLines: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _insertNote() async {
    // Your code to insert a note goes here
    final note = Note(
      title: titleController.text,
      description: detailController.text,
      createdAt: DateTime.now(),
    );
    await NoteRepository.insert(note: note);
  }


  _updateNote() async {
    // Your code to update a note goes here
    final note = Note(
      id: widget.note!.id!,
      title: titleController.text.trim(),
      description: detailController.text.trim(),
      createdAt: widget.note!.createdAt,
    );
    await NoteRepository.update(note: note);
  }

  _deleteNote() async {

      await NoteRepository.delete(id: widget.note!.id!, note: widget.note!);
      // ignore: use_build_context_synchronously
      Navigator.pop(context); // Close the dialog
    
  }
}
