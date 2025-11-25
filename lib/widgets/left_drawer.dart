import 'package:flutter/material.dart';
import 'package:adidaru/screens/menu.dart';
import 'package:adidaru/screens/add_product.dart';
import 'package:adidaru/screens/product_entry_list.dart';
import 'package:adidaru/screens/match_entry_list.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.green),
            child: Column(
              children: [
                Text(
                  'Adidaru',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Padding(padding: EdgeInsets.all(10)),
                Text(
                  "Awal dari pengalamanmu!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => MyHomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.post_add),
            title: const Text('Tambah Produk'),
            // Bagian redirection ke AddProductPage
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => AddProductPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.all_inbox),
            title: const Text('Lihat Semua Produk'),
            // Bagian redirection ke SeeAllProductsPage (Placeholder untuk sekarang)
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductEntryListPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.all_inbox),
            title: const Text('Lihat Semua Produk'),
            // Bagian redirection ke SeeAllProductsPage (Placeholder untuk sekarang)
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductEntryListPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.all_inbox),
            title: const Text('Lihat Semua Pertandingan'),
            // Bagian redirection ke SeeAllMatchesPage (Placeholder untuk sekarang)
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const MatchEntryListPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
