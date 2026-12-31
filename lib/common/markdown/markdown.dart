import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart' as md3;
import 'package:go_router/go_router.dart';
import "package:markdown/markdown.dart" as md2;
import 'package:myaniapp/common/cached_image.dart';
import 'package:myaniapp/common/dialogs/confirmation.dart';
import 'package:myaniapp/common/image_viewer.dart';
import 'package:myaniapp/common/ink_well_image.dart';
import 'package:myaniapp/common/markdown/generator/image.dart';
import 'package:myaniapp/common/markdown/generator/spoiler.dart';
import 'package:myaniapp/common/markdown/syntax/html_tag.dart';
import 'package:myaniapp/common/markdown/syntax/heading.dart';
import 'package:myaniapp/common/markdown/syntax/link.dart';
import 'package:myaniapp/common/markdown/syntax/loose_emphasis.dart';
import 'package:myaniapp/common/markdown/syntax/user_mention.dart';
import 'package:myaniapp/routes.dart';
import 'package:url_launcher/url_launcher.dart';

class MarkdownWidget extends StatelessWidget {
  const MarkdownWidget({
    super.key,
    required this.data,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.body = false,
    this.selectable,
    this.shrinkWrap,
  });

  final String data;
  final bool body;
  final EdgeInsets padding;
  final bool? selectable;
  final bool? shrinkWrap;

  const MarkdownWidget.body({
    super.key,
    required this.data,
    this.body = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.selectable,
    this.shrinkWrap,
  });

  @override
  Widget build(BuildContext context) {
    final styleSheet = md3.MarkdownStyleSheet.fromTheme(Theme.of(context))
      ..styles['u'] = Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(decoration: TextDecoration.underline);
    final inlineSyntaxes = [
      SpoilerSyntax(),
      md2.DecodeHtmlSyntax(),
      HtmlAnchorSyntax(),
      AnilistImageSyntax(),
      HtmlImageSyntax(),
      HtmlInlineTagSyntax(),
      UserMentionSyntax(),
      MarkdownLinkSyntax(),
      md2.AutolinkSyntax(),
      md2.LineBreakSyntax(),
      LooseEmphasisSyntax(),
      md2.StrikethroughSyntax(),
      md2.CodeSyntax(),
      md2.ImageSyntax(),
      md2.SoftLineBreakSyntax(),
    ];
    final blockSyntaxes = [
      HtmlBlockTagSyntax(),
      const md2.TableSyntax(),
      const md2.FootnoteDefSyntax(),
      const md2.EmptyBlockSyntax(),
      const md2.SetextHeaderSyntax(),
      CustomHeaderSyntax(),
      const md2.CodeBlockSyntax(),
      const md2.BlockquoteSyntax(),
      const md2.HorizontalRuleSyntax(),
      const md2.UnorderedListSyntax(),
      const md2.OrderedListSyntax(),
      const md2.UnorderedListWithCheckboxSyntax(),
      const md2.OrderedListWithCheckboxSyntax(),
      const md2.LinkReferenceDefinitionSyntax(),
      const md2.ParagraphSyntax(),
    ];
    final builders = {
      'center': CenterBuilder(),
      'spoiler': SpoilerBuilder(),
      'img': ImageBuilder(
        onTapLink: (text, href, title) => onTapLink(context, text, href, title),
      ),
    };
    final markdownData = normalizeMultilineSpoilers(
      normalizeAniListMarkup(data),
    );

    if (body) {
      return Padding(
        padding: padding,
        child: md3.MarkdownBody(
          data: markdownData,
          selectable: selectable ?? false,
          shrinkWrap: shrinkWrap ?? true,
          styleSheet: styleSheet,
          blockSyntaxes: blockSyntaxes,
          inlineSyntaxes: inlineSyntaxes,
          extensionSet: md2.ExtensionSet.gitHubFlavored,
          withDefaultBlockSyntaxes: false,
          withDefaultInlineSyntaxes: false,
          builders: builders,
          onTapLink: (text, href, title) =>
              onTapLink(context, text, href, title),
        ),
      );
    }

    return md3.Markdown(
      data: markdownData,
      selectable: selectable ?? false,
      shrinkWrap: shrinkWrap ?? false,
      padding: padding,
      styleSheet: styleSheet,
      blockSyntaxes: blockSyntaxes,
      inlineSyntaxes: inlineSyntaxes,
      extensionSet: md2.ExtensionSet.gitHubFlavored,
      withDefaultBlockSyntaxes: false,
      withDefaultInlineSyntaxes: false,
      builders: builders,
      onTapLink: (text, href, title) => onTapLink(context, text, href, title),
    );
  }

  void onTapLink(
    BuildContext context,
    String text,
    String? href,
    String title,
  ) {
    if (href == null) return;
    var uri = Uri.tryParse(href);
    if (uri?.host == 'anilist.co') {
      try {
        if (['anime', 'manga'].contains(uri!.pathSegments.first)) {
          context.push(Routes.media(int.parse(uri.pathSegments[1])));
          return;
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
          return;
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
            context.push(Routes.thread(int.parse(uri.pathSegments[2])));
          }
          return;
        } else if (uri.pathSegments.first == 'activity') {
          context.push(Routes.activity(int.parse(uri.pathSegments[1])));
          return;
        }
      } catch (err) {}
    }
    if (uri != null) {
      ConfirmationDialog.show(
        context,
        "open \"${uri.toString()}\"",
        () => launchUrl(uri, mode: LaunchMode.externalApplication),
      );
    }
  }
}

class CenterBuilder extends md3.MarkdownElementBuilder {
  @override
  bool isBlockElement() => true;

  @override
  Widget? visitElementAfterWithContext(
    BuildContext context,
    md2.Element element,
    TextStyle? preferredStyle,
    TextStyle? parentStyle,
  ) {
    return Center(
      child: MarkdownWidget.body(
        data: element.attributes['data-source'] ?? element.textContent,
        padding: EdgeInsets.zero,
        shrinkWrap: true,
      ),
    );
  }
}

class SpoilerBuilder extends md3.MarkdownElementBuilder {
  @override
  Widget? visitElementAfterWithContext(
    BuildContext context,
    md2.Element element,
    TextStyle? preferredStyle,
    TextStyle? parentStyle,
  ) {
    final label = element.attributes['data-label'] ?? 'Spoiler';

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => showDialog<void>(
        context: context,
        builder: (context) => Dialog(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: MarkdownWidget.body(
              data: element.textContent,
              selectable: true,
              shrinkWrap: true,
            ),
          ),
        ),
      ),
      child: Text(
        '[$label]',
        style: (preferredStyle ?? TextStyle()).copyWith(color: Colors.blue),
      ),
    );
  }
}

class MarkdownErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget Function() fallback;
  const MarkdownErrorBoundary({
    super.key,
    required this.child,
    required this.fallback,
  });

  @override
  State<MarkdownErrorBoundary> createState() => _MarkdownErrorBoundaryState();
}

class _MarkdownErrorBoundaryState extends State<MarkdownErrorBoundary> {
  final Widget Function(FlutterErrorDetails) _originalBuilder =
      ErrorWidget.builder;

  @override
  void initState() {
    super.initState();
    ErrorWidget.builder = (FlutterErrorDetails details) {
      if (mounted) {
        // setState(() {
        //   _hasError = true;
        //   _errorLog = details.exceptionAsString();
        // });
        return widget.fallback();
      }
      return _originalBuilder(details);
    };
  }

  @override
  void dispose() {
    ErrorWidget.builder = _originalBuilder;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
