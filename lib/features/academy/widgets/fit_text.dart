import 'package:material_ui/material_ui.dart';

/// Text that always fits its box: it keeps [style] when there is room and
/// shrinks step by step (down to [minFontSize]) when a translation or a
/// tall script would otherwise overflow, so nothing is ever cut off.
class FitText extends StatelessWidget {
  const FitText(
    this.text, {
    super.key,
    this.style,
    this.maxLines = 2,
    this.minFontSize = 10,
    this.textAlign = TextAlign.start,
  });

  final String text;
  final TextStyle? style;
  final int maxLines;
  final double minFontSize;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style.merge(style);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        var fontSize = base.fontSize ?? 14;
        var shown = base;
        while (true) {
          shown = base.copyWith(fontSize: fontSize);
          final painter = TextPainter(
            text: TextSpan(text: text, style: shown),
            textDirection: direction,
            textScaler: scaler,
            maxLines: maxLines,
          )..layout(maxWidth: constraints.maxWidth);
          final fits =
              !painter.didExceedMaxLines &&
              painter.height <= constraints.maxHeight + 0.5;
          painter.dispose();
          if (fits || fontSize <= minFontSize) break;
          fontSize = (fontSize - 0.5).clamp(minFontSize, fontSize);
        }
        return Text(
          text,
          style: shown,
          maxLines: maxLines,
          textAlign: textAlign,
          overflow: TextOverflow.visible,
        );
      },
    );
  }
}
