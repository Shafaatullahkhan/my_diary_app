import 'package:flutter/material.dart';

import 'package:my_diary_app/Repository/note_repository.dart';
import 'package:my_diary_app/Screens/add_note.dart';
import 'package:my_diary_app/widgets/item_note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Diary',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {});
            },
          ),  
        ],
      ),

      body: FutureBuilder(
        future: NoteRepository.getNotes(),
         builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if(snapshot.data == null || snapshot.data!.isEmpty){
              return const Center(
                child: Text('No Notes Available. Please add some notes.'),
              );
            }
           return ListView(
            padding: const EdgeInsets.all(15.0),
            children: [
              for (var note in snapshot.data!) ItemNote(note: note),
            ],
           );
           } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
        }
          },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AddNote() 
           
          ));
        },

        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}