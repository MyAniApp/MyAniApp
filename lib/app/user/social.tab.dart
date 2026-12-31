import 'package:material_hooks/material_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' hide useTabController;
import 'package:go_router/go_router.dart';
import 'package:myaniapp/common/comment.dart';
import 'package:myaniapp/common/list_tile_circle_avatar.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/user_social.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';

enum SocialTab { following, followers, mutuals }

class UserSocialTab extends HookWidget {
  const UserSocialTab({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final tab = useState(SocialTab.following);
    final pageController = usePageController();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: SegmentedButton(
            selected: {tab.value},
            onSelectionChanged: (value) {
              final selectedTab = value.first;
              tab.value = selectedTab;
              pageController.animateToPage(
                selectedTab.index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            segments: const [
              ButtonSegment(
                value: SocialTab.following,
                label: Text("Following"),
              ),
              ButtonSegment(
                value: SocialTab.followers,
                label: Text("Followers"),
              ),
              ButtonSegment(value: SocialTab.mutuals, label: Text("Mutuals")),
            ],
          ),
        ),
        Expanded(
          child: PageView(
            controller: pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              UserFollowing(id: id),
              UserFollowers(id: id),
              UserMutuals(id: id),
            ],
          ),
        ),
      ],
    );
  }
}

class UserFollowing extends StatefulWidget {
  const UserFollowing({super.key, required this.id});
  final int id;

  @override
  State<UserFollowing> createState() => _UserFollowingState();
}

class _UserFollowingState extends State<UserFollowing>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _UserFollowing(id: widget.id);
  }

  @override
  bool get wantKeepAlive => true;
}

class _UserFollowing extends HookWidget {
  const _UserFollowing({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userFollowingQuery,
        variables: Variables$Query$UserFollowing(id: id).toJson(),
        parseData: Query$UserFollowing.fromJson,
        mergeResults: defaultMergeResults("Page.following"),
      ),
    );

    return GQLWidget(
      response: snapshot,
      refetch: refetch,
      builder: () => PaginationView.list(
        req: (nextPage) => fetchMore(
          variables: Variables$Query$UserFollowing.fromJson(
            snapshot.request!.variables,
          ).copyWith(page: nextPage).toJson(),
        ),
        pageInfo: snapshot.parsedData!.Page!.pageInfo!,
        itemBuilder: (context, index) {
          final user = snapshot.parsedData!.Page!.following![index]!;
          return ListTile(
            leading: ListTileCircleAvatar(url: user.avatar!.large!),
            title: Row(
              children: [
                Text(user.name),
                if (user.moderatorRoles?.isNotEmpty == true)
                  CommentBadge(
                    text: user.moderatorRoles!.fold(
                      [],
                      (previousValue, element) => [
                        ...previousValue,
                        element!.name.capitalize(),
                      ],
                    ),
                  ),
                if (user.donatorTier != 0)
                  CommentBadge(text: [user.donatorBadge!]),
              ],
            ),
            onTap: () => context.push(
              Routes.user(user.name),
              extra: {"placeholder": user},
            ),
          );
        },
        itemCount: snapshot.parsedData!.Page!.following!.length,
      ),
    );
  }
}

class UserFollowers extends StatefulWidget {
  const UserFollowers({super.key, required this.id});

  final int id;

  @override
  State<UserFollowers> createState() => _UserFollowersState();
}

class _UserFollowersState extends State<UserFollowers>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _UserFollowers(id: widget.id);
  }
}

class _UserFollowers extends HookWidget {
  const _UserFollowers({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userFollowersQuery,
        variables: Variables$Query$UserFollowers(id: id).toJson(),
        parseData: Query$UserFollowers.fromJson,
        mergeResults: defaultMergeResults("Page.followers"),
      ),
    );

    return GQLWidget(
      response: snapshot,
      refetch: refetch,
      builder: () => PaginationView.list(
        req: (nextPage) => fetchMore(
          variables: Variables$Query$UserFollowers.fromJson(
            snapshot.request!.variables,
          ).copyWith(page: nextPage).toJson(),
        ),
        pageInfo: snapshot.parsedData!.Page!.pageInfo!,
        itemBuilder: (context, index) {
          final user = snapshot.parsedData!.Page!.followers![index]!;
          return ListTile(
            leading: ListTileCircleAvatar(url: user.avatar!.large!),
            title: Row(
              children: [
                Text(user.name),
                if (user.moderatorRoles?.isNotEmpty == true)
                  CommentBadge(
                    text: user.moderatorRoles!.fold(
                      [],
                      (previousValue, element) => [
                        ...previousValue,
                        element!.name.capitalize(),
                      ],
                    ),
                  ),
                if (user.donatorTier != 0)
                  CommentBadge(text: [user.donatorBadge!]),
              ],
            ),
            onTap: () => context.push(
              Routes.user(user.name),
              extra: {"placeholder": user},
            ),
          );
        },
        itemCount: snapshot.parsedData!.Page!.followers!.length,
      ),
    );
  }
}

class UserMutuals extends StatefulWidget {
  const UserMutuals({super.key, required this.id});

