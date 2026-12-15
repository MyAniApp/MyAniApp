import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/app/home/forum/screen.dart';
import 'package:myaniapp/common/text_viewall_button.dart';
import 'package:myaniapp/common/thread_card.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/forum_overview.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/settings.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';

class ForumOverviewTab extends HookConsumerWidget {
  const ForumOverviewTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(forumOverviewQuery, parseData: Query$ForumOverview.fromJson),
    );
    final hidePinned = ref.watch(
      settingsProvider.select((value) => value.hidePinned),
    );

    return GQLWidget(
      refetch: refetch,
      response: snapshot,
      builder: () {
        var pinned = snapshot.parsedData!.recent!.threads!.where(
          (e) => e!.isSticky == true,
        );
        var recent = snapshot.parsedData!.recent!.threads!
            .where((e) => e!.isSticky != true)
            .take(4);

        return RefreshIndicator.adaptive(
          onRefresh: refetch,
          child: ListView(
            padding: const EdgeInsets.all(0),
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Text(
                      "Pinned",
                      style: context.theme.textTheme.titleLarge?.bold,
                    ),
                    if (hidePinned)
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text(
                          "(hidden)",
                          style: context.theme.textTheme.labelMedium?.copyWith(
                            color: context.theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        ref
                            .read(settingsProvider.notifier)
                            .updateHidePinned(!hidePinned);
                      },
                      icon: !hidePinned
                          ? Icon(Icons.arrow_drop_up)
                          : Icon(Icons.arrow_drop_down),
                    ),
                  ],
                ),
              ),
              if (!hidePinned)
                GridView(
                  primary: false,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 400,
                    mainAxisExtent: 100,
                  ),
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(0),
                  children: [
                    for (var thread in pinned) ThreadCard(thread: thread!),
                  ],
                ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextViewAllButton(
                      title: "Recent",
                      onTap: () => context.go(Routes.forums(ForumTabs.recent)),
                    ),
                  ),
                  ...recent.map((e) => ThreadCard(thread: e!)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextViewAllButton(
                      title: "Release Discussion",
                      onTap: () => context.go(
                        Routes.forums(ForumTabs.recent, category: 5),
                      ),
                    ),
                  ),
                  ...snapshot.parsedData!.release!.threads!.map(
                    (e) => ThreadCard(thread: e!),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextViewAllButton(
                      title: "New",
                      onTap: () => context.go(Routes.forums(ForumTabs.$new)),
                    ),
                  ),
                  ...snapshot.parsedData!.$new!.threads!.map(
                    (e) => ThreadCard(thread: e!),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
