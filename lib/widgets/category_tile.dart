import 'package:flutter/material.dart';

import '../data/event_data.dart';
import '../theme/app_theme.dart';

// Kotak kategori untuk GridView di Beranda
class CategoryTile extends StatelessWidget {
  final Kategori kategori;
  final bool selected;
  final VoidCallback? onTap;

  const CategoryTile({
    super.key,
    required this.kategori,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.aksen : AppColors.kartu,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: selected ? const Color(0x33FFFFFF) : AppColors.kartu2,
                shape: BoxShape.circle,
              ),
              child: Icon(
                kategori.icon,
                color: selected ? Colors.white : AppColors.aksen2,
                size: 22,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                kategori.nama,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
