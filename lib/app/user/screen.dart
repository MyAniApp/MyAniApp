import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:myaniapp/app/settings/screen.dart';
import 'package:myaniapp/app/user/activities.tab.dart';
import 'package:myaniapp/app/user/info.tab.dart';
import 'package:myaniapp/app/user/reviews.tab.dart';
import 'package:myaniapp/app/user/social.tab.dart';
import 'package:myaniapp/app/user/threads.tab.dart';
import 'package:myaniapp/common/cached_image.dart';
import 'package:myaniapp/common/comment.dart';
import 'package:myaniapp/common/hiding_floating_button.dart';
import 'package:myaniapp/common/image_viewer.dart';
import 'package:myaniapp/common/ink_well_image.dart';
import 'package:myaniapp/common/invisible_expanded_title.dart';
import 'package:myaniapp/common/show.dart';
import 'package:myaniapp/common/sliver_tabbar_view.dart';
import 'package:myaniapp/common/widget_gradient.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/fragments/user.graphql.dart';
import 'package:myaniapp/graphql/__gen/user.graphql.dart';
import 'package:myaniapp/graphql/__gen/viewer.graphql.dart';
import 'package:myaniapp/graphql/mutations.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:mygraphql/graphql.dart';
import 'package:url_launcher/url_launcher.dart';

class UserScreen extends StatefulHookWidget {
  const UserScreen({super.key, required this.name, this.placeholder});

  final String name;
  final Fragment$UserFragment? placeholder;

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen>
    with SingleTickerProviderStateMixin {
  List<(Widget, String)> tabs = [];

  late final TabController _tabController = TabController(
    vsync: this,
    length: 5,
  );

  @override
  Widget build(BuildContext context) {
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        userQuery,
        variables: Variables$Query$User(name: widget.name).toJson(),
        parseData: Query$User.fromJson,
      ),
    );

    useEffect(() {
      if (snapshot.parsedData != null) _buildTabs(snapshot.parsedData!.User!);
      return null;
    }, [snapshot.parsedData?.hashCode]);

