import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;

  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
  });

  bool get _isSvg {
    if (imageUrl == null || imageUrl!.isEmpty) return false;

    final uri = Uri.tryParse(imageUrl!);

    return uri?.path.toLowerCase().endsWith('.svg') ?? false;
  }

  Widget _buildPlaceholder() {
    return SizedBox(
      width: width,
      height: height,
      child:
          placeholder ??
          Container(
            color: const Color(0xFFE8E9FF),
            child: const Icon(
              Icons.category_outlined,
              color: Color(0xFF6567ED),
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _buildPlaceholder();
    }

    if (_isSvg) {
      return SvgPicture.network(
        imageUrl!,
        width: width,
        height: height,
        fit: fit,
        placeholderBuilder: (_) => _buildPlaceholder(),
        errorBuilder: (_, __, ___) => _buildPlaceholder(),
      );
    }

    return Image.network(
      imageUrl!,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => _buildPlaceholder(),
    );
  }
}
