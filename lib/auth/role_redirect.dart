import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../dashboards/admin_dashboard.dart';
import '../dashboards/manager_dashboard.dart';
import '../dashboards/user_dashboard.dart';

class RoleRedirect extends StatelessWidget {
  final User user;

  const RoleRedirect({required this.user});

  Future<String?> _getUserRole() async {
    final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    return doc['role'];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _getUserRole(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final role = snapshot.data;

        if (role == 'admin') {
          return AdminDashboard();
        } else if (role == 'manager') {
          return ManagerDashboard();
        } else if (role == 'user') {
          return UserDashboard();
        } else {
          return Scaffold(
            body: Center(child: Text('Unknown role: $role')),
          );
        }
      },
    );
  }
}
