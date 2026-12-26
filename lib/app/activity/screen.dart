import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myaniapp/common/activity_card.dart';
import 'package:myaniapp/common/comment.dart';
import 'package:myaniapp/common/dialogs/confirmation.dart';
import 'package:myaniapp/common/markdown_editor.dart';
import 'package:myaniapp/common/markdown/markdown.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/common/show.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/list_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/message_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/text_activity.graphql.dart';
import 'package:myaniapp/graphql/mutations.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:myaniapp/utils.dart';
import 'package:mygraphql/graphql.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ActivityScreen extends HookConsumerWidget {
  const ActivityScreen({super.key, required this.id, this.placeholder});

  final int id;
  final dynamic placeholder;

  void reply(
    WidgetRef ref,
    BuildContext context,
    dynamic activity,
    QueryRefetch refetch,
  ) {
    requiredLogin(
      ref,
      "reply",
      () => MarkdownEditor.show(
        context,
        leading: ActivityCard(
          activity: activity,
          hasTap: false,
          withFooter: false,
        ),
        onSave: (text) => mutationSaveActivityReply(
          activity.id,
          text,
        ).then((value) => refetch()),
      ),
    )();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        activityQuery,
        variables: Variables$Query$Activity(id: id).toJson(),
        parseData: Query$Activity.fromJson,
        mergeResults: defaultMergeResults("replies.activityReplies"),
      ),
    );

    return GQLWidget(
      refetch: refetch,
      response: snapshot,
      loading: null,
      error: Scaffold(
        appBar: AppBar(),
        body: GraphqlError(
          exception: (snapshot.errors, snapshot.linkError),
          refetch: refetch,
        ),
      ),
      builder: () {
        dynamic placeholder =
            (GoRouterState.of(context).extra as Map?)?["activity"];

        if (snapshot.loading == true &&
            placeholder is! Fragment$ListActivity &&
            placeholder is! Fragment$TextActivity &&
            placeholder is! Fragment$MessageActivity) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator.adaptive()),
          );
        }

        var data = snapshot.parsedData;

        var view = CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              actions: [
                if (data?.activity != null)
                  IconButton(
                    onPressed: () async {
                      final url =
                          "https://anilist.co/activity/${((data!.activity! as dynamic).id)}";
                      if (await canLaunchUrlString(url)) launchUrlString(url);
                    },
                    icon: Icon(Icons.open_in_browser),
                  ),
              ],
            ),
            SliverToBoxAdapter(
              child: ActivityCard(
                activity: data?.activity ?? placeholder,
                hasTap: false,
                refetch: refetch,
                onReply: () => reply(
                  ref,
                  context,
                  (data?.activity ?? placeholder),
                  refetch,
                ),
              ),
            ),
            SliverAppBar(
              primary: false,
              automaticallyImplyLeading: false,
              pinned: true,
              surfaceTintColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(
                background: InkWell(
                  onTap: () => reply(
                    ref,
                    context,
                    (data?.activity ?? placeholder),
                    refetch,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 1,
                          color:
                              context.theme.colorScheme.surfaceContainerHighest,
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Post a reply",
                        style: context.theme.textTheme.bodyLarge?.copyWith(
                          color: context.theme.hintColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Show(
              when: data != null,
              fallback: const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator.adaptive()),
              ),
              child: () => SliverList.builder(
                itemBuilder: (context, index) {
                  var comment = data.replies!.activityReplies![index]!;

                  return Comment(
                    collapsible: true,
                    avatar: comment.user!.avatar!.large!,
                    username: comment.user!.name,
                    createdAt: comment.createdAt,
                    onAvatarTap: () => context.push(
                      Routes.user(comment.user!.name),
                      extra: {"placeholder": comment.user},
                    ),
                    body: MarkdownWidget.body(
                      data: comment.text!,
                      selectable: true,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    footer: Wrap(
                      crossAxisAlignment: .center,
                      children: [
                        CommentLikeButton(
                          isLiked: comment.isLiked == true,
                          likeCount: comment.likeCount,
                          id: comment.id,
                          type: .ACTIVITY_REPLY,
                          onPressed: () => mutationToggleLike(
                            .ACTIVITY_REPLY,
                            comment.id,
                          ).then((_) => refetch(.cacheFirst)),
                        ),
                        if (comment.user!.id ==
                            ref.read(userProvider).value?.id)
                          IconButton(
                            onPressed: () => ConfirmationDialog.show(
                              context,
                              "reply",
                              () => mutationDeleteActivityReply(
                                comment.id,
                              ).then((_) => refetch()),
                              delete: true,
                            ),
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                      ],
                    ),
                    badge: [
                      if (comment.user!.moderatorRoles?.isNotEmpty == true)
                        CommentBadge(
                          text: comment.user!.moderatorRoles!.fold(
                            [],
                            (previousValue, element) => [
                              ...previousValue,
                              element!.name,
                            ],
                          ),
                        ),
                      if (comment.user!.donatorTier != 0 &&
                          comment.user!.donatorBadge != null)
                        CommentBadge(text: [comment.user!.donatorBadge!]),
                    ],
                  );
                },
                itemCount: data!.replies!.activityReplies!.length,
              ),
            ),
          ],
        );

        return Scaffold(
          body: Show(
            when: data != null,
            fallback: view,
            child: () => GraphqlPagination(
              pageInfo: data!.replies!.pageInfo!,
              req: (nextPage) => fetchMore(
                variables: Variables$Query$Activity.fromJson(
                  snapshot.request!.variables,
                ).copyWith(page: nextPage).toJson(),
              ),
              child: view,
            ),
          ),
        );
      },
    );
  }
}
