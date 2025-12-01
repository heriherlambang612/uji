// lib/pages/profile_her.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ProfilePageHer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: Text("Profil & Riwayat")),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("bookings")
            .where("user id", isEqualTo: uid)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          final data = snapshot.data!.docs;

          if (data.isEmpty) {
            return Center(child: Text("Belum ada riwayat booking"));
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (context, i) {
              final item = data[i];

              return Card(
                child: ListTile(
                  title: Text(item['movie title']),
                  subtitle: Text("Total: Rp ${item['total price']}"),
                  trailing: QrImageView(
                    data: item['booking id'],
                    size: 60,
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
