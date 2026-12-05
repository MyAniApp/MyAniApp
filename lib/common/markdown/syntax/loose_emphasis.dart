import 'package:markdown/markdown.dart' as md;

class LooseEmphasisSyntax extends md.InlineSyntax {
  LooseEmphasisSyntax() : super(r'(\*\*|__|\*|_)\s*(.+?)\s*\1');

  @override
  bool onMatch(md.InlineParser parser, Match match) {
    final marker = match[1]!;
    final tag = marker.length == 2 ? 'strong' : 'em';
    parser.addNode(md.Element(tag, parser.document.parseInline(match[2]!)));
    return true;
  }
}
