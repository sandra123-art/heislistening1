// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'firebase_options.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   runApp(const HeIsListeningApp());
// }

// // --- الثيم (كما هو) ---
// class CampTheme {
//   static const Color backgroundCream = Color(0xFFF9F5F0);
//   static const Color primaryBrown = Color(0xFF8A624A);
//   static const Color textDark = Color(0xFF3E2723);

//   static ThemeData get lightTheme => ThemeData(
//         useMaterial3: true,
//         scaffoldBackgroundColor: backgroundCream,
//         colorScheme: ColorScheme.fromSeed(seedColor: primaryBrown, primary: primaryBrown),
//         textTheme: GoogleFonts.cairoTextTheme(),
//       );
// }

// class HeIsListeningApp extends StatelessWidget {
//   const HeIsListeningApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: CampTheme.lightTheme,
//       home: StreamBuilder<User?>(
//         stream: FirebaseAuth.instance.authStateChanges(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) return const Scaffold(body: Center(child: CircularProgressIndicator()));
//           if (snapshot.hasData) {
//             if (snapshot.data!.email == 'admin@app.com') return const AdminHomeScreen();
//             return const MainNavigationScaffold();
//           }
//           return const AuthScreen();
//         },
//       ),
//     );
//   }
// }

// // --- Auth (بدون تغيير) ---
// class AuthScreen extends StatefulWidget {
//   const AuthScreen({super.key});
//   @override
//   State<AuthScreen> createState() => _AuthScreenState();
// }

// class _AuthScreenState extends State<AuthScreen> {
//   final _email = TextEditingController();
//   final _pass = TextEditingController();
//   bool isLogin = true;

//   Future<void> _submit() async {
//     try {
//       if (isLogin) await FirebaseAuth.instance.signInWithEmailAndPassword(email: _email.text.trim(), password: _pass.text.trim());
//       else await FirebaseAuth.instance.createUserWithEmailAndPassword(email: _email.text.trim(), password: _pass.text.trim());
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//         Text(isLogin ? "Login" : "Sign Up", style: GoogleFonts.cairo(fontSize: 30, fontWeight: FontWeight.bold, color: CampTheme.primaryBrown)),
//         TextField(controller: _email, decoration: const InputDecoration(labelText: "Email")),
//         TextField(controller: _pass, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
//         const SizedBox(height: 20),
//         ElevatedButton(onPressed: _submit, child: Text(isLogin ? "Login" : "Sign Up")),
//         TextButton(onPressed: () => setState(() => isLogin = !isLogin), child: Text(isLogin ? "Don't have an account? Sign up" : "Already have an account? Login"))
//       ])),
//     );
//   }
// }

// // --- Navigation (إضافة Notebook) ---
// class MainNavigationScaffold extends StatefulWidget {
//   const MainNavigationScaffold({super.key});
//   @override
//   State<MainNavigationScaffold> createState() => _MainNavigationScaffoldState();
// }

// class _MainNavigationScaffoldState extends State<MainNavigationScaffold> {
//   int _idx = 0;
//   // أضفت الـ Notebook هنا في قائمة الصفحات
//   final List<Widget> _pages = [const WriteEntryPage(), const HistoryPage(), const NotebookPage()];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("He Is Listening"), actions: [IconButton(onPressed: () => FirebaseAuth.instance.signOut(), icon: const Icon(Icons.logout))]),
//       body: _pages[_idx],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _idx, 
//         onTap: (i) => setState(() => _idx = i), 
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.edit), label: "Write"),
//           BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
//           BottomNavigationBarItem(icon: Icon(Icons.book), label: "Notebook"),
//         ]),
//     );
//   }
// }

// // --- الصفحات القديمة (بدون لمس الكود) ---
// class WriteEntryPage extends StatelessWidget {
//   const WriteEntryPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final c = TextEditingController();
//     return Padding(padding: const EdgeInsets.all(20), child: Column(children: [TextField(controller: c, maxLines: 5, decoration: const InputDecoration(hintText: "Write your thoughts here...", border: OutlineInputBorder())), const SizedBox(height: 20), ElevatedButton.icon(onPressed: () async { if(c.text.isNotEmpty) { await FirebaseFirestore.instance.collection('entries').add({'text': c.text, 'userId': FirebaseAuth.instance.currentUser!.uid, 'timestamp': FieldValue.serverTimestamp()}); c.clear(); } }, icon: const Icon(Icons.save), label: const Text("Save"))]));
//   }
// }

// class HistoryPage extends StatelessWidget {
//   const HistoryPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<QuerySnapshot>(
//       stream: FirebaseFirestore.instance.collection('entries').where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid).orderBy('timestamp', descending: true).snapshots(),
//       builder: (context, snapshot) {
//         if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
//         return ListView.builder(itemCount: snapshot.data!.docs.length, itemBuilder: (context, i) => Card(margin: const EdgeInsets.all(10), child: ListTile(title: Text(snapshot.data!.docs[i]['text']))));
//       },
//     );
//   }
// }

