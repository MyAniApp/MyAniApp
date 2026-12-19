import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/common/list_tile_circle_avatar.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';
import 'package:myaniapp/graphql/__gen/search_user.graphql.dart';

class UserSearchScreen extends HookWidget {
  const UserSearchScreen(this.search, {super.key});

  final String? search;

  @override
  Widget build(BuildContext context) {
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userSearchQuery,
        parseData: Query$UserSearch.fromJson,
        variables: Variables$Query$UserSearch(search: search).toJson(),
        mergeResults: defaultMergeResults("Page.users"),
      ),
    );

    return Material(
      child: GQLWidget(
        refetch: refetch,
        response: snapshot,
        builder: () => GraphqlPagination(
          pageInfo: snapshot.parsedData!.Page!.pageInfo!,
          req: (nextPage) => fetchMore(
            variables: Variables$Query$UserSearch.fromJson(
              snapshot.request!.variables,
            ).copyWith(page: nextPage).toJson(),
          ),
          child: ListView.builder(
            itemCount: snapshot.parsedData!.Page!.users!.length,
            itemBuilder: (context, index) {
              final user = snapshot.parsedData!.Page!.users![index]!;
              return ListTile(
                leading: ListTileCircleAvatar(url: user.avatar!.large!),
                title: Text(user.name),
                onTap: () {
                  context.push(Routes.user(user.name));
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
