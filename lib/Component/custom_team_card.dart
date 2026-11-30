
import 'package:flutter/material.dart';

class CustomTeamCard extends StatelessWidget {
  final String nama;
  final String stadion;
  final String gambar;

  const CustomTeamCard({
    super.key,
    required this.nama,
    required this.stadion,
    required this.gambar,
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
        contentPadding: const EdgeInsets.all(12),

        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            gambar,
            width: 60,
            height: 60,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                width: 60,
                height: 60,
                child: Icon(
                  Icons.sports_soccer,
                  size: 35,
                ),
              );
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
          stadion,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.grey,
        ),
      ),
    );
  }
}
