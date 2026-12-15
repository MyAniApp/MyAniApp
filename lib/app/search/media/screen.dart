import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/app/search/media/editor.dart';
import 'package:myaniapp/app/search/media/query.dart';
import 'package:myaniapp/common/media_cards/grid_card.dart';
import 'package:myaniapp/common/media_cards/media_card.dart';
import 'package:myaniapp/common/overlay/menu.dart';
import 'package:myaniapp/common/pagination.dart';
import 'package:myaniapp/common/show.dart';
import 'package:myaniapp/constants.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/graphql/__gen/search_media.graphql.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/list_settings.dart';
import 'package:myaniapp/providers/shared_prefs.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';

class MediaSearchScreen extends ConsumerStatefulWidget {
  const MediaSearchScreen({super.key, this.autofocus});

  final bool? autofocus;

  @override
  ConsumerState<MediaSearchScreen> createState() => _MediaSearchScreenState();
}

class _MediaSearchScreenState extends ConsumerState<MediaSearchScreen> {
  final FocusNode _focusNode = FocusNode();
  MediaSearchQuery? query;

  @override
  void initState() {
    super.initState();
    postFrameThings();
  }

  void postFrameThings() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      query = await MediaSearchQuery.from(
        GoRouterState.of(context).uri.queryParametersAll,
      );

      if (widget.autofocus == true) {
        _focusNode.requestFocus();
      }

      setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(MediaSearchScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (query != null &&
        !jsonMapEquals(
          GoRouterState.of(context).uri.queryParametersAll,
          query!.rawQuery,
        )) {
      Future(() async {
        if (context.mounted) {
          query = await MediaSearchQuery.from(
            // ignore: use_build_context_synchronously
            GoRouterState.of(context).uri.queryParametersAll,
          );
        }
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var listSetting = ref.watch(
      listSettingsProvider.select((value) => value.search),
    );

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: .fromHeight(80),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              focusNode: _focusNode,
              autofocus: false,
              onTap: () => _focusNode.requestFocus(),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                prefixIcon: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: BackButton(),
                ),
                hintText: "Search",
                contentPadding: const EdgeInsets.all(20),
                suffixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: IconButton(
                    onPressed: () {
                      MediaSearchEditor.show(context, query!);
                      _focusNode.unfocus();
                    },
                    icon: const Icon(Icons.more_horiz),
                  ),
                ),
              ),
              onSubmitted: (value) {
                query!.search = value.isEmpty ? null : value;
                context.replace(Routes.searchMedia(query.toString()));
              },
            ),
          ),
        ),
      ),
      // appBar: AppBar(
      //   automaticallyImplyLeading: false,
      //   toolbarHeight: 70,
      //   flexibleSpace: FlexibleSpaceBar(
      //     background: SafeArea(
      //       child: Padding(
      //         padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
      //         child: TextField(
      //           focusNode: _focusNode,
      //           autofocus: false,
      //           onTap: () => _focusNode.requestFocus(),
      //           decoration: InputDecoration(
      //             border: OutlineInputBorder(
      //               borderRadius: BorderRadius.circular(50),
      //             ),
      //             prefixIcon: const Padding(
      //               padding: EdgeInsets.symmetric(horizontal: 8),
      //               child: BackButton(),
      //             ),
      //             hintText: "Search",
      //             contentPadding: const EdgeInsets.all(20),
      //             suffixIcon: Padding(
      //               padding: const EdgeInsets.symmetric(horizontal: 8),
      //               child: IconButton(
      //                 onPressed: () {
      //                   MediaSearchEditor.show(context, query!);
      //                   _focusNode.unfocus();
      //                 },
      //                 icon: const Icon(Icons.more_horiz),
      //               ),
      //             ),
      //           ),
      //           onSubmitted: (value) {
      //             query!.search = value.isEmpty ? null : value;
      //             context.replace(Routes.searchMedia(query.toString()));
      //           },
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      body: Show(
        when: !(query?.isEmpty ?? true),
        fallback: RecentMediaSearch(),
        child: () => HookBuilder(
          builder: (context) {
            var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
              query!.toReq(ref.read(userProvider).value),
            );

            return RefreshIndicator.adaptive(
              onRefresh: refetch,
              child: GQLWidget(
                key: Key(query.toString()),
                refetch: refetch,
                response: snapshot,
                builder: () => GraphqlPagination(
                  pageInfo: snapshot.parsedData!.Page!.pageInfo!,
                  req: (nextPage) => fetchMore(
                    variables: Variables$Query$Search.fromJson(
                      snapshot.request!.variables,
                    ).copyWith(page: nextPage).toJson(),
                  ),
                  child: MediaCards(
                    listType: listSetting,
                    padding: EdgeInsets.all(
                      listSetting == ListType.grid ? 8 : 0,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 150,
                          childAspectRatio: GridCard.listRatio,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                    itemBuilder: (context, index) {
                      var media = snapshot.parsedData!.Page!.media![index]!;

                      return MediaCard(
                        listType: listSetting,
                        image: media.coverImage!.extraLarge!,
                        title: media.title!.userPreferred!,
                        blur: media.isAdult!,
                        overlayItems: OverlayMenuItem.defaultMediaItem(
                          context: context,
                          media: media,
                          refetch: refetch,
                          userId: ref.read(userProvider).value?.id,
                        ),
                        // onLongPress: () => MediaSheet.show(context, media),
                        onTap: () => context.push(
                          Routes.media(media.id),
                          extra: {"placeholder": media},
                        ),
                      );
                    },
                    itemCount: snapshot.parsedData!.Page!.media!.length,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class RecentMediaSearch extends ConsumerWidget {
  const RecentMediaSearch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaSearches = [
      ...?ref.read(sharedPrefsProvider).getStringList("mediaSearches"),
    ];

    return FutureBuilder(
      future: Future(() async {
        final h = [
          for (var i in mediaSearches)
            await MediaSearchQuery.fromJson(jsonDecode(i)),
        ];
        return h;
      }),
      builder: (context, snapshot) {
        if (snapshot.data != null) {
          return ListView(
            children: [
              for (MediaSearchQuery query in snapshot.requireData)
                ListTile(
                  onTap: () =>
                      context.replace(Routes.searchMedia(query.toString())),
                  title: Column(
                    crossAxisAlignment: .start,
                    children: [
                      if (query.search != null) Text("\"${query.search!}\""),
                      if (query.sort?.isNotEmpty == true)
                        Text(
                          query.sort!
                              .map((s) => s.name.capitalize())
                              .join(", "),
                        ),
                      // if (query.genres?.isNotEmpty == true) Text(query.genres!)
                    ],
                  ),
                ),
            ],
          );
        }
        return Text("Fetching...");
      },
    );
  }
}
