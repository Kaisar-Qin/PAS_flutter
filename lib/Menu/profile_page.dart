import 'package:flutter/material.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            context.findRootAncestorStateOfType<ScaffoldState>()?.openDrawer();
          },
        ),
        title: Text("Profile"),
        backgroundColor: Color(0xFF263238),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 16),
            CircleAvatar(
              radius: 70,
              backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRHpCaYu-fv6aWwXOkJ19eWJh8J6Mx9DrGXKEv3ojKmqw8Cv9pscK-rB-Z5&s=10"),
            ),
            SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: Icon(Icons.person_outline),
                title: Text("Nama"),
                subtitle: Text("Kaisar Deno Ankabut"),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.school_outlined),
                title: Text("Kelas/Absen"),
                subtitle: Text("11 PPLG 1/17"),
              ),
            ),
            SizedBox(height: 8),
            Card(
              child: ListTile(
                leading: Icon(Icons.info_outline),
                title: Text("Bio"),
                subtitle: Text("Siswa PPLG"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}