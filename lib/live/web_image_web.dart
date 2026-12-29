import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:web/web.dart' as web;

/// Renders a network image via a native HTML `<img>` element on Flutter Web.
/// Unlike CanvasKit's `Image.network` (which uses `fetch` and fails on servers
/// without CORS headers like some jersey/Firebase Storage URLs), a plain
/// `<img>` tag displays the image cleanly with zero CORS errors.
class PlatformNetworkImage extends StatefulWidget {
  const PlatformNetworkImage({
    super.key,
    required this.url,
    required this.width,
    required this.height,
    this.fit = BoxFit.contain,
    this.fallback,
  });

  final String url;
  final double width;
  final double height;
  final BoxFit fit;
  final Widget? fallback;

  @override
  State<PlatformNetworkImage> createState() => _PlatformNetworkImageState();
}

class _PlatformNetworkImageState extends State<PlatformNetworkImage> {
  static int _counter = 0;
  late String _viewType;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _register();
  }

  @override
  void didUpdateWidget(covariant PlatformNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url || oldWidget.fit != widget.fit) {
      _failed = false;
      _register();
    }
  }

  void _register() {
    _viewType = 'bv-img-${_counter++}';
    final cssFit = switch (widget.fit) {
      BoxFit.cover => 'cover',
      BoxFit.fill => 'fill',
      _ => 'contain',
    };
    final src = widget.url;
    ui_web.platformViewRegistry.registerViewFactory(_viewType, (int _) {
      final img = web.HTMLImageElement()
        ..src = src
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = cssFit
        ..style.display = 'block'
        ..style.pointerEvents = 'none';
      img.onError.listen((_) {
        if (mounted && !_failed) setState(() => _failed = true);
      });
      return img;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) return widget.fallback ?? const SizedBox.shrink();
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: HtmlElementView(viewType: _viewType),
    );
  }
}
