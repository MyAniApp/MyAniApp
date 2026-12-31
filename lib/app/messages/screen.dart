import 'package:flutter_hooks/flutter_hooks.dart' hide useTabController;
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_hooks/material_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myaniapp/common/comment.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/common/list_tile_circle_avatar.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/fragments/message_activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/messages.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';
import 'package:timeago/timeago.dart' as timeago;

class MessagesScreen extends HookWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 2);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        bottom: TabBar(
          controller: tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Inbox'),
            Tab(text: 'Sent'),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: const [Inbox(), SentMessages()],
      ),
    );
  }
}

class Inbox extends StatefulWidget {
  const Inbox({super.key});

  @override
  State<Inbox> createState() => _InboxState();
}

class _InboxState extends State<Inbox>
    with AutomaticKeepAliveClientMixin<Inbox> {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const _InboxContent();
  }

  @override
  bool get wantKeepAlive => true;
}

class _InboxContent extends HookConsumerWidget {
  const _InboxContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userProvider.select((value) => value?.value?.id));

    final (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        receivedMessagesQuery,
        variables: Variables$Query$ReceivedMessages(userId: userId).toJson(),
        parseData: Query$ReceivedMessages.fromJson,
        mergeResults: defaultMergeResults("Page.activities"),
      ),
    );

    if (snapshot.parsedData?.Page?.activities?.isEmpty == true) {
      return const Center(child: Text('No messages yet'));
    }

    return RefreshIndicator.adaptive(
      onRefresh: refetch,
      child: GQLWidget(
        response: snapshot,
        refetch: refetch,
        builder: () => PaginationView.list(
          req: (nextPage) => fetchMore(
            variables: Variables$Query$ReceivedMessages.fromJson(
              snapshot.request!.variables,
            ).copyWith(page: nextPage).toJson(),
          ),
          pageInfo: snapshot.parsedData!.Page!.pageInfo!,
          itemBuilder: (context, index) {
            final message = snapshot.parsedData!.Page!.activities![index];
            if (message
                is Query$ReceivedMessages$Page$activities$$MessageActivity) {
              return ListTile(
                leading: ListTileCircleAvatar(
                  url: message.messenger!.avatar!.large!,
                ),
                title: Wrap(
                  children: [
                    Text(
                      "${message.messenger!.name} - ${timeago.format(message.createdAt.dateFromTimestamp())}",
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    if (message.isPrivate == true)
                      CommentBadge(text: ["Private"]),
                  ],
                ),
                subtitle: Text(
                  message.message ?? '',
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
                onTap: () => context.push(Routes.activity(message.id)),
              );
            }
            return const SizedBox.shrink();
          },
          itemCount: snapshot.parsedData!.Page!.activities!.length,
        ),
      ),
    );
  }
}

class SentMessages extends StatefulWidget {
  const SentMessages({super.key});

  @override
  State<SentMessages> createState() => _SentMessagesState();
}

class _SentMessagesState extends State<SentMessages>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return const _SentMessages();
  }
}

class _SentMessages extends HookConsumerWidget {
  const _SentMessages({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(userProvider.select((value) => value?.value?.id));

    final (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        sentMessagesQuery,
        variables: Variables$Query$SentMessages(messengerId: userId).toJson(),
        parseData: Query$SentMessages.fromJson,
        mergeResults: defaultMergeResults("Page.activities"),
      ),
    );

    if (snapshot.parsedData?.Page?.activities?.isEmpty == true) {
      return const Center(child: Text('No messages yet'));
    }

    return RefreshIndicator.adaptive(
      onRefresh: refetch,
      child: GQLWidget(
        response: snapshot,
        refetch: refetch,
        builder: () => PaginationView.list(
          req: (nextPage) => fetchMore(
            variables: Variables$Query$SentMessages.fromJson(
              snapshot.request!.variables,
            ).copyWith(page: nextPage).toJson(),
          ),
          pageInfo: snapshot.parsedData!.Page!.pageInfo!,
          itemBuilder: (context, index) {
            final message = snapshot.parsedData!.Page!.activities![index];
            if (message
                is Query$SentMessages$Page$activities$$MessageActivity) {
              return ListTile(
                leading: ListTileCircleAvatar(
                  url: message.recipient!.avatar!.large!,
                ),
                title: Wrap(
                  children: [
                    Text(
                      "${message.recipient!.name} - ${timeago.format(message.createdAt.dateFromTimestamp())}",
                      maxLines: 2,
                      overflow: .ellipsis,
                    ),
                    if (message.isPrivate == true)
                      CommentBadge(text: ["Private"]),
                  ],
                ),
                subtitle: Text(
                  message.message ?? '',
                  maxLines: 1,
                  overflow: .ellipsis,
                ),
                onTap: () => context.push(Routes.activity(message.id)),
              );
            }
            return const SizedBox.shrink();
          },
          itemCount: snapshot.parsedData!.Page!.activities!.length,
        ),
      ),
    );
  }
}
