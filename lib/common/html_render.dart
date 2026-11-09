import 'dart:async';

import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';
// import 'package:hyper_render/hyper_render.dart' hide CachedImage;
// import 'package:markdown/markdown.dart' show markdownToHtml;
// import 'package:markdown_widget/markdown_widget.dart' hide ImageViewer;
import 'package:myaniapp/common/cached_image.dart';
import 'package:myaniapp/common/image_viewer.dart';
import 'package:myaniapp/common/ink_well_image.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:markdown/markdown.dart' as md;
import 'package:myaniapp/common/markdown/generator/media_card.dart';
import 'package:myaniapp/common/markdown/generator/spoiler.dart';
import 'package:myaniapp/common/markdown/syntax/user_mention.dart';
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
    // return SelectionArea(child: Text(convertMixedMarkdownToHtml(html)));

    final widget = Padding(
      padding: padding,
      child: HtmlWidget(
        convertMixedMarkdownToHtml(data),
        renderMode: (!body || shrinkWrap == true) ? .listView : .column,
        factoryBuilder: () => MyWidgetFactory(),
        customWidgetBuilder: (element) {
          if (element.localName == 'spoiler' ||
              element.attributes['rel'] == 'spoiler' ||
              element.classes.contains("markdown_spoiler")) {
            return SpoilerText(text: element.innerHtml);
          }

          return null;
        },
        onTapUrl: (url) => onTapLink(context, url),
      ),
    );

    if (selectable == true) return SelectionArea(child: widget);

    return widget;
  }

  FutureOr<bool> onTapLink(BuildContext context, String? href) {
    print(href);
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
          if (uri.pathSegments[1] == "staff") {
            context.push(Routes.staff(int.parse(uri.pathSegments[1])));
          } else if (uri.pathSegments[1] == 'character') {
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
      launchUrl(uri, mode: LaunchMode.externalApplication);
      return true;
    }

    return false;
  }
}

class SpoilerText extends StatelessWidget {
  const SpoilerText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return InlineCustomWidget(
      child: RichText(
        text: TextSpan(
          text: "[Spoiler]",
          style: (TextStyle()).copyWith(color: Colors.blue),
          recognizer: TapGestureRecognizer()
            ..onTap = () => showDialog(
              context: goRouter.configuration.navigatorKey.currentContext!,
              builder: (context) => Dialog(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 50,
                  ),
                  child: HTMLWidget(
                    data: text,
                    // shrinkWrap: true,
                  ),
                ),
              ),
            ),
        ),
      ),
    );
  }
}

// class MyCardPlugin implements HyperNodePlugin {
//   @override
//   List<String> get tagNames => ['my-card'];
//   @override
//   bool get isInline => false;

//   @override
//   Widget? buildWidget(UDTNode node, HyperPluginBuildContext ctx) {
//     return Center(child: Text(node.textContent));
//     // Return null to fall through to default rendering.
//   }
// }

final _codeBlock = RegExp(r'(`+(?!`))((?:.|\n)*?[^`])\1(?!`)');

String convertMixedMarkdownToHtml(String rawInput) {
  // 1. Run initial Markdown-to-HTML pass (handles outer Markdown & inline HTML)
  // final initialHtml = md.markdownToHtml(
  //   rawInput,
  //   extensionSet: md.ExtensionSet.gitHubWeb,
  //   inlineSyntaxes: [SpoilerSyntax()],
  // );

  // return initialHtml;

  final fragment = html_parser.parseFragment(
    rawInput.replaceAllMapped(_codeBlock, (match) => escapeHtml(match[0]!)),
  );

  void parseTextNodes(dom.Node node) {
    for (final child in List<dom.Node>.from(node.nodes)) {
      if (child is dom.Text && child.text.trim().isNotEmpty) {
        if (node is dom.Element &&
            (node.localName == 'code' || node.localName == 'pre')) {
          continue;
        }
        final parsedInline = md.markdownToHtml(
          child.text.trim(),
          extensionSet: md.ExtensionSet.gitHubWeb,
          inlineOnly: true,
          inlineSyntaxes: [
            md.CodeSyntax(),
            SpoilerSyntax(),
            UserMentionSyntax(),
          ],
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
  Widget? buildImageWidget(BuildTree meta, ImageSource src) {
    final url = src.url;
    if (!url.startsWith(RegExp('https?://'))) {
      return super.buildImageWidget(meta, src);
    }

    return Builder(
      builder: (context) {
        return InkWellImage(
          onLongPress: () => ImageViewer.showImage(context, url, tag: url),
          child: Hero(
            tag: url,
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
