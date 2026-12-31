import 'package:markdown/markdown.dart' as md;

import 'link.dart';

String normalizeAniListMarkup(String source) {
  final codeSpans = <String>[];
  source = _protectMarkdownCodeSpans(source, codeSpans);

  final multilineAnchors = RegExp(
    r'<a\b[^>]*>[\s\S]*?</a\s*>',
    caseSensitive: false,
  );
  source = source.replaceAllMapped(
    multilineAnchors,
    (match) => match[0]!.replaceAll(RegExp(r'\s*\n\s*'), ' '),
  );

  final blockTags = RegExp(
    r'<\s*(/?)\s*(ol|ul|li|hr|center|h[1-6]|br|div)\b([^>]*)>',
    caseSensitive: false,
  );
  final centerBlocks = RegExp(r'(~~~|\+\+\+)([\s\S]*?)\1');
  final output = StringBuffer();
  final listTypes = <String>[];
  final listNextNumbers = <int>[];
  final divStack = <bool>[];
  var position = 0;
  var endsWithNewline = true;
  var quotePrefix = '';
  final listHasItems = <bool>[];

  void write(String value) {
    output.write(value);
    if (value.isNotEmpty) endsWithNewline = value.endsWith('\n');
  }

  void newline() {
    if (!endsWithNewline) {
      write('\n$quotePrefix');
      endsWithNewline = true;
    }
  }

  String quotePrefixAt(int index) {
    final lineStart = index == 0 ? 0 : source.lastIndexOf('\n', index - 1) + 1;
    final linePrefix = source.substring(lineStart, index);
    return RegExp(r'^(?: {0,3}> ?)+').firstMatch(linePrefix)?.group(0) ?? '';
  }

  bool isAtxHeaderLine(int index) {
    final lineStart = index == 0 ? 0 : source.lastIndexOf('\n', index - 1) + 1;
    return RegExp(
      r'^ {0,3}#{1,6}',
    ).hasMatch(source.substring(lineStart, index));
  }

  source = source.replaceAllMapped(
    centerBlocks,
    (match) => '<center>${match[2]}</center>',
  );

  for (final match in blockTags.allMatches(source)) {
    write(source.substring(position, match.start));
    position = match.end;
    quotePrefix = quotePrefixAt(match.start);

    final closing = match[1]!.isNotEmpty;
    final tag = match[2]!.toLowerCase();
    final attributes = match[3]!;
    final original = match[0]!;
    if (tag == 'center' && isAtxHeaderLine(match.start)) {
      continue;
    }

    switch (tag) {
      case 'ol':
      case 'ul':
        newline();
        if (closing) {
          if (listTypes.isNotEmpty) {
            listTypes.removeLast();
            listNextNumbers.removeLast();
            listHasItems.removeLast();
          }
        } else {
          while (listHasItems.isNotEmpty && !listHasItems.last) {
            listTypes.removeLast();
            listNextNumbers.removeLast();
            listHasItems.removeLast();
          }
          listTypes.add(tag);
          listHasItems.add(false);
          final startMatch = tag == 'ol'
              ? RegExp(
                  r'''(?:^|\s)start\s*=\s*(?:"(\d+)"|'(\d+)'|(\d+))''',
                  caseSensitive: false,
                ).firstMatch(attributes)
              : null;
          listNextNumbers.add(
            int.tryParse(
                  startMatch?.group(1) ??
                      startMatch?.group(2) ??
                      startMatch?.group(3) ??
                      '',
                ) ??
                1,
          );
        }
        break;
      case 'li':
        newline();
        if (!closing) {
          if (listHasItems.isNotEmpty) {
            listHasItems[listHasItems.length - 1] = true;
          }
          final depth = listTypes.isNotEmpty ? listTypes.length - 1 : 0;
          var marker = '- ';
          if (listTypes.isNotEmpty && listTypes.last == 'ol') {
            marker = '${listNextNumbers.last}. ';
            listNextNumbers[listNextNumbers.length - 1]++;
          }
          write('${'  ' * depth}$marker');
        }
        break;
      case 'hr':
        if (!closing) {
          newline();
          write('\n---\n\n');
        } else {
          write(original);
        }
        break;
      case 'br':
        if (!closing) {
          write('  \n${'  ' * listTypes.length}');
        } else {
          write(original);
        }
        break;
      case 'center':
      case 'h1':
      case 'h2':
      case 'h3':
      case 'h4':
      case 'h5':
      case 'h6':
        if (closing) {
          write(original);
          newline();
        } else {
          newline();
          write(original);
        }
        break;
      case 'div':
        final isSpoiler = RegExp(
          r'''(?:^|\s)rel\s*=\s*["']?spoiler["']?(?:\s|$)''',
          caseSensitive: false,
        ).hasMatch(attributes);
        if (closing && divStack.isNotEmpty) {
          if (divStack.removeLast()) {
            write('!~');
          } else {
            write(original);
          }
        } else if (!closing) {
          divStack.add(isSpoiler);
          write(isSpoiler ? '~!' : original);
        } else {
          write(original);
        }
        break;
    }
  }
  write(source.substring(position));
  var normalized = output.toString();
  for (var index = 0; index < codeSpans.length; index++) {
    normalized = normalized.replaceAll(
      '\u0000CODE_SPAN_$index\u0000',
      codeSpans[index],
    );
  }
  return normalized;
}

