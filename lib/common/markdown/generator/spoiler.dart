// import 'package:flutter/gestures.dart';
// import 'package:flutter_markdown_plus/flutter_markdown_plus.dart'
//     show MarkdownElementBuilder;
// import 'package:material_ui/material_ui.dart';
import "package:markdown/markdown.dart" as md;

// import 'package:myaniapp/common/markdown/markdown.dart';
// import 'package:myaniapp/routes.dart';

String normalizeMultilineSpoilers(String source) {
  final openSpans = <int>[];
  final completeSpans = <(int, int)>[];
  var index = 0;

  while (index < source.length - 1) {
    if (source.startsWith('~!', index)) {
      openSpans.add(index);
      index += 2;
    } else if (source.startsWith('!~', index)) {
      if (openSpans.isNotEmpty) {
        final start = openSpans.removeLast();
        if (openSpans.isEmpty) completeSpans.add((start, index + 2));
      }
      index += 2;
    } else {
      index++;
    }
  }

  if (completeSpans.isEmpty) return source;

  final output = StringBuffer();
  var position = 0;
  for (final (start, end) in completeSpans) {
    output
      ..write(source.substring(position, start + 2))
      ..write(
        source
            .substring(start + 2, end - 2)
            .replaceAll(RegExp(r'\r?\n'), '<br>'),
      )
      ..write('!~');
    position = end;
  }
  output.write(source.substring(position));
  return output.toString();
}

class SpoilerSyntax extends md.InlineSyntax {
  SpoilerSyntax() : super(r'~!');

  @override
  bool tryMatch(md.InlineParser parser, [int? startMatchPos]) {
    final start = startMatchPos ?? parser.pos;
    if (!parser.source.startsWith('~!', start)) return false;

    var depth = 1;
    var cursor = start + 2;
    var end = -1;
    while (cursor < parser.source.length - 1) {
      if (parser.source.startsWith('~!', cursor)) {
        depth++;
        cursor += 2;
      } else if (parser.source.startsWith('!~', cursor)) {
        depth--;
        if (depth == 0) {
          end = cursor;
          break;
        }
        cursor += 2;
      } else {
        cursor++;
      }
    }

    if (end == -1) return false;

    parser.writeText();
    final rawContent = parser.source.substring(start + 2, end);
    final labelMatch = RegExp(r'^\{([^{}]+)\}\s*').firstMatch(rawContent);
    final label = labelMatch?.group(1)?.trim();
    final content = labelMatch == null
        ? rawContent
        : rawContent.substring(labelMatch.end);
    final spoiler = md.Element.text('spoiler', content);
    if (label != null && label.isNotEmpty) {
      spoiler.attributes['data-label'] = label;
    }
    parser.addNode(spoiler);
    parser.consume(end + 2 - start);
    return true;
  }

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    return false;
  }
}
