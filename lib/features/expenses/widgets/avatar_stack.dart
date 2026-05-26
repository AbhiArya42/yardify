import 'package:flutter/material.dart';

class AvatarStack extends StatelessWidget {
  final List<String?> profileImages; // null = no image
  final double size;
  final double overlap;

  const AvatarStack({
    super.key,
    required this.profileImages,
    this.size = 32,
    this.overlap = 10,
  });

  @override
  Widget build(BuildContext context) {
    final visible = profileImages.take(3).toList();

    return SizedBox(
      height: size,
      width: size + (visible.length - 1) * overlap,
      child: Stack(
        children: [
          for (int i = 0; i < visible.length; i++)
            Positioned(
              left: i * overlap,
              child: _avatar(visible[i]),
            ),

          if (profileImages.length > 3)
            Positioned(
              left: visible.length * overlap,
              child: _more(profileImages.length - 3),
            ),
        ],
      ),
    );
  }

  Widget _avatar(String? image) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blueGrey.shade800,
        border: Border.all(color: Colors.black54, width: 1),
        image: image != null
            ? DecorationImage(image: NetworkImage(image), fit: BoxFit.cover)
            : null,
      ),
      child: image == null
          ? const Icon(Icons.person, size: 16, color: Colors.white)
          : null,
    );
  }

  Widget _more(int count) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black87,
      ),
      child: Text(
        '+$count',
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }
}