String _protectMarkdownCodeSpans(String source, List<String> codeSpans) {
  final output = StringBuffer();
  var position = 0;
  var searchFrom = 0;

  bool isEscaped(int index) {
    var backslashes = 0;
    for (
      var cursor = index - 1;
      cursor >= 0 && source[cursor] == r'\';
      cursor--
    ) {
      backslashes++;
    }
    return backslashes.isOdd;
  }

  while (searchFrom < source.length) {
    final start = source.indexOf('`', searchFrom);
    if (start == -1) break;

    var openingEnd = start + 1;
    while (openingEnd < source.length && source[openingEnd] == '`') {
      openingEnd++;
    }
    final delimiterLength = openingEnd - start;
    if (isEscaped(start)) {
      searchFrom = openingEnd;
      continue;
    }

    var closingSearch = openingEnd;
    var closingStart = -1;
    var closingEnd = -1;
    while (closingSearch < source.length) {
      final candidate = source.indexOf('`', closingSearch);
      if (candidate == -1) break;
      var candidateEnd = candidate + 1;
      while (candidateEnd < source.length && source[candidateEnd] == '`') {
        candidateEnd++;
      }
      if (candidateEnd - candidate == delimiterLength) {
        closingStart = candidate;
        closingEnd = candidateEnd;
        break;
      }
      closingSearch = candidateEnd;
    }

    if (closingStart == -1) {
      searchFrom = openingEnd;
      continue;
    }

    output
      ..write(source.substring(position, start))
      ..write('\u0000CODE_SPAN_${codeSpans.length}\u0000');
    codeSpans.add(source.substring(start, closingEnd));
    position = closingEnd;
    searchFrom = closingEnd;
  }

  output.write(source.substring(position));
  return output.toString();
}

class HtmlInlineTagSyntax extends md.InlineSyntax {
  HtmlInlineTagSyntax()
    : super(
        r'<(strong|b|em|i|del|s|strike|u|code|spoiler|center)\b[^>]*>([\s\S]*?)</\1\s*>|<br\s*/?>',
        caseSensitive: false,
      );

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final tag = match[1]?.toLowerCase();
    if (tag == null) {
      parser.addNode(md.Element.empty('br'));
      return true;
    }

    final content = match[2]!;
    if (tag == 'center') {
      final center = md.Element('center', [md.UnparsedContent(content)])
        ..attributes['data-source'] = content;
      parser.addNode(center);
      return true;
    }

