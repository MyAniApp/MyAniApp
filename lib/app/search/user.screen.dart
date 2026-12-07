import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/common/list_tile_circle_avatar.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';
import 'package:myaniapp/graphql/__gen/search_user.graphql.dart';

class UserSearchScreen extends HookWidget {
  const UserSearchScreen({super.key, this.search});

  final String? search;

  @override
  Widget build(BuildContext context) {
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userSearchQuery,
        parseData: Query$UserSearch.fromJson,
        variables: Variables$Query$UserSearch(search: search).toJson(),
        mergeResults: defaultMergeResults("Page.staff"),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: UnderlineInputBorder(
          borderSide: BorderSide(color: context.theme.dividerColor),
        ),
        flexibleSpace: FlexibleSpaceBar(
          background: SafeArea(
            child: TextField(
              autofocus: false,
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: BackButton(),
                ),
                hintText: "Search",
                contentPadding: const EdgeInsets.all(20),
              ),
              onSubmitted: (value) {
                context.replace(
                  Routes.searchUsers(value.isNotEmpty ? value : null),
                );
              },
            ),
          ),
        ),
      ),
      body: GQLWidget(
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
