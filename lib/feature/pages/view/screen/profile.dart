import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Authdata.currentUser!;

    return Scaffold(
      appBar: AppBar(title: const Text('PROFILE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 16),

            // ─── Avatar with orange ring ──────────────────────────
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.orange, width: 3),
              ),
              child: CircleAvatar(
                radius: 58,
                backgroundImage: NetworkImage('${user.profileImage}'),
              ),
            ),
            const SizedBox(height: 16),

            // ─── Name ─────────────────────────────────────────────
            Text(
              user.name ?? 'No Name',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              user.email ?? '',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.grey,
              ),
            ),

            const SizedBox(height: 28),

            // ─── Info tiles ───────────────────────────────────────
            _InfoTile(
              icon: Icons.email_outlined,
              label: 'Email',
              value: user.email ?? 'No Email',
            ),
            _InfoTile(
              icon: Icons.phone_outlined,
              label: 'Phone',
              value: user.phone ?? 'No Phone',
            ),
            _InfoTile(
              icon: Icons.badge_outlined,
              label: 'National ID',
              value: user.nationalId ?? 'No National ID',
            ),
            _InfoTile(
              icon: Icons.wc_outlined,
              label: 'Gender',
              value: user.gender ?? 'Not specified',
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2E2E2E), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.orange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.orange, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppColors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
