import 'package:flutter/material.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/Auth/model/userModel.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Profile"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // صورة البروفايل
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "${Authdata.currentUser!.profileImage}",
              ),
            ),
            const SizedBox(height: 16),

            // الاسم
            Text(
              Authdata.currentUser!.name ?? "No Name",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // البريد و الهاتف
            Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.email, color: Colors.blue),
                title: Text(Authdata.currentUser!.email ?? "No Email"),
              ),
            ),
            Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.phone, color: Colors.green),
                title: Text(Authdata.currentUser!.phone ?? "No Phone"),
              ),
            ),

            // National ID
            Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.badge, color: Colors.orange),
                title: Text(
                  Authdata.currentUser!.nationalId ?? "No National ID",
                ),
              ),
            ),

            // Gender
            Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.purple),
                title: Text(Authdata.currentUser!.gender ?? "No Gender"),
              ),
            ),

            const SizedBox(height: 20),

            // Logout / Token display
            // if (Authdata.currentUser!.token != null)
            //   Card(
            //     color: Colors.red[50],
            //     elevation: 2,
            //     child: ListTile(
            //       leading: const Icon(Icons.lock, color: Colors.red),
            //       title: Text("Token: ${user.token!}"),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}
