import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Home Page",
          style: TextStyle(color: Colors.white, fontSize: 30),
        ),
        backgroundColor: Colors.purple,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueGrey),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage("images/avatar.png"),
                    radius: 30,
                  ),
                  SizedBox(height: 8),
                  Text(
                    user?.displayName ?? "Utilisateur",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  Text(
                    user?.email ?? "",
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.blue),
              title: Text("Covid Tracker", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pushNamed(context, '/pagemap');
              },
            ),
            Divider(thickness: 2, color: Colors.cyan),
            ListTile(
              leading: Icon(Icons.chat, color: Colors.deepOrange),
              title: Text("ENSET Chatbot", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(thickness: 2, color: Colors.cyan),
            ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text("Profile", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(thickness: 2, color: Colors.cyan),
            ListTile(
              leading: Icon(Icons.settings, color: Colors.blueGrey),
              title: Text("Settings", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(thickness: 2, color: Colors.cyan),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.purple),
              title: Text("Logout", style: TextStyle(fontSize: 20)),
              onTap: () => _logout(context),
            ),
            Divider(thickness: 2, color: Colors.cyan),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Bienvenue 👋",
              style: TextStyle(color: Colors.purple, fontSize: 40),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              user?.email ?? "",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}