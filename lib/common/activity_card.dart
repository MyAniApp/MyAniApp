import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:myaniapp/common/cached_image.dart';
import 'package:myaniapp/common/comment.dart';
import 'package:myaniapp/common/dialogs/confirmation.dart';
import 'package:myaniapp/common/html_render.dart';
import 'package:myaniapp/common/ink_well_image.dart';
import 'package:myaniapp/common/markdown_editor.dart';
import 'package:myaniapp/common/media_cards/grid_card.dart';
import 'package:myaniapp/common/media_cards/sheet.dart';
import 'package:myaniapp/common/markdown/markdown.dart';
import 'package:myaniapp/constants.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/list_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/message_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/text_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/mutations.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:myaniapp/utils.dart';
import 'package:mygraphql/graphql.dart';

class ActivityCard extends StatelessWidget {
  const ActivityCard({
    super.key,
    this.activity,
    this.hasTap = true,
    // this.onDeleted,
    this.refetch,
    this.withFooter = true,
    this.onReply,
  }) : assert(
         activity is Fragment$ListActivity ||
             activity is Fragment$TextActivity ||
             activity is Fragment$MessageActivity,
       );

  final dynamic activity;
  final bool hasTap;
  final QueryRefetch? refetch;
  final bool withFooter;
  final VoidCallback? onReply;

