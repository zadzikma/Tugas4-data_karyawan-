import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Data karyawan 
  List<Map<String, String>> karyawan = [
    {
      "nama": "Andi",
      "nip": "123456",
      "jabatan": "Admin",
      "email": "andi@email.com",
    },
    {
      "nama": "Budi",
      "nip": "654321",
      "jabatan": "Staff",
      "email": "budi@email.com",
    },
  ];

  // Controller input
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nipController = TextEditingController();
  final TextEditingController jabatanController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  //Tambah data
  void tambahData() {
    setState(() {
      karyawan.add({
        "nama": namaController.text,
        "nip": nipController.text,
        "jabatan": jabatanController.text,
        "email": emailController.text,
      });
    });

    // reset input
    namaController.clear();
    nipController.clear();
    jabatanController.clear();
    emailController.clear();
  }

  //Hapus data
  void hapusData(int index) {
    setState(() {
      karyawan.removeAt(index);
    });
  }

  // Dialog tambah
  void showTambahDialog(BuildContext context) {
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (context) {
        return AlertDialog(
          title: const Text("Tambah Data Karyawan"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama"),
              ),
              TextField(
                controller: nipController,
                decoration: const InputDecoration(labelText: "NIP"),
              ),
              TextField(
                controller: jabatanController,
                decoration: const InputDecoration(labelText: "Jabatan"),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                tambahData();
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  // Widget item karyawan
  Widget dataKaryawan(int index) {
    final data = karyawan[index];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(data["nama"]!),
        subtitle: Text("${data["jabatan"]} • ${data["email"]}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                hapusData(index);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Builder(
      builder: (context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Data Karyawan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.blueAccent,
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const AlertDialog(
                    title: Text('Informasi'),
                    content: Text('Aplikasi Data Karyawan Flutter'),
                  ),
                );
              },
            ),
            IconButton(icon: const Icon(Icons.logout), onPressed: () {}),
          ],
        ),

        // BODY
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Search + Button
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Cari nama...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => showTambahDialog(context),
                    child: const Text("+ Tambah"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // List
              Expanded(
                child: ListView.builder(
                  itemCount: karyawan.length,
                  itemBuilder: (context, index) {
                    return dataKaryawan(index);
                  },
                ),
              ),
            ],
          ),
        ),

        // FAB
        floatingActionButton: FloatingActionButton(
          onPressed: () => showTambahDialog(context),
          child: const Icon(Icons.add),
        ),

        // Bottom Nav
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.delete), label: 'Hapus'),
          ],
        ),

        //Drawer
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: const [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blueAccent),
                child: Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ListTile(leading: Icon(Icons.home), title: Text('Home')),
              ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
              ListTile(
                leading: Icon(Icons.contact_mail),
                title: Text('Contact Us'),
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