// // --- صفحة الـ Notebook الجديدة (تشبه النوته) ---
// class NotebookPage extends StatelessWidget {
//   const NotebookPage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     final c = TextEditingController();
//     return Padding(padding: const EdgeInsets.all(20), child: Column(children: [
//       const Text("اكتب هنا تعاملات الله معك اليوم", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//       const SizedBox(height: 10),
//       Expanded(child: TextField(controller: c, maxLines: null, decoration: const InputDecoration(hintText: "أكتب هنا...", border: OutlineInputBorder()))),
//       ElevatedButton(onPressed: () async {
//         await FirebaseFirestore.instance.collection('notebook').add({'text': c.text, 'userId': FirebaseAuth.instance.currentUser!.uid, 'date': DateTime.now()});
//         c.clear();
//       }, child: const Text("حفظ الخلوة"))
//     ]));
//   }
// }

// // --- Admin (بدون لمس الكود) ---
// class AdminHomeScreen extends StatelessWidget {
//   const AdminHomeScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Admin Panel"), backgroundColor: Colors.redAccent),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance.collection('entries').snapshots(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
//           return ListView.builder(itemCount: snapshot.data!.docs.length, itemBuilder: (context, i) {
//             var data = snapshot.data!.docs[i];
//             return ListTile(title: Text(data['text']), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => data.reference.delete()));
//           });
//         },
//       ),
//     );
//   }
// }
















import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const HeIsListeningApp());
}

// --- الثيم المحسّن ---
class CampTheme {
  static const Color backgroundCream = Color(0xFFF9F5F0);
  static const Color primaryBrown = Color(0xFF8A624A);
  static const Color textDark = Color(0xFF3E2723);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundCream,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryBrown),
        textTheme: GoogleFonts.cairoTextTheme(),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      );
}

class HeIsListeningApp extends StatelessWidget {
  const HeIsListeningApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: CampTheme.lightTheme,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Scaffold(body: Center(child: CircularProgressIndicator()));
          if (snapshot.hasData) {
            if (snapshot.data!.email == 'admin@app.com') return const AdminHomeScreen();
            return const MainNavigationScaffold();
          }
          return const AuthScreen();
        },
      ),
    );
  }
}

// --- Auth Screen المحسنة ---
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool isLogin = true;

  Future<void> _submit() async {
    try {
      if (isLogin) await FirebaseAuth.instance.signInWithEmailAndPassword(email: _email.text.trim(), password: _pass.text.trim());
      else await FirebaseAuth.instance.createUserWithEmailAndPassword(email: _email.text.trim(), password: _pass.text.trim());
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Icon(Icons.menu_book, size: 80, color: CampTheme.primaryBrown),
            const SizedBox(height: 20),
            TextField(controller: _email, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 15),
            TextField(controller: _pass, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _submit, child: Text(isLogin ? "Login" : "Sign Up"))),
          ]),
        ),
      ),
    );
  }
}

// --- Main Navigation ---
class MainNavigationScaffold extends StatefulWidget {
  const MainNavigationScaffold({super.key});
  @override
  State<MainNavigationScaffold> createState() => _MainNavigationScaffoldState();
}

class _MainNavigationScaffoldState extends State<MainNavigationScaffold> {
  int _idx = 0;
  final List<Widget> _pages = [const NotebookPage(), const HistoryPage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("He Is Listening"), centerTitle: true, elevation: 0),
      body: _pages[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Notebook"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        ],
      ),
    );
  }
}

// --- Notebook (شكل الورقة) ---
class NotebookPage extends StatelessWidget {
  const NotebookPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = TextEditingController();
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.brown.shade100)),
            child: TextField(controller: c, maxLines: null, decoration: const InputDecoration(hintText: "اكتب تعاملات الله معك...", contentPadding: EdgeInsets.all(20))),
          ),
        ),
        const SizedBox(height: 15),
        FloatingActionButton.extended(
          onPressed: () async {
            if (c.text.isNotEmpty) {
              await FirebaseFirestore.instance.collection('entries').add({'text': c.text, 'userId': FirebaseAuth.instance.currentUser!.uid, 'timestamp': FieldValue.serverTimestamp()});
              c.clear();
            }
          },
          label: const Text("حفظ الخلوة"),
          icon: const Icon(Icons.check),
        )
      ]),
    );
  }
}

// --- History Page ---
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('entries').where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid).orderBy('timestamp', descending: true).snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, i) => Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(title: Text(snapshot.data!.docs[i]['text'])),
          ),
        );
      },
    );
  }
}

// --- Admin ---
class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Panel"), backgroundColor: Colors.red),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('entries').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, i) => ListTile(
              title: Text(snapshot.data!.docs[i]['text']),
              trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => snapshot.data!.docs[i].reference.delete()),
            ),
          );
        },
      ),
    );
  }
}




