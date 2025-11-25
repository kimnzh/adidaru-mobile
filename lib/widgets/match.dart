import 'package:flutter/material.dart';
import 'package:adidaru/models/match.dart';

class SeeMatch extends StatelessWidget {
  final MatchEntry match;
  final VoidCallback onTap;

  const SeeMatch({super.key, required this.match, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: InkWell(
        onTap: onTap,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.grey.shade300),
          ),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category
                Text('Name: ${match.id}'),
                const SizedBox(height: 6),

                // Stock
                Text('Status: ${match.name}'),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
