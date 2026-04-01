import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

// 1. Root Application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Cek Data PHP")),
        body: const DataScreen(),
      ),
    );
  }
}

// 2. Service untuk ambil data
class ApiService {
  // Pastikan tidak ada spasi di dalam string URL
  final String url = "http://10.253.140.171/backend-flutter/koneksi.php";

  Future<List<dynamic>> ambilData() async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        return [];
      }
    } catch (e) {
      print("❌ Error HTTP: $e");
      return [];
    }
  }
}

// 3. UI untuk menampilkan data
class DataScreen extends StatelessWidget {
  const DataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: ApiService().ambilData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError || snapshot.data == null || snapshot.data!.isEmpty) {
          return const Center(child: Text("Data kosong atau gagal koneksi"));
        }

        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            var item = snapshot.data![index];
            return ListTile(
              subtitle: Text("ID: ${item['id']}"),
              title: Text(item['nama'] ?? 'Tanpa Nama'),
            );
          },
        );
      },
    );
  }
}