import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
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
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/graphql/__gen/search_media.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/list_settings.dart';
import 'package:myaniapp/providers/shared_prefs.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';

class MediaSearchScreen extends HookConsumerWidget {
  const MediaSearchScreen({super.key, this.autofocus, this.search});

  final bool? autofocus;
  final MediaSearchQuery? search;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listSetting = ref.watch(
      listSettingsProvider.select((value) => value.search),
    );

    return Show(
      when: search.toString() != "?",
      child: () {
        return HookBuilder(
          builder: (context) {
            var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
              search!.toReq(ref.read(userProvider).value),
            );

            return RefreshIndicator.adaptive(
              onRefresh: refetch,
              child: GQLWidget(
                key: Key(search.toString()),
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
        );
      },
    );
  }
}

// class RecentMediaSearch extends ConsumerWidget {
//   const RecentMediaSearch({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mediaSearches = [
//       ...?ref.read(sharedPrefsProvider).getStringList("mediaSearches"),
//     ];

//     return FutureBuilder(
//       future: Future(() async {
//         final h = [
//           for (var i in mediaSearches)
//             await MediaSearchQuery.fromJson(jsonDecode(i)),
//         ];
//         return h;
//       }),
//       builder: (context, snapshot) {
//         if (snapshot.data != null) {
//           return ListView(
//             children: [
//               for (MediaSearchQuery query in snapshot.requireData)
//                 ListTile(
//                   onTap: () =>
//                       context.replace(Routes.search(query.toString())),
//                   title: Column(
//                     crossAxisAlignment: .start,
//                     children: [
//                       if (query.search != null) Text("\"${query.search!}\""),
//                       if (query.sort?.isNotEmpty == true)
//                         Text(
//                           query.sort!
//                               .map((s) => s.name.capitalize())
//                               .join(", "),
//                         ),
//                       // if (query.genres?.isNotEmpty == true) Text(query.genres!)
//                     ],
//                   ),
//                 ),
//             ],
//           );
//         }
//         return Text("Fetching...");
//       },
//     );
//   }
// }