  @override
  Widget build(BuildContext context) {
    var footer = withFooter
        ? _ActivityCardFooter(
            id: activity.id,
            isLiked: activity.isLiked ?? false,
            isLocked: activity.isLocked ?? false,
            isSubscribed: activity.isSubscribed ?? false,
            likeCount: activity.likeCount,
            refetch: refetch,
            replyCount: activity.replyCount,
            userId: activity.userId,
            type: activity.type,
            text: activity is Fragment$TextActivity
                ? activity.text
                : activity is Fragment$MessageActivity
                ? activity.message
                : null,
          )
        : null;

    if (activity is Fragment$ListActivity) {
      var a = activity as Fragment$ListActivity;
      return Card(
        child: Comment(
          decoration: BoxDecoration(),
          collapsible: false,
          onAvatarTap: () => context.push(
            Routes.user(a.user!.name),
            extra: {"placeholder": a.user},
          ),
          onTap: hasTap
              ? () => context.push(
                  Routes.activity(a.id),
                  extra: {"placeholder": a},
                )
              : null,
          avatar: a.user!.avatar!.large!,
          username: a.user!.name,
          badge: [
            if (a.user!.moderatorRoles?.isNotEmpty == true)
              CommentBadge(
                text: a.user!.moderatorRoles!.fold(
                  [],
                  (previousValue, element) => [...previousValue, element!.name],
                ),
              ),
            if (a.user!.donatorTier != 0)
              CommentBadge(text: [a.user!.donatorBadge!]),
          ],
          createdAt: a.createdAt,
          footer: footer,
          body: Padding(
            padding: const EdgeInsets.only(bottom: 8, left: 8, right: 8),
            child: Row(
              children: [
                InkWellImage(
                  borderRadius: imageRadius,
                  onTap: () => context.push(
                    Routes.media(a.media!.id),
                    extra: {"placeholder": a.media},
                  ),
                  onLongPress: () => MediaSheet.show(context, a.media!),
                  child: SizedBox(
                    height: 100,
                    width: 70,
                    child: ClipRRect(
                      borderRadius: imageRadius,
                      child: BlurImage(
                        enabled: a.media!.isAdult ?? false,
                        child: CachedImage(
                          a.media!.coverImage!.extraLarge!,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: toBeginningOfSentenceCase(a.status!)),
                        if (a.progress != null)
                          TextSpan(text: " ${a.progress!} of"),
                        TextSpan(
                          text: " ${a.media!.title!.userPreferred}",
                          style: const TextStyle(color: Colors.blue),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => context.push(
                              Routes.media(a.media!.id),
                              extra: {"placeholder": a.media},
                            ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (activity is Fragment$TextActivity) {
      // print(activity.text);
      var a = activity as Fragment$TextActivity;
      return Card(
        child: Comment(
          decoration: BoxDecoration(),
          collapsible: false,
          onTap: hasTap
              ? () => context.push(
                  Routes.activity(a.id),
                  extra: {"placeholder": a},
                )
              : null,
          onAvatarTap: () => context.push(
            Routes.user(a.user!.name),
            extra: {"placeholder": a.user},
          ),
          avatar: a.user!.avatar!.large!,
          username: a.user!.name,
          createdAt: a.createdAt,
          footer: footer,
          body: MarkdownWidget.body(data: a.text!, selectable: !hasTap),
        ),
      );
    } else if (activity is Fragment$MessageActivity) {
      var a = activity as Fragment$MessageActivity;

      return Card(
        child: Comment(
          decoration: BoxDecoration(),
          avatar: a.messenger?.avatar?.large ?? anilistDefaultImage,
          username: a.messenger?.name ?? "Unknown",
          createdAt: a.createdAt,
          body: MarkdownWidget.body(data: a.message!, selectable: true),
          footer: footer,
          collapsible: false,
          onTap: hasTap
              ? () => context.push(
                  Routes.activity(a.id),
                  extra: {"placeholder": a},
                )
              : null,
          badge: [
            if (a.isPrivate == true) CommentBadge(text: ["Private"]),
          ],
          onAvatarTap: () => context.push(
            Routes.user(a.messenger!.name),
            extra: {"placeholder": a.messenger},
          ),
        ),
      );
    }

    return Text(activity.toString());
  }
}

class _ActivityCardFooter extends ConsumerWidget {
  const _ActivityCardFooter({
    required this.replyCount,
    required this.likeCount,
    required this.isLiked,
    required this.isSubscribed,
    required this.isLocked,
    required this.id,
    required this.userId,
    this.refetch,
    required this.type,
    this.text,
  });

  final int replyCount;
  final int likeCount;
  final bool isLiked;
  final bool isSubscribed;
  final bool isLocked;
  final int id;
  final int userId;
  final Enum$ActivityType type;
  final QueryRefetch? refetch;
  final String? text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var thisUserId = ref.read(userProvider.select((value) => value.value?.id));

    return ResponsiveActionBar(
      actions: [
        ActionItem(
          label: likeCount.abbreviate(),
          menuLabel: "${likeCount.abbreviate()} likes",
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          onPressed: requiredLogin(
            ref,
            "like an activity",
            () => mutationToggleLike(
              .ACTIVITY,
              id,
            ).then((_) => refetch?.call(FetchPolicy.cacheOnly)),
          ),
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll(
              isLiked ? Colors.red : context.theme.colorScheme.onSurface,
            ),
          ),
          onLongPress: () => showModalBottomSheet(
            context: context,
            builder: (context) => LikesSheet(id: id!, type: .ACTIVITY),
          ),
        ),
        if (!isLocked)
          ActionItem(
            menuLabel: "${replyCount.abbreviate()} replies",
            label: replyCount.abbreviate(),
            style: ButtonStyle(
              foregroundColor: WidgetStatePropertyAll(
                context.theme.colorScheme.onSurface,
              ),
            ),
            icon: Icons.mode_comment_outlined,
            onPressed: () {},
          ),
        ActionItem(
          menuLabel: isSubscribed == true ? "Unsubscribe" : "Subscribe",
          icon: isSubscribed == true
              ? Icons.notifications_active
              : Icons.notifications_none,
          onPressed: () => mutationToggleSubscription(
            .activity,
            id,
            !isSubscribed,
          ).then((_) => refetch?.call(.cacheOnly)),
          style: ButtonStyle(
            foregroundColor: WidgetStatePropertyAll(
              isSubscribed == true
                  ? Colors.yellow
                  : context.theme.colorScheme.onSurface,
            ),
          ),
        ),
        if (thisUserId == userId) ...[
          if (type == .TEXT || type == .MESSAGE)
            ActionItem(
              menuLabel: "Edit",
              icon: Icons.edit,
              onPressed: () => MarkdownEditor.show(
                context,
                text: text,
                // onSave: (text) {},
                onSave: (text) => type == .TEXT
                    ? mutationSaveTextActivity(
                        text,
                        id: id,
                      ).then((_) => refetch?.call(.cacheOnly))
                    : type == .MESSAGE
                    ? mutationSaveMessageActivity(
                        text,
                        id: id,
                      ).then((_) => refetch?.call(.cacheOnly))
                    : null,
                hint: "Edit post",
              ),
            ),
          ActionItem(
            menuLabel: "Delete activity",
            icon: Icons.delete,
            style: ButtonStyle(
              foregroundColor: WidgetStatePropertyAll(Colors.red),
            ),
            onPressed: requiredLogin(
              ref,
              "delete an activity",
              () => ConfirmationDialog.show(
                context,
                "activity",
                delete: true,
                () => gqlClient
                    .query(
                      GQLRequest(
                        deleteActivityQuery,
                        variables: Variables$Mutation$DeleteActivity(
                          id: id,
                        ).toJson(),
                      ),
                    )
                    .last
                    .then((_) => refetch?.call()),
              ),
            ),
          ),
        ],
      ],
    );

    return Row(
      spacing: 5,
      children: [
        CommentLikeButton(
          isLiked: isLiked,
          likeCount: likeCount,
          id: id,
          type: .ACTIVITY,
          onPressed: () => requiredLogin(
            ref,
            "like an activity",
            () => mutationToggleLike(
              .ACTIVITY,
              id,
            ).then((_) => refetch?.call(FetchPolicy.cacheOnly)),
          ),
        ),
        if (!isLocked)
          TextButton.icon(
            label: Text(replyCount.abbreviate()),
            icon: Icon(Icons.mode_comment_outlined),
            onPressed: null,
            style: ButtonStyle(
              foregroundColor: WidgetStatePropertyAll(
                context.theme.colorScheme.onSurface,
              ),
            ),
          ),
        SizedBox(width: 5),
        IconButton(
          icon: Icon(
            isSubscribed == true
                ? Icons.notifications_active
                : Icons.notifications_none,
            color: isSubscribed == true ? Colors.yellow : null,
          ),
          onPressed: () => mutationToggleSubscription(
            .activity,
            id,
            !isSubscribed,
          ).then((_) => refetch?.call()),
        ),
        if (thisUserId == userId)
          IconButton(
            onPressed: requiredLogin(
              ref,
              "delete an activity",
              () => ConfirmationDialog.show(
                context,
                "activity",
                () => gqlClient
                    .query(
                      GQLRequest(
                        deleteActivityQuery,
                        variables: Variables$Mutation$DeleteActivity(
                          id: id,
                        ).toJson(),
                      ),
                    )
                    .last
                    .then((_) => refetch?.call()),
              ),
            ),
            icon: const Icon(Icons.delete, color: Colors.red),
          ),
      ],
    );
  }
}

class ActionItem {
  final String? label;
  final String menuLabel;
  final IconData icon;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final ButtonStyle? style;

  const ActionItem({
    this.label,
    required this.icon,
    required this.onPressed,
    this.onLongPress,
    this.style,
    required this.menuLabel,
  });
}

class ResponsiveActionBar extends StatelessWidget {
  final List<ActionItem> actions;
  final double itemWidth; // Estimated width per inline button
  final double overflowButtonWidth;

  const ResponsiveActionBar({
    super.key,
    required this.actions,
    this.itemWidth = 80,
    this.overflowButtonWidth = 48.0,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;

        // Check if all actions fit without an overflow button
        int visibleCount = (maxWidth / itemWidth).floor();
        if (visibleCount < actions.length) {
          // Reserve space for the overflow menu icon
          visibleCount = ((maxWidth - overflowButtonWidth) / itemWidth)
              .floor()
              .clamp(0, actions.length);
        } else {
          visibleCount = actions.length;
        }

        final visibleActions = actions.take(visibleCount).toList();
        final overflowActions = actions.skip(visibleCount).toList();

        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 5,
          children: [
            for (final action in visibleActions)
              if (action.label != null && action.label!.isNotEmpty)
                TextButton.icon(
                  label: Text(action.label!),
                  icon: Icon(action.icon),
                  onPressed: action.onPressed,
                  onLongPress: action.onLongPress,
                  style: action.style,
                )
              else
                IconButton(
                  icon: Icon(action.icon),
                  tooltip: action.label,
                  onPressed: action.onPressed,
                  style: action.style,
                  onLongPress: action.onLongPress,
                ),
            if (overflowActions.isNotEmpty)
              PopupMenuButton<ActionItem>(
                tooltip: 'More actions',
                onSelected: (action) => action.onPressed(),
                itemBuilder: (context) => overflowActions
                    .map(
                      (action) => PopupMenuItem<ActionItem>(
                        value: action,
                        child: Row(
                          children: [
                            Icon(action.icon, size: 20),
                            const SizedBox(width: 12),
                            Flexible(child: Text(action.menuLabel)),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
          ],
        );
      },
    );
  }
}
