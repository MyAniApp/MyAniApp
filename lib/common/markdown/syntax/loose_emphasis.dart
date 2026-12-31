import 'package:markdown/markdown.dart' as md;

class LooseEmphasisSyntax extends md.InlineSyntax {
  LooseEmphasisSyntax() : super(r'(\*{1,3}|_{1,3})\s*(.+?)\s*\1');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final marker = match[1]!;
    final content = parser.document.parseInline(match[2]!);
    final element = switch (marker.length) {
      3 => md.Element('em', [md.Element('strong', content)]),
      2 => md.Element('strong', content),
      _ => md.Element('em', content),
    };
    parser.addNode(element);
    return true;
  }
}
