import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/app/home/screen.dart';
import 'package:myaniapp/app/search/media/query.dart';
import 'package:myaniapp/common/media_cards/grid_card.dart';
import 'package:myaniapp/common/media_cards/sheet.dart';
import 'package:myaniapp/common/text_viewall_button.dart';
import 'package:myaniapp/graphql/__gen/explore.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/media.graphql.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';

class ExploreTab extends HookWidget {
  const ExploreTab({super.key});

  Variables$Query$Explore getVars() {
    var now = DateTime.now();
    var season = getSeason(now);
    var nextSeason = getNextSeason(season);

    return Variables$Query$Explore(
      season: season.$1,
      seasonYear: season.$2,
      nextSeason: nextSeason.$1,
      nextYear: nextSeason.$2,
    );
  }

  @override
  Widget build(BuildContext context) {
    var vars = useMemoized(getVars);
    var (snapshot: data, fetchMore: _, :refetch) = gqlClient.useQuery(
      GQLRequest(
        exploreQuery,
        variables: vars.toJson(),
        parseData: Query$Explore.fromJson,
      ),
    );

    return Scaffold(
      appBar: AppBar(leading: const HomeLeadingIcon()),
      body: GQLWidget(
        response: data,
        refetch: refetch,
        builder: () => RefreshIndicator.adaptive(
          onRefresh: refetch,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Hero(
                  tag: "search",
                  child: Material(
                    child: TextField(
                      onTap: () => context.push(
                        Routes.search,
                        extra: {"autofocus": true},
                      ),
                      autofocus: false,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        hintText: "Search",
                        // contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ),
              ),
              // Padding(
              //   padding: const EdgeInsets.only(left: 8, top: 8),
              //   child: Align(
              //     alignment: Alignment.centerLeft,
              //     child: SingleChildScrollView(
              //       scrollDirection: Axis.horizontal,
              //       child: Row(
              //         children: [
              //           SegmentedButton(
              //             segments: const [
              //               ButtonSegment(
              //                 value: 0,
              //                 icon: Icon(Icons.tv, size: 17),
              //                 label: Text('Search Media'),
              //               ),
              //               ButtonSegment(
              //                 value: 1,
              //                 icon: Icon(Icons.people),
              //                 label: Text('Search Staff'),
              //               ),
              //               ButtonSegment(
              //                 value: 2,
              //                 icon: Icon(Icons.people),
              //                 label: Text('Search Characters'),
              //               ),
              //               ButtonSegment(
              //                 value: 3,
              //                 icon: Icon(Icons.people),
              //                 label: Text('Search Users'),
              //               ),
              //             ],
              //             selected: const {9},
              //             onSelectionChanged: (v) {
              //               // throw "Down";
              //               switch (v.firstOrNull) {
              //                 case 0:
              //                   context.push(
              //                     Routes.search,
              //                     extra: {"autofocus": true},
              //                   );
              //                 case 1:
              //                   context.push(Routes.searchStaff(null));
              //                 case 2:
              //                   context.push(Routes.searchCharacter(null));
              //                 case 3:
              //                   context.push(Routes.searchUsers(null));
              //               }
              //             },
              //           ),
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        SegmentedButton(
                          segments: const [
                            ButtonSegment(
                              value: 0,
                              icon: Icon(Icons.thumb_up, size: 17),
                              label: Text('Recommendations'),
                            ),
                            ButtonSegment(
                              value: 1,
                              icon: Icon(Icons.calendar_today),
                              label: Text('Releases'),
                            ),
                          ],
                          selected: const {9},
                          onSelectionChanged: (v) {
                            if (v.firstOrNull == 0) {
                              context.push(Routes.recommendations);
                            } else if (v.firstOrNull == 1) {
                              context.push(Routes.calendaer);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _List(
                medias: data.parsedData!.trending!.media!,
                title: "Trending",
                onTap: () => context.push(
                  Routes.search,
                  extra: {
                    'query': MediaSearchQuery({}, sort: [.TRENDING_DESC]),
                  },
                ),
              ),
              _List(
                medias: data.parsedData!.season!.media!,
                title: "Releasing This Season",
                onTap: () => context.push(
                  Routes.search,
                  extra: {
                    'query': MediaSearchQuery(
                      {},
                      season: vars.season,
                      year: vars.seasonYear,
                    ),
                  },
                ),
              ),
              _List(
                medias: data.parsedData!.nextSeason!.media!,
                title: "Releasing Next Season",
                onTap: () => context.push(
                  Routes.search,
                  extra: {
                    'query': MediaSearchQuery(
                      {},
                      season: vars.nextSeason,
                      year: vars.nextYear,
                    ),
                  },
                ),
              ),
              _List(
                medias: data.parsedData!.popular!.media!,
                title: "All Time Popular",
                onTap: () => context.push(
                  Routes.search,
                  extra: {
                    'query': MediaSearchQuery({}, sort: [.POPULARITY_DESC]),
                  },
                ),
              ),
              _List(
                medias: data.parsedData!.recent!.media!,
                title: "Recent",
                onTap: () => context.push(
                  Routes.search,
                  extra: {
                    'query': MediaSearchQuery({}, sort: [.ID_DESC]),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  (Enum$MediaSeason season, int year) getSeason(DateTime date) {
    var m = date.month;
    Enum$MediaSeason season = m >= 1 && m <= 3
        ? Enum$MediaSeason.WINTER
        : m >= 4 && m <= 6
        ? Enum$MediaSeason.SPRING
        : m >= 7 && m <= 9
        ? Enum$MediaSeason.SUMMER
        : Enum$MediaSeason.FALL;

    return (season, date.year);
  }

  (Enum$MediaSeason, int) getNextSeason((Enum$MediaSeason, int) season) {
    int year = DateTime(season.$2, DateTime.now().month + 3).year;

    return switch (season.$1) {
      Enum$MediaSeason.FALL => (Enum$MediaSeason.WINTER, year),
      Enum$MediaSeason.WINTER => (Enum$MediaSeason.SPRING, year),
      Enum$MediaSeason.SPRING => (Enum$MediaSeason.SUMMER, year),
      Enum$MediaSeason.SUMMER => (Enum$MediaSeason.FALL, year),
      _ => (Enum$MediaSeason.SUMMER, year),
    };
  }
}

class _List extends StatelessWidget {
  const _List({required this.medias, required this.title, required this.onTap});

  final List<Fragment$MediaFragment?> medias;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextViewAllButton(title: title, onTap: onTap),
        ),
        SizedBox(
          height: 200,
          child: ListView(
            padding: EdgeInsets.zero,
            scrollDirection: Axis.horizontal,
            primary: false,
            itemExtent: 145,
            children: [
              for (var media in medias.take(10))
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: GridCard(
                    blur: media!.isAdult ?? false,
                    image: media.coverImage!.extraLarge!,
                    title: media.title!.userPreferred!,
                    onTap: () => context.push(
                      Routes.media(media.id),
                      extra: {"placeholder": media},
                    ),
                    onLongPress: () => MediaSheet.show(context, media),
                    aspectRatio: GridCard.listRatio,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
