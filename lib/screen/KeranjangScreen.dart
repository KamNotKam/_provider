import 'package:flutter/material.dart';
import 'package:_provider/models/keranjang.dart';
import 'package:provider/provider.dart';

class Keranjangscreen extends StatelessWidget {
  const Keranjangscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Kamu'),
        backgroundColor: Colors.blueAccent,
      ),
      // Gunakan Consumer untuk mendengarkan perubahan pada model Keranjang
      body: Consumer<Keranjang>(
        builder: (context, keranjang, child) {
          // Jika keranjang kosong
          if (keranjang.items.isEmpty) {
            return const Center(
              child: Text(
                'Keranjang Anda masih kosong!',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            itemCount: keranjang.items.length,
            itemBuilder: (context, index) {
              final itemSaatIni = keranjang.items[index];

              return Card(
                elevation: 1,
                margin: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 4.0,
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.shopping_bag,
                    color: Colors.blueAccent,
                  ),
                  title: Text(
                    itemSaatIni.namaProduk,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  // Menambahkan tombol Hapus di properti trailing
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Panggil method hapusItem menggunakan Provider.of
                      // listen: false karena kita berada di dalam callback onPressed dan hanya ingin memanggil method.
                      Provider.of<Keranjang>(
                        context,
                        listen: false,
                      ).hapusItem(index);

                      // Tampilkan Snackbar sebagai konfirmasi visual
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${itemSaatIni.namaProduk} berhasil dihapus.',
                          ),
                          duration: const Duration(milliseconds: 1500),
                        ),
                      );
                    },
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
