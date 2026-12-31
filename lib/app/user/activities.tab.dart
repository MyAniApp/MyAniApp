import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:myaniapp/common/activity_card.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/__gen/user_activities.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:mygraphql/graphql.dart';

class UserActivityTab extends HookWidget {
  const UserActivityTab({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final activityType = useState<Enum$ActivityType>(.$unknown);
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userActivitiesQuery,
        variables: Variables$Query$UserActivities(
          userId: id,
          activityType: activityType.value == .$unknown
              ? null
              : activityType.value,
        ).toJson(),
        parseData: Query$UserActivities.fromJson,
        mergeResults: defaultMergeResults("Page.activities"),
      ),
    );

    return GQLWidget(
      refetch: refetch,
      response: snapshot,
      builder: () => RefreshIndicator.adaptive(
        onRefresh: refetch,
        child: PaginationView.list(
          pageInfo: snapshot.parsedData!.Page!.pageInfo!,
          req: (nextPage) => fetchMore(
            variables: Variables$Query$UserActivities.fromJson(
              snapshot.request!.variables,
            ).copyWith(page: nextPage).toJson(),
          ),
          trailing: SliverToBoxAdapter(
            child: IconButton(
              onPressed: () => showModalBottomSheet(
                context: context,
                showDragHandle: true,
                enableDrag: true,
                builder: (context) => RadioGroup<Enum$ActivityType>(
                  groupValue: activityType.value,
                  onChanged: (value) {
                    activityType.value = value ?? .$unknown;
                    context.pop();
                  },
                  child: ListView(
                    children: [
                      RadioListTile<Enum$ActivityType>.adaptive(
                        title: Text("All"),
                        value: .$unknown,
                      ),
                      RadioListTile<Enum$ActivityType>.adaptive(
                        title: Text("Text"),
                        value: .TEXT,
                      ),
                      RadioListTile<Enum$ActivityType>.adaptive(
                        title: Text("List Progress"),
                        value: .MEDIA_LIST,
                      ),
                      RadioListTile<Enum$ActivityType>.adaptive(
                        title: Text("Messages"),
                        value: .MESSAGE,
                      ),
                    ],
                  ),
                ),
              ),
              icon: Icon(Icons.filter_alt_outlined),
            ),
          ),
          itemBuilder: (context, index) {
            var activity = snapshot.parsedData!.Page!.activities![index]!;

            return ActivityCard(activity: activity, refetch: refetch);
          },
          itemCount: snapshot.parsedData!.Page!.activities!.length,
        ),
      ),
    );
  }
}
