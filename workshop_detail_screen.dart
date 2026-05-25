import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/workshop.dart';
import '../../../../core/shared_widgets/paper_card.dart';
import '../../../../core/shared_widgets/notebook_field.dart';
import '../../../../app/constants/theme.dart';

class WorkshopDetailScreen extends StatefulWidget {
  final WorkshopModel workshop;
  const WorkshopDetailScreen({Key? key, required this.workshop}) : super(key: key);

  @override
  State<WorkshopDetailScreen> createState() => _WorkshopDetailScreenState();
}

class _WorkshopDetailScreenState extends State<WorkshopDetailScreen> {
  final Map<String, TextEditingController> _controllers = {};
  final String? _uid = FirebaseAuth.instance.currentUser?.uid;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    for (var q in widget.workshop.questions) {
      _controllers[q.id] = TextEditingController();
    }
    _loadPreviousAnswers();
  }

  void _loadPreviousAnswers() async {
    if (_uid == null) return;
    try {
      var doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(_uid)
          .collection('workshops')
          .doc(widget.workshop.id)
          .get();
      
      if (doc.exists && doc.data() != null) {
        Map<String, dynamic> data = doc.data()!;
        data.forEach((key, value) {
          if (_controllers.containsKey(key)) {
            _controllers[key]!.text = value.toString();
          }
        });
      }
    } catch (e) {
      print("Error loading data: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _saveAnswer(String questionId, String text) async {
    if (_uid == null) return;
    await FirebaseFirestore.instance
        .collection('users')
        .doc(_uid)
        .collection('workshops')
        .doc(widget.workshop.id)
        .set({questionId: text}, SetOptions(merge: true));
  }

  @override
  void dispose() {
    for (var c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.workshop.titleAr, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: CampTheme.primaryBrown,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: widget.workshop.questions.length,
              itemBuilder: (context, index) {
                final question = widget.workshop.questions[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: GlassPaperCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${index + 1}. ${question.questionTextAr}', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                        const Divider(),
                        NotebookTextField(
                          controller: _controllers[question.id]!,
                          hintText: 'اكتب تأملاتك الروحية المستمرة هنا...',
                          onChanged: (text) => _saveAnswer(question.id, text),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}