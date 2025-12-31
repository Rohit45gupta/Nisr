import 'package:flutter/material.dart';
import 'note_skeleton.dart';

class NotesHomeScreen extends StatefulWidget {
  const NotesHomeScreen({super.key});

  @override
  State<NotesHomeScreen> createState() => _NotesHomeScreenState();
}

class _NotesHomeScreenState extends State<NotesHomeScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    await Future.delayed(const Duration(seconds: 3)); // simulate API delay
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      body: isLoading
          ? const NoteSkeleton() // 👈 show skeleton while loading
          : ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => ListTile(
          title: Text('Note ${index + 1}'),
          subtitle: const Text('This is a loaded note.'),
        ),
      ),
    );
  }
}
