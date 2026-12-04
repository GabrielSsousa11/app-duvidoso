import 'package:material_ui/material_ui.dart';

import '../../../core/database/app_database.dart';

const avatarIcons = <String, IconData>{
  'smile': Icons.sentiment_very_satisfied_rounded,
  'star': Icons.star_rounded,
  'rocket': Icons.rocket_launch_rounded,
  'pets': Icons.pets_rounded,
  'music': Icons.music_note_rounded,
  'sport': Icons.sports_soccer_rounded,
  'game': Icons.sports_esports_rounded,
  'flower': Icons.local_florist_rounded,
};

const avatarColors = [0xFF289775, 0xFF8B5CF6, 0xFF60A5FA, 0xFFF4B942, 0xFFEF6F6C, 0xFF145D47];

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.profile, this.size = 48});
  final PatientProfile? profile;
  final double size;
  @override
  Widget build(BuildContext context) {
    final color = Color(profile?.avatarColor ?? 0xFF289775);
    return Semantics(
      label: 'Avatar',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: [color.withValues(alpha: .75), color]),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Icon(avatarIcons[profile?.avatarIcon] ?? Icons.sentiment_very_satisfied_rounded,
            color: Colors.white, size: size * .55),
      ),
    );
  }
}
