import 'package:markdown/markdown.dart' as md;

class MarkdownLinkSyntax extends md.LinkSyntax {
  @override
  md.Node createNode(
    String destination,
    String? title, {
    required List<md.Node> Function() getChildren,
  }) {
    final link = super.createNode(destination, title, getChildren: getChildren);
    if (link is md.Element) attachLinkToImages(link);
    return link;
  }
}

void attachLinkToImages(md.Element link) {
  final href = link.attributes['href'];
  if (href == null) return;

  final title = link.attributes['title'];

  void visit(md.Element element) {
    for (final child in element.children ?? const <md.Node>[]) {
      if (child is! md.Element) continue;
      if (child.tag == 'a') {
        attachLinkToImages(child);
      } else if (child.tag == 'img') {
        child.attributes['data-link-href'] = href;
        if (title != null) child.attributes['data-link-title'] = title;
      } else {
        visit(child);
      }
    }
  }

  visit(link);
}
