import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(

    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CommentApp());
}

class CommentApp extends StatelessWidget {
  const CommentApp({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      home: CommentPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CommentPage extends StatefulWidget {
  const CommentPage({super.key});

  @override
  State<CommentPage> createState() => _CommentPageState();
}

class _CommentPageState extends State<CommentPage> {
  final TextEditingController _controller = TextEditingController();
  final CollectionReference _commentsRef =
  FirebaseFirestore.instance.collection('comments');

  late final Stream<QuerySnapshot> _commentsStream;

  @override
  void initState() {
    super.initState();
    _commentsStream = _commentsRef

        .orderBy('createdAt', descending: true)
        .snapshots();


  }

  Future<void> _addComment() async {
    final String text = _controller.text.trim();
    if (text.isEmpty) return;


    _controller.clear();

    try {
      await _commentsRef.add({
        'text': text,

        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Failed to send message: $e')),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Comment List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter a comment',
                      border: OutlineInputBorder(),
                    ), onSubmitted: (_) => _addComment(),),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addComment,

                  child: const Text('Send'),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _commentsStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(

                    child: Text('Error loading comments: ${snapshot.error}'),
                  );
                }


                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final List<QueryDocumentSnapshot> docs =
                    snapshot.data?.docs ?? [];


                return ListView.builder(
                  itemCount: docs.length,
                  reverse: true,
                  itemBuilder: (context, index) {
                    final Map<String, dynamic> data =
                    docs[index].data() as Map<String, dynamic>;
                    final String commentText = data['text'] ?? '';

                    return ListTile(
                      leading: const Icon(Icons.comment), title: Text(commentText),
                    );},
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}