import 'package:flutter/material.dart';
import '../../../../core/shared_widgets/paper_card.dart';
import '../../../../core/shared_widgets/notebook_field.dart';
import '../../../../app/constants/theme.dart';

class QuietTimeScreen extends StatefulWidget {
  const QuietTimeScreen({Key? key}) : super(key: key);

  @override
  State<QuietTimeScreen> createState() => _QuietTimeScreenState();
}

class _QuietTimeScreenState extends State<QuietTimeScreen> {
  final _scriptureController = TextEditingController();
  final _promiseController = TextEditingController();
  final _prayerController = TextEditingController();
  final _journalController = TextEditingController();

  @override
  void dispose() {
    _scriptureController.dispose();
    _promiseController.dispose();
    _prayerController.dispose();
    _journalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الخلوة الفردية واليومية', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: CampTheme.primaryBrown,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            GlassPaperCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الشاهد الكتابي اليومي:', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                  TextField(
                    controller: _scriptureController,
                    style: const TextStyle(color: CampTheme.textDark),
                    decoration: const InputDecoration(
                      hintText: 'مثال: ملوك الأول (١٩) أو نحميا ١',
                      hintStyle: TextStyle(color: Colors.black26),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: CampTheme.softAmber)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassPaperCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('وعد ربنا ليك اليوم:', style: TextStyle(fontWeight: FontWeight.bold, color: CampTheme.primaryBrown, fontSize: 16)),
                  const SizedBox(height: 10),
                  NotebookTextField(controller: _promiseController, hintText: 'اكتب الوعد اللي تعزيت بيه ولمس قلبك انهارده...', maxLines: 2),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassPaperCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('صلاتي المكتوبة لربنا اليوم:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  NotebookTextField(
                    controller: _prayerController, 
                    hintText: 'يارب زى ما مريض بركة بيت حسدا جتله انت و مديت له ايدك وقت ما مكانش حد حواليه... انهارده جايلك بضعفي و يأسي و بقولك قومني و رجعني انت...', 
                    maxLines: 5
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GlassPaperCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('He is listening ❤', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('اكتب هنا اى حاجة حاسس ببيها او عايز تقولهاله', style: TextStyle(color: Colors.black54, fontSize: 13)),
                  const SizedBox(height: 12),
                  NotebookTextField(controller: _journalController, hintText: 'فضفضة، تفريغ مشاعر، تساؤلات، صرخات...', maxLines: 6),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: CampTheme.primaryBrown,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.cloud_done, color: Colors.white),
              label: const Text('حفظ التأملات والصلوات', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم الحفظ بنجاح في مذكرتك الروحية!')),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}