import 'package:flutter/material.dart';
import '../models/menu_model.dart';

class DetailPage extends StatefulWidget {
  final MenuModel menu;

  DetailPage({required this.menu});

  // Variabel statis untuk menyimpan review agar tidak hilang saat pindah halaman
  // Statis artinya data ini menempel pada 'Class', bukan pada 'Instance' widget
  static final Map<String, String> _persistedReviews = {};

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController _reviewController = TextEditingController();
  late String _lastReview;

  @override
  void initState() {
    super.initState();
    // Cek apakah sudah ada review tersimpan di memori statis untuk menu ini
    // Jika tidak ada, baru ambil dari data asli (model)
    _lastReview = DetailPage._persistedReviews[widget.menu.name] ?? widget.menu.lastReview;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Menu"),
        backgroundColor: Colors.blue,
        // Tombol back berfungsi [cite: 38]
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan Gambar [cite: 39, 41]
            Image.network(
              widget.menu.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Menampilkan Nama dan Deskripsi [cite: 39]
                  Text(
                    widget.menu.name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.menu.desc,
                    style: TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  SizedBox(height: 20),
                  Divider(),
                  
                  Text(
                    "Review Terakhir:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _lastReview,
                      style: TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ),
                  
                  SizedBox(height: 30),
                  
                  // Text Field untuk input review baru [cite: 40]
                  TextField(
                    controller: _reviewController,
                    decoration: InputDecoration(
                      labelText: "Tulis Review Baru",
                      border: OutlineInputBorder(),
                      hintText: "Bagaimana pendapatmu?",
                    ),
                  ),
                  SizedBox(height: 15),
                  
                  // Tombol Kirim Review (Bonus*) [cite: 40]
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (_reviewController.text.isNotEmpty) {
                          setState(() {
                            // Update variabel lokal untuk tampilan saat ini
                            _lastReview = _reviewController.text;
                            
                            // SIMPAN ke memori statis agar saat dibuka lagi tidak hilang
                            DetailPage._persistedReviews[widget.menu.name] = _reviewController.text;
                            
                            _reviewController.clear();
                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Review tersimpan di Detail Page!")),
                            );
                          });
                        }
                      },
                      icon: Icon(Icons.send),
                      label: Text("Kirim Review"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}