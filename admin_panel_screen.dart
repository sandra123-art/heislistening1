import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../app/constants/theme.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة تحكم المشرفين (Admin)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: CampTheme.primaryBrown,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          var users = snapshot.data!.docs;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              var user = users[index].data() as Map<String, dynamic>;
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(backgroundColor: CampTheme.softAmber, child: Icon(Icons.person, color: Colors.white)),
                  title: Text(user['name'] ?? 'مستخدم بدون اسم', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(user['email'] ?? ''),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 14),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => UserDetailView(uid: user['uid'] ?? '', name: user['name'] ?? '')));
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class UserDetailView extends StatelessWidget {
  final String uid;
  final String name;
  const UserDetailView({Key? key, required this.uid, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('تأملات: $name', style: const TextStyle(color: Colors.white)),
        backgroundColor: CampTheme.primaryBrown,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: FutureBuilder<QuerySnapshot>(
        future: FirebaseFirestore.instance.collection('users').doc(uid).collection('workshops').get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return const Center(child: Text('لم يكتب أي تأملات حتى الآن في الورش.'));
          var docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var data = docs[index].data() as Map<String, dynamic>;
              String workshopId = docs[index].id;
              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('معرف الورشة: $workshopId', style: const TextStyle(fontWeight: FontWeight.bold, color: CampTheme.primaryBrown)),
                      const Divider(),
                      ...data.entries.map((e) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text('سؤال (${e.key}): ${e.value}', style: const TextStyle(height: 1.6)),
                          )),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}