  final int id;

  @override
  State<UserMutuals> createState() => _UserMutualsState();
}

class _UserMutualsState extends State<UserMutuals>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _UserMutuals(id: widget.id);
  }
}

class _UserMutuals extends HookWidget {
  const _UserMutuals({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    final (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userMutualsQuery,
        variables: Variables$Query$UserMutuals(id: id).toJson(),
        parseData: Query$UserMutuals.fromJson,
        mergeResults: defaultMergeResults("Page.mutualFollowers"),
      ),
    );

    return GQLWidget(
      response: snapshot,
      refetch: refetch,
      builder: () => PaginationView.list(
        req: (nextPage) => fetchMore(
          variables: Variables$Query$UserMutuals.fromJson(
            snapshot.request!.variables,
          ).copyWith(page: nextPage).toJson(),
        ),
        pageInfo: snapshot.parsedData!.Page!.pageInfo!,
        itemBuilder: (context, index) {
          final user = snapshot.parsedData!.Page!.mutualFollowers![index]!;
          return ListTile(
            leading: ListTileCircleAvatar(url: user.avatar!.large!),
            title: Row(
              children: [
                Text(user.name),
                if (user.moderatorRoles?.isNotEmpty == true)
                  CommentBadge(
                    text: user.moderatorRoles!.fold(
                      [],
                      (previousValue, element) => [
                        ...previousValue,
                        element!.name.capitalize(),
                      ],
                    ),
                  ),
                if (user.donatorTier != 0)
                  CommentBadge(text: [user.donatorBadge!]),
              ],
            ),
            onTap: () => context.push(
              Routes.user(user.name),
              extra: {"placeholder": user},
            ),
          );
        },
        itemCount: snapshot.parsedData!.Page!.mutualFollowers!.length,
      ),
    );
  }
}

// class SocialsView extends StatefulWidget {
//   const SocialsView({
//     super.key,
//     required this.data,
//     required this.request,
//     required this.fetchMore,
//   });

//   final Query$UserSocials data;
//   final GQLRequest request;
//   final QueryHookFetchMore fetchMore;

//   @override
//   State<SocialsView> createState() => _SocialsViewState();
// }

// class _SocialsViewState extends State<SocialsView> {
//   int pageIdx = 0;

//   @override
//   Widget build(BuildContext context) {
//     return GraphqlPagination(
//       pageInfo: pageIdx == 0
//           ? widget.data.following!.pageInfo!
//           : widget.data.followers!.pageInfo!,
//       req: (nextPage) {
//         var vars = Variables$Query$UserSocials.fromJson(
//           widget.request.variables,
//         );

//         if (pageIdx == 0) {
//           return widget.fetchMore(
//             variables: vars.copyWith(followingPage: nextPage).toJson(),
//             mergeResults: defaultMergeResults("following.following"),
//           );
//         }
//         return widget.fetchMore(
//           variables: vars.copyWith(followersPage: nextPage).toJson(),
//           mergeResults: defaultMergeResults("followers.followers"),
//         );
//       },
//       child: CustomScrollView(
//         slivers: [
//           SliverPadding(
//             padding: const EdgeInsets.all(8),
//             sliver: SliverToBoxAdapter(
//               child: SegmentedButton(
//                 onSelectionChanged: (p0) => setState(() => pageIdx = p0.first),
//                 segments: const [
//                   ButtonSegment(value: 0, label: Text("Following")),
//                   ButtonSegment(value: 1, label: Text("Followers")),
//                 ],
//                 selected: {pageIdx},
//               ),
//             ),
//           ),
//           if (pageIdx == 0)
//             SliverList.builder(
//               itemBuilder: (context, index) {
//                 var user = widget.data.following!.following![index]!;

//                 return ListTile(
//                   leading: ListTileCircleAvatar(url: user.avatar!.large!),
//                   title: Row(
//                     children: [
//                       Text(user.name),
//                       if (user.moderatorRoles?.isNotEmpty == true)
//                         CommentBadge(
//                           text: user.moderatorRoles!.fold(
//                             [],
//                             (previousValue, element) => [
//                               ...previousValue,
//                               element!.name.capitalize(),
//                             ],
//                           ),
//                         ),
//                       if (user.donatorTier != 0)
//                         CommentBadge(text: [user.donatorBadge!]),
//                     ],
//                   ),
//                   onTap: () => context.push(
//                     Routes.user(user.name),
//                     extra: {"placeholder": user},
//                   ),
//                 );
//               },
//               itemCount: widget.data.following!.following!.length,
//             )
//           else
//             SliverList.builder(
//               itemBuilder: (context, index) {
//                 var user = widget.data.followers!.followers![index]!;

//                 return ListTile(
//                   leading: ListTileCircleAvatar(url: user.avatar!.large!),
//                   title: Text(user.name),
//                   onTap: () => context.push(
//                     Routes.user(user.name),
//                     extra: {"placeholder": user},
//                   ),
//                 );
//               },
//               itemCount: widget.data.followers!.followers!.length,
//             ),
//         ],
//       ),
//     );
//   }
// }
