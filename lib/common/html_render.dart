import 'dart:async';

import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';
// import 'package:markdown/markdown.dart' show markdownToHtml;
// import 'package:markdown_widget/markdown_widget.dart' hide ImageViewer;
import 'package:myaniapp/common/cached_image.dart';
import 'package:myaniapp/common/dialogs/confirmation.dart';
import 'package:myaniapp/common/image_viewer.dart';
import 'package:myaniapp/common/ink_well_image.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:markdown/markdown.dart' as md;
import 'package:myaniapp/common/markdown/generator/spoiler.dart';
import 'package:myaniapp/common/markdown/syntax/user_mention.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/routes.dart';
import 'package:markdown/src/util.dart';
import 'package:url_launcher/url_launcher.dart';

class HTMLWidget extends StatelessWidget {
  const HTMLWidget({
    super.key,
    required this.data,
    this.body = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.selectable,
    this.shrinkWrap,
  });

  const HTMLWidget.body({
    super.key,
    required this.data,
    this.body = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.selectable,
    this.shrinkWrap,
  });

  final String data;
  final bool body;
  final EdgeInsets padding;
  final bool? selectable;
  final bool? shrinkWrap;

  @override
  Widget build(BuildContext context) {
    // return SelectionArea(child: Text((data)));

    final widget = Padding(
      padding: padding,
      child: HtmlWidget(
        convertMarkdownToHtml(data),
        customStylesBuilder: (element) {
          if (element.localName == "blockquote") {
            return {
              "border-left":
                  ".25em solid ${context.theme.colorScheme.onSurfaceVariant.toHex()}",
              "color": context.theme.hintColor.toHex(),
              "padding": "0 1em",
              "margin": "0",
            };
          }
          return null;
        },
        renderMode: shrinkWrap == true
            ? ListViewMode(shrinkWrap: true, primary: false)
            : !body
            ? ListViewMode(primary: false)
            : ColumnMode(),
        buildAsync: false,
        factoryBuilder: () => MyWidgetFactory(),
        customWidgetBuilder: (element) {
          if (element.localName == 'spoiler' ||
              element.attributes['rel'] == 'spoiler' ||
              element.classes.contains("markdown_spoiler") ||
              element.className.contains("markdown-spoiler")) {
            return InlineCustomWidget(
              child: SpoilerText(
                text: element.innerHtml,
                label: element.attributes['data-label'] ?? "Spoiler",
              ),
            );
          }

          return null;
        },
        onTapUrl: (url) => onTapLink(context, url),
      ),
    );

    if (selectable == true) return SelectionArea(child: widget);

    return widget;
  }

  static FutureOr<bool> onTapLink(BuildContext context, String? href) {
    if (href == null) return false;
    var uri = Uri.tryParse(href);
    if (uri?.host == 'anilist.co') {
      try {
        if (['anime', 'manga'].contains(uri!.pathSegments.first)) {
          context.push(Routes.media(int.parse(uri.pathSegments[1])));
          return true;
        } else if ([
          'character',
          'staff',
          'user',
        ].contains(uri.pathSegments.first)) {
          if (uri.pathSegments[0] == "staff") {
            context.push(Routes.staff(int.parse(uri.pathSegments[1])));
          } else if (uri.pathSegments[0] == 'character') {
            context.push(Routes.character(int.parse(uri.pathSegments[1])));
          } else {
            context.push(Routes.user(uri.pathSegments[1]));
          }
          return true;
        } else if (uri.pathSegments.first == 'forum' &&
            uri.pathSegments[1] == 'thread') {
          // print(uri.pathSegments);
          if (uri.pathSegments.length == 5) {
            context.push(
              Routes.threadComment(
                int.parse(uri.pathSegments[2]),
                int.parse(uri.pathSegments[4]),
              ),
            );
          } else {
            context.push(Routes.thread(int.parse(uri.pathSegments.last)));
          }
          return true;
        } else if (uri.pathSegments.first == 'activity') {
          context.push(Routes.activity(int.parse(uri.pathSegments[1])));
          return true;
        }
      } catch (err) {}
    }
    if (uri != null) {
      ConfirmationDialog.show(
        context,
        "open \"${uri.toString()}\"",
        () => launchUrl(uri, mode: LaunchMode.externalApplication),
      );
      return true;
    }

    return false;
  }
}