    final normalizedTag = switch (tag) {
      'b' => 'strong',
      'i' => 'em',
      's' || 'strike' => 'del',
      _ => tag,
    };
    final children = tag == 'code'
        ? [md.Text(content)]
        : parser.document.parseInline(content);
    final element = md.Element(normalizedTag, children);
    if (tag == 'spoiler') {
      element
        ..attributes['rel'] = 'spoiler'
        ..attributes['data-source'] = content;
    }
    parser.addNode(element);
    return true;
  }
}

class HtmlImageSyntax extends md.InlineSyntax {
  HtmlImageSyntax() : super(r'<img\b([^>]*)/?>', caseSensitive: false);

  static final _attributePattern = RegExp(
    r"""([a-zA-Z_:][\w:.-]*)\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s"'=<>`]+))""",
    caseSensitive: false,
  );

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final image = md.Element.empty('img');
    for (final attribute in _attributePattern.allMatches(match[1]!)) {
      final name = attribute[1]!.toLowerCase();
      if (name == 'src' || name == 'alt' || name == 'height') {
        image.attributes[name] =
            attribute[2] ?? attribute[3] ?? attribute[4] ?? '';
      }
    }
    parser.addNode(image);
    return true;
  }
}

class HtmlBlockTagSyntax extends md.BlockSyntax {
  HtmlBlockTagSyntax();

  static final _openingTagPattern = RegExp(
    r'^\s*<(center|h[1-6])\b[^>]*>([\s\S]*)$',
    caseSensitive: false,
  );

  @override
  RegExp get pattern => _openingTagPattern;

  @override
  md.Node parse(md.BlockParser parser) {
    final match = _openingTagPattern.firstMatch(parser.current.content)!;
    final tag = match[1]!.toLowerCase();
    final closingTagPattern = RegExp('</$tag\\s*>', caseSensitive: false);
    final content = StringBuffer();
    var remainder = match[2]!;

    while (true) {
      final closingTag = closingTagPattern.firstMatch(remainder);
      if (closingTag != null) {
        content.write(remainder.substring(0, closingTag.start));
        parser.advance();
        break;
      }

      content.write(remainder);
      parser.advance();
      if (parser.isDone) break;

      remainder = '\n${parser.current.content}';
    }

    final element = md.Element(
      tag,
      tag == 'center'
          ? [md.UnparsedContent(content.toString())]
          : parser.document.parseInline(content.toString()),
    );
    if (tag == 'center') {
      element.attributes['data-source'] = content.toString();
    }
    return element;
  }
}

class HtmlAnchorSyntax extends md.InlineSyntax {
  HtmlAnchorSyntax()
    : super(r'<a\b([^>]*)>([\s\S]*?)</a\s*>', caseSensitive: false);

  static final _hrefPattern = RegExp(
    r'''(?:^|\s)href\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+))''',
    caseSensitive: false,
  );

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final hrefMatch = _hrefPattern.firstMatch(match[1]!);
    final href = hrefMatch == null
        ? null
        : hrefMatch[1] ?? hrefMatch[2] ?? hrefMatch[3];
    final anchor = md.Element(
      href == null ? 'span' : 'a',
      parser.document.parseInline(match[2]!),
    );
    if (href != null) {
      anchor.attributes['href'] = href;
      attachLinkToImages(anchor);
    }
    parser.addNode(anchor);
    return true;
  }
}

// class AniListImageSyntax extends md.InlineSyntax {
//   AniListImageSyntax()
//     : super(r'img(\d+)?(%)?\(([^)]*)\)', caseSensitive: false);

//   @override
//   bool onMatch(md.InlineParser parser, Match match) {
//     final image = md.Element.empty('img')..attributes['src'] = match[3]!;
//     if (match[1] != null) image.attributes['height'] = match[1]!;
//     if (match[2] != null && match[1] != null) {
//       image.attributes['heightPercent'] = match[1]!;
//       image.attributes.remove('height');
//     }
//     parser.addNode(image);
//     return true;
//   }
// }
