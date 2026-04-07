import 'package:e_commerce/core/constant/constant.dart';
import 'package:flutter/material.dart';

class CustomReadMore extends StatefulWidget {
  const CustomReadMore({super.key, required this.text});
  final String text;

  @override
  State<CustomReadMore> createState() => _CustomReadMoreState();
}

class _CustomReadMoreState extends State<CustomReadMore> {
  bool isExpanded = false;
  String? truncatedText;

  String _calculateText(BoxConstraints constraints) {
    int left = 0;
    int right = widget.text.length;
    int bestfit = 0;
    while (left <= right) {
      int mid = (left + right) ~/ 2;
      TextSpan textSpan = TextSpan(
        text: widget.text.substring(0, mid),
        style: const TextStyle(fontSize: 14),
      );
      TextPainter textPainter = TextPainter(
        text: textSpan,
        maxLines: 2,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout(maxWidth: constraints.maxWidth);
      if (textPainter.didExceedMaxLines) {
        right = mid - 1;
      } else {
        bestfit = mid;
        left = mid + 1;
      }
    }

    return widget.text.substring(0, bestfit);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // نحسب مرة واحدة بس
        truncatedText ??= _calculateText(constraints);

        if (isExpanded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.text),
              GestureDetector(
                onTap: () => setState(() => isExpanded = false),
                child: const Text(
                  "Less",
                  style: TextStyle(fontSize: 15, color: kprimaryColor),
                ),
              ),
            ],
          );
        }

        return GestureDetector(
          onTap: () => setState(() => isExpanded = true),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 14, color: Colors.black),
              children: [
                TextSpan(text: truncatedText),
                const TextSpan(text: "... "),
                const TextSpan(
                  text: "More",
                  style: TextStyle(fontSize: 15, color: kprimaryColor),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
