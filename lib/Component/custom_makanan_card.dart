
import 'package:flutter/material.dart';

class CustomMakananCard extends StatelessWidget {
  final String nama;
  final String harga;
  final String gambar;
  final VoidCallback onTap;

  const CustomMakananCard({
    super.key,
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),

        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            gambar,
            width: 65,
            height: 65,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.fastfood, size: 40);
            },
          ),
        ),

        title: Text(
          nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        subtitle: Text(
          "Rp $harga",
          style: const TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.w600,
          ),
        ),

        trailing: const Icon(Icons.chevron_right),

        onTap: onTap,
      ),
    );
  }
}