    return GQLWidget(
      refetch: refetch,
      response: snapshot,
      error: Scaffold(
        appBar: AppBar(),
        body: GraphqlError(
          exception: (snapshot.errors, snapshot.linkError),
          refetch: refetch,
        ),
      ),
      loading: null,
      builder: () {
        if (snapshot.loading == true && widget.placeholder == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(child: CircularProgressIndicator.adaptive()),
          );
        }

        var data = snapshot.parsedData?.User;

        return Theme(
          data: AppTheme.create(
            defaultProfileColors[data?.options?.profileColor]?.hexToColor() ??
                data?.options?.profileColor?.hexToColor() ??
                context.theme.primaryColor,
            context.theme.brightness,
          ),
          child: HidingFloatingButton(
            button: Show(
              when: data != null,
              child: () => FollowButton(
                user: data!,
                onUserUpdate: (updatedUser) {
                  // for later figure out how to use updateUser
                  refetch();
                },
              ),
            ),
            builder: (button) => Scaffold(
              floatingActionButton: button,
              body: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  UserAppBar(data: data, placeholderData: widget.placeholder),
                  if (tabs.isNotEmpty && data?.isLocked != true)
                    SliverPersistentHeader(
                      delegate: SliverTabBarViewDelegate(
                        child: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          tabs: [for (var tab in tabs) Tab(text: tab.$2)],
                        ),
                      ),
                    ),
                ],
                body: Show(
                  when: data != null,
                  fallback: const Center(
                    child: CircularProgressIndicator.adaptive(),
                  ),
                  child: () => data?.isLocked == true
                      ? Column(
                          crossAxisAlignment: .center,
                          mainAxisAlignment: .center,
                          children: [
                            Icon(Icons.lock),
                            Text("This user's profile is private."),
                            if (data?.privacy == .FOLLOWER_REQUESTS)
                              Text(
                                "Only approved followers can view this user's profile. Send a follow request to ask for access.",
                              ),
                          ],
                        )
                      : TabBarView(
                          controller: _tabController,
                          children: [for (var tab in tabs) tab.$1],
                        ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _buildTabs(Query$User$User user) {
    tabs = [
      (UserInfoTab(user: user), "Info"),
      (UserSocialTab(id: user.id), "Social"),
      (UserActivityTab(id: user.id), "Activities"),
      (UserThreadsTab(id: user.id), "Threads"),
      (UserReviewsTab(id: user.id), "Reviews"),
    ];

    // if (wasEmpty) {
    //   var index =
    //       tabs.indexWhere((element) => element.$2.toLowerCase() == widget.tab);

    //   if (index != -1) {
    //     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //       _tabController.animateTo(index);
    //     });
    //   }
    // }
  }
}

class FollowButton extends ConsumerWidget {
  const FollowButton({
    super.key,
    required this.user,
    required this.onUserUpdate,
  });

  final Query$User$User user;
  final Function(Query$User$User user) onUserUpdate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (user.privacy == .PRIVATE ||
        ref.read(userProvider).value?.id == user.id) {
      return SizedBox();
    }

    return FloatingActionButton.extended(
      heroTag: null,
      onPressed: () async {
        if (user.isFollowRequested == true) {
          mutationCancelFollowRequest(user.id).then((value) {
            onUserUpdate(
              user.copyWith(
                isFollowRequested:
                    value.parsedData?.CancelFollowRequest?.isFollowRequested,
              ),
            );
          });
        } else {
          final note = await showDialog<String?>(
            context: context,
            builder: (context) => FollowRequestDialog(),
          );
          if (note == null) return;
          mutationUserToggleFollow(user.id, note).then((value) {
            onUserUpdate(
              user.copyWith(
                isFollowing: value.parsedData?.ToggleFollow?.isFollowing,
                isFollowRequested:
                    value.parsedData?.ToggleFollow?.isFollowRequested,
              ),
            );
          });
        }
        // if (value.parsedData?.userToggleFollow?.user != null) {
        //   context.showSnackBar(
        //     user.isFollowing == true
        //         ? "Unfollowed ${user.name}"
        //         : "Followed ${user.name}",
        //   );
        // }
      },
      label: user.isFollowing == true
          ? Text("Unfollow")
          : user.privacy == .FOLLOWER_REQUESTS
          ? user.isFollowRequested == true
                ? Text("Request Sent")
                : Text("Request To Follow")
          : Text("Follow"),
    );
  }
}

class FollowRequestDialog extends HookWidget {
  const FollowRequestDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final noteController = useTextEditingController();

    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: .start,
          children: [
            Text(
              "Request to Follow",
              style: context.theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8),
            Text("Add a note to your follow request. (Optional)"),
            SizedBox(height: 8),
            TextField(
              maxLines: 3,
              controller: noteController,
              maxLength: 400,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Optional note",
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => context.pop(),
                  child: Text("Cancel"),
                ),
                FilledButton(
                  onPressed: () => context.pop(noteController.text),
                  child: Text("Send"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UserAppBar extends StatelessWidget {
  const UserAppBar({super.key, this.placeholderData, this.data});

  final Fragment$UserFragment? placeholderData;
  final Query$User$User? data;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      title: InvisibleExpandedTitle(
        child: Text((data ?? placeholderData)!.name, maxLines: 2),
      ),
      actions: [
        if (data != null)
          IconButton(
            onPressed: () {
              launchUrl(Uri.parse("https://anilist.co/user/${data!.id}"));
            },
            icon: Icon(Icons.open_in_browser),
          ),
      ],
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea(
          child: BackButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll<Color?>(
                context.theme.colorScheme.surface.withValues(alpha: .3),
              ),
              iconColor: WidgetStatePropertyAll(
                context.theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            SizedBox(
              height: 180,
              child: WidgetGradient(
                child: Show(
                  when: data != null && data?.bannerImage != null,
                  fallback: Container(
                    height: 180,
                    color: data != null ? Colors.grey : null,
                    child: Center(
                      child: data == null
                          ? const CircularProgressIndicator.adaptive()
                          : null,
                    ),
                  ),
                  child: () => InkWellImage(
                    onTap: () => ImageViewer.showImage(
                      context,
                      data!.bannerImage!,
                      tag: data!.bannerImage!,
                    ),
                    child: Hero(
                      tag: data!.bannerImage!,
                      child: CachedImage(
                        data!.bannerImage!,
                        height: 180,
                        width: double.maxFinite,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWellImage(
                      onTap: () => ImageViewer.showImage(
                        context,
                        (data ?? placeholderData)!.avatar!.large!,
                        tag: (data ?? placeholderData)!.id,
                      ),
                      borderRadius: BorderRadius.circular(999),
                      child: Hero(
                        tag: (data ?? placeholderData)!.id,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: CachedImage(
                            (data ?? placeholderData)!.avatar!.large!,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: SelectableText((data ?? placeholderData)!.name),
                    ),
                    if (data != null) ...[
                      if (data!.moderatorRoles?.isNotEmpty == true)
                        CommentBadge(
                          text: data!.moderatorRoles!.fold(
                            [],
                            (previousValue, element) => [
                              ...previousValue,
                              element!.name.capitalize(),
                            ],
                          ),
                        ),
                      if (data!.donatorTier != 0)
                        CommentBadge(text: [data!.donatorBadge!]),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
