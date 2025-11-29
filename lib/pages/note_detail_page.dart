import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../cubit/notes_cubit.dart';
import '../models/note.dart';

class NoteDetailPage extends StatefulWidget {
  final Note note;
  const NoteDetailPage({Key? key, required this.note}) : super(key: key);

  @override
  _NoteDetailPageState createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  late TextEditingController _titleController;
  late TextEditingController _textController;
  late bool _completed;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _textController = TextEditingController(text: widget.note.text);
    _completed = widget.note.completed;
  }

  void _saveNote() {
    final newTitle = _titleController.text.trim();
    final newText = _textController.text.trim();
    if (newTitle.isNotEmpty && newText.isNotEmpty) {
      context.read<NotesCubit>().updateWithCompleted(
        widget.note.id,
        newTitle,
        newText,
        _completed,
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'Edit Note',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.indigo[900],
          ),
        ),
        elevation: 1,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.indigo[900]),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            color: Colors.indigo[900],
            onPressed: _saveNote,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline),
            color: Colors.red[700],
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text('Delete this note?'),
                  content: Text('Are you sure you want to delete this note?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(false),
                      child: Text('No'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(ctx).pop(true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          228,
                          149,
                          149,
                        ),
                      ),
                      child: Text('Yes'),
                    ),
                  ],
                ),
              );
              if (confirmed == true) {
                context.read<NotesCubit>().delete(widget.note.id);
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.indigo),
                  ),
                ),
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _textController,
                decoration: InputDecoration(
                  labelText: 'Note',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.indigo),
                  ),
                ),
                maxLines: null,
                style: GoogleFonts.poppins(fontSize: 16),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _completed,
                    onChanged: (val) {
                      setState(() {
                        _completed = val ?? false;
                      });
                    },
                    activeColor: Colors.indigo,
                  ),
                  Text('Completed', style: GoogleFonts.poppins(fontSize: 16)),
                ],
              ),
              SizedBox(height: 8),
              Text(
                'Created: ${DateFormat('MMM d, yyyy h:mm a').format(DateTime.fromMillisecondsSinceEpoch(widget.note.createdAt).toLocal())}',
                style: GoogleFonts.poppins(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