class SpoilerText extends StatelessWidget {
  const SpoilerText({super.key, required this.text, required this.label});

  final String text;
  final String label;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: "[$label]",
        style: TextStyle().copyWith(color: Colors.blue),
        recognizer: TapGestureRecognizer()
          ..onTap = () => showDialog(
            context: context,
            builder: (context) => Dialog(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: HTMLWidget(
                  data: text,
                  selectable: true,
                  shrinkWrap: true,
                ),
              ),
            ),
          ),
      ),
    );
  }
}

String convertMarkdownToHtml(String rawInput) {
  // final spoiler = RegExp(r'~!(?:{(.*?)})?([\s\S]*?)!~');

  final initialHtml = md.markdownToHtml(
    rawInput,
    extensionSet: md.ExtensionSet.gitHubFlavored,
    inlineSyntaxes: [md.CodeSyntax(), SpoilerSyntax(), UserMentionSyntax()],
    // extensionSet: markdownConfig.extensionSet,
    // blockSyntaxes: markdownConfig.blockSyntax,
    // blockSyntaxes: [md.FencedCodeBlockSyntax(), BlockSpoilerSyntax()],
    // inlineSyntaxes: markdownConfig.inlineSynyax,
    // withDefaultBlockSyntaxes: false,
    // withDefaultInlineSyntaxes: false,
    // encodeHtml: false,
  );
  final fragment = html_parser.parseFragment(initialHtml);

  void parseTextNodes(dom.Node node) {
    for (final child in List<dom.Node>.from(node.nodes)) {
      if (child is dom.Text && child.text.trim().isNotEmpty) {
        if (node is dom.Element &&
            (node.localName == 'code' || node.localName == 'pre')) {
          continue;
        }
        final parsedInline = md.markdownToHtml(
          child.text,
          extensionSet: md.ExtensionSet.gitHubFlavored,
          // blockSyntaxes: markdownConfig.blockSyntax,
          // blockSyntaxes: [md.FencedCodeBlockSyntax(), BlockSpoilerSyntax()],
          // inlineSyntaxes: markdownConfig.inlineSynyax,
          inlineSyntaxes: [
            md.CodeSyntax(),
            SpoilerSyntax(),
            UserMentionSyntax(),
          ],
          // withDefaultBlockSyntaxes: false,
          // withDefaultInlineSyntaxes: false,
          inlineOnly: true,
        );
        if (parsedInline != child.text) {
          child.replaceWith(html_parser.parseFragment(parsedInline));
        }
      } else if (child is dom.Element) {
        parseTextNodes(child);
      }
    }
  }

  parseTextNodes(fragment);
  return fragment.outerHtml;
}

class MyWidgetFactory extends WidgetFactory with CachedNetworkImageFactory {}

mixin CachedNetworkImageFactory on WidgetFactory {
  /// Uses a custom cache manager.
  // BaseCacheManager? get cacheManager => null;

  @override
  Widget? buildImage(BuildTree meta, ImageMetadata data) {
    final src = data.sources.isNotEmpty ? data.sources.first : null;
    if (src == null) {
      return null;
    }
    final url = src.url;
    if (!url.startsWith(RegExp('https?://'))) {
      return super.buildImageWidget(meta, src);
    }

    final key = UniqueKey();

    return Builder(
      builder: (context) {
        return InkWellImage(
          onTap: meta.element.parent?.localName == 'a'
              ? () => HTMLWidget.onTapLink(
                  context,
                  meta.element.parent?.attributes['href'],
                )
              : null,
          onLongPress: () => ImageViewer.showImage(context, url, tag: key),
          child: Hero(
            tag: key,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: 400),
              child: CachedImage(url),
            ),
          ),
        );
      },
    );
  }
}
