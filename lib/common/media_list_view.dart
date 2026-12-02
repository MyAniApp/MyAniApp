import 'dart:math';

import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myaniapp/app/search/media/editor.dart';
import 'package:myaniapp/app/settings/widgets.dart';
import 'package:myaniapp/common/list_setting_button.dart';
import 'package:myaniapp/common/media_cards/grid_card.dart';
import 'package:myaniapp/common/media_cards/media_card.dart';
import 'package:myaniapp/common/overlay/menu.dart';
import 'package:myaniapp/common/show.dart';
import 'package:myaniapp/constants.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/common/gql_widget.dart';
import 'package:myaniapp/graphql/__gen/fragments/list_group.graphql.dart';
import 'package:myaniapp/graphql/__gen/fragments/media_entry.graphql.dart';
import 'package:myaniapp/graphql/__gen/media_list.graphql.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/providers/list_settings.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/routes.dart';
import 'package:myaniapp/utils.dart';
import 'package:mygraphql/graphql.dart';

const listSortingOptions = {
  Enum$MediaListSort.MEDIA_TITLE_NATIVE_DESC: "Title",
  Enum$MediaListSort.ADDED_TIME_DESC: "Last Added",
  Enum$MediaListSort.SCORE_DESC: "Score",
  Enum$MediaListSort.UPDATED_TIME_DESC: "Last Updated",
};

class _Filters {
  late Enum$MediaListSort sort;
  Enum$MediaFormat? format;
  Enum$MediaStatus? status;
  int? year;
  List<String> genres = [];
  String? country;
}

class MediaListView extends ConsumerStatefulWidget {
  const MediaListView({
    super.key,
    required this.response,
    required this.type,
    required this.refetch,
    this.appBarLeading,
    this.appBarActions,
  });

  final Enum$MediaType type;
  final Widget? appBarLeading;
  final QueryRefetch refetch;
  final List<Widget>? appBarActions;
  final GQLResponse<Query$MediaList> response;

  @override
  ConsumerState<MediaListView> createState() => _MediaListViewState();
}

class _MediaListViewState extends ConsumerState<MediaListView>
    with TickerProviderStateMixin {
  late TabController _tabController = TabController(length: 0, vsync: this);
  List<Fragment$ListGroup> groups = [];
  List<Fragment$ListGroup> ogGroups = [];
  late _Filters filters;

  @override
  void didUpdateWidget(covariant MediaListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.response.parsedData?.MediaListCollection?.lists != null &&
        (!jsonMapEquals(
              oldWidget.response.parsedData?.MediaListCollection?.lists,
              widget.response.parsedData?.MediaListCollection?.lists,
            ) ||
            !jsonMapEquals(
              oldWidget.response.parsedData?.MediaListCollection?.user
                  ?.toJson(),
              widget.response.parsedData?.MediaListCollection?.user?.toJson(),
            ))) {
      setGroups(
        widget.response.parsedData!.MediaListCollection!.lists!
            .whereType<Fragment$ListGroup>()
            .toList(),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    filters = _Filters();
    filters.sort = switch (widget
        .response
        .parsedData
        ?.MediaListCollection
        ?.user
        ?.mediaListOptions
        ?.rowOrder) {
      'score' => Enum$MediaListSort.SCORE_DESC,
      'title' => Enum$MediaListSort.MEDIA_TITLE_NATIVE_DESC,
      'updatedAt' => Enum$MediaListSort.UPDATED_TIME_DESC,
      'id' => Enum$MediaListSort.ADDED_TIME_DESC,
      _ => Enum$MediaListSort.UPDATED_TIME_DESC,
    };
    if (widget.response.parsedData?.MediaListCollection?.lists != null) {
      setGroups(
        widget.response.parsedData!.MediaListCollection!.lists!
            .whereType<Fragment$ListGroup>()
            .toList(),
      );
    }
  }

  void setGroups(List<Fragment$ListGroup> listGroups) {
    var user = widget.response.parsedData?.MediaListCollection?.user;
    if (user == null) return;
    if (groups.isNotEmpty) groups.clear();

    if (hideAdultContent) {
      for (var (index, group) in listGroups.indexed) {
        listGroups[index] = group.copyWith(
          entries: [
            ...?group.entries?.whereNot((e) => e?.media?.isAdult == true),
          ],
        );
      }
    }

    if (widget.type == Enum$MediaType.ANIME) {
      for (var section in user.mediaListOptions!.animeList!.sectionOrder!) {
        var entry = listGroups.firstWhereOrNull(
          (element) => element.name! == section,
        );

        if (entry?.entries?.isNotEmpty == true) groups.add(entry!);
      }
      if (listGroups.length != groups.length) {
        var leftover = listGroups.where(
          (p0) => !user.mediaListOptions!.animeList!.sectionOrder!.contains(
            p0.name,
          ),
        );
        groups.addAll(leftover);
      }
    } else {
      for (var section in user.mediaListOptions!.mangaList!.sectionOrder!) {
        var entry = listGroups.firstWhereOrNull(
          (element) => element.name! == section,
        );

        if (entry?.entries?.isNotEmpty == true) groups.add(entry!);
      }
      if (listGroups.length != groups.length) {
        var leftover = listGroups.where(
          (p0) => !user.mediaListOptions!.mangaList!.sectionOrder!.contains(
            p0.name,
          ),
        );
        groups.addAll(leftover);
      }
    }
    if (_tabController.length != groups.length) {
      _tabController = TabController(length: groups.length, vsync: this);
    }
    ogGroups = [...groups];
    sortEntries();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  void sortEntries() {
    for (var group in groups) {
      switch (filters.sort) {
        case Enum$MediaListSort.SCORE_DESC:
          group.entries!.sort((a, b) {
            if (a!.score == b!.score) {
              return a.media!.title!.userPreferred!.toLowerCase().compareTo(
                b.media!.title!.userPreferred!.toLowerCase(),
              );
            }

            return (b.score ?? 0).compareTo(a.score ?? 0);
          });
          break;
        case Enum$MediaListSort.MEDIA_TITLE_NATIVE_DESC:
          group.entries!.sort(
            (a, b) => a!.media!.title!.userPreferred!.compareTo(
              b!.media!.title!.userPreferred!,
            ),
          );
          break;
        case Enum$MediaListSort.ADDED_TIME_DESC:
          group.entries!.sort((a, b) => b!.id.compareTo(a!.id));
          break;
        default:
          group.entries!.sort((a, b) {
            if (a!.updatedAt == b!.updatedAt) {
              return a.media!.title!.userPreferred!.toLowerCase().compareTo(
                b.media!.title!.userPreferred!.toLowerCase(),
              );
            }

            return b.updatedAt?.compareTo(a.updatedAt ?? 0) ?? 0;
          });
          break;
      }
    }

    setState(() {});
  }

  void filterEntries() {
    for (final (idx, _) in groups.indexed) {
      groups[idx] = ogGroups[idx].copyWith(
        entries: ogGroups[idx].entries
            ?.where(
              (entry) =>
                  (filters.format == null ||
                      filters.format == entry?.media?.format) &&
                  (filters.status == null ||
                      filters.status == entry?.media?.status) &&
                  (filters.year == null ||
                      filters.year == entry?.media?.startDate?.year) &&
                  (filters.genres.isEmpty ||
                      filters.genres.every(
                        (genre) =>
                            entry?.media?.genres?.contains(genre) == true,
                      )) &&
                  (filters.country == null ||
                      filters.country == entry?.media?.countryOfOrigin),
            )
            .toList(),
      );
    }

    setState(() {});
  }

  List<int> get availableYears => List<int>.generate(
    DateTime.now().year + 2 - 1940,
    (index) => 1940 + index,
  ).reversed.toList();

  @override
  Widget build(BuildContext context) {
    var listSettings = ref.watch(listSettingsProvider);
    var setting = widget.type == Enum$MediaType.ANIME
        ? listSettings.animeList
        : listSettings.mangaList;

    return Scaffold(
      appBar: AppBar(
        leading: widget.appBarLeading,
        actions: [
          if (widget.response.parsedData?.MediaListCollection?.lists !=
              null) ...[
            IconButton(
              onPressed: () {
                var list = groups.expand((element) => element.entries!);

                var entry = list.elementAt(Random().nextInt(list.length))!;

                showDialog(
                  context: context,
                  builder: (context) => RandomMediaEntry(
                    entry: entry,
                    refetch: widget.refetch,
                    user:
                        widget.response.parsedData!.MediaListCollection!.user!,
                  ),
                );
              },
              icon: const Icon(Icons.shuffle),
            ),
            const SizedBox(width: 5),
            IconButton(
              onPressed: () async {
                _Filters? updated = await showModalBottomSheet<_Filters>(
                  context: context,
                  showDragHandle: true,
                  isScrollControlled: true,
                  builder: (context) => _FilterSheet(filters: filters),
                );
                if (updated != null) {
                  filters = updated;
                  filterEntries();
                  sortEntries();
                }
              },
              icon: const Icon(Icons.sort),
            ),
            const SizedBox(width: 5),
          ],
          ListSettingButton(
            type: setting,
            onUpdate: (type) => ref
                .read(listSettingsProvider.notifier)
                .update(
                  widget.type == Enum$MediaType.ANIME
                      ? listSettings.copyWith(animeList: type)
                      : listSettings.copyWith(mangaList: type),
                ),
          ),
          ...?widget.appBarActions,
        ],
        bottom: widget.response.parsedData?.MediaListCollection?.lists != null
            ? TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: [
                  for (var group in groups)
                    Tab(text: "${group.name} (${group.entries!.length})"),
                ],
              )
            : null,
      ),
      body: GQLWidget(
        refetch: widget.refetch,
        response: widget.response,
        builder: () => TabBarView(
          controller: _tabController,
          children: [
            for (var group in groups)
              MediaCards(
                listType: setting,
                itemBuilder: (context, index) {
                  var entry = group.entries![index]!;

                  int? totalEpiChap =
                      (entry.media!.chapters ?? entry.media!.episodes);

                  return MediaCard(
                    listType: setting,
                    image: entry.media!.coverImage!.extraLarge!,
                    title: entry.media!.title!.userPreferred,
                    overlayItems: OverlayMenuItem.defaultMediaItem(
                      context: context,
                      media: entry.media!,
                      userId: widget
                          .response
                          .parsedData
                          ?.MediaListCollection
                          ?.user
                          ?.id,
                      refetch: widget.refetch,
                    ),
                    underTitle: Show(
                      when: setting == ListType.list,
                      fallback: Show(
                        when: setting == ListType.simple,
                        child: () => Row(
                          children: [
                            if ((entry.score ?? 0) != 0)
                              Tooltip(
                                message: scoreToText(
                                  widget
                                          .response
                                          .parsedData!
                                          .MediaListCollection!
                                          .user!
                                          .mediaListOptions
                                          ?.scoreFormat ??
                                      Enum$ScoreFormat.POINT_10,
                                  entry.score ?? 0,
                                ),
                                child: const Icon(Icons.star, size: 20),
                              ),
                            if (entry.private == true)
                              const Tooltip(
                                message: "Private",
                                child: Icon(Icons.lock, size: 20),
                              ),
                            if (entry.notes != null)
                              Tooltip(
                                message: entry.notes,
                                child: const Icon(Icons.note_alt, size: 20),
                              ),
                          ],
                        ),
                      ),
                      child: () => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Show(
                            when: totalEpiChap != null,
                            fallback: Text(
                              style: context.theme.textTheme.labelMedium,
                              "${entry.progress} ${entry.media!.type == Enum$MediaType.ANIME ? "Episodes Watched" : "Chapters Read"}",
                            ),
                            child: () => Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                LinearProgressIndicator(
                                  value: (entry.progress ?? 0) / totalEpiChap!,
                                  borderRadius: imageRadius,
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "${entry.progress} / ${entry.media!.chapters ?? entry.media!.episodes}",
                                  style: context.theme.textTheme.labelMedium,
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              if ((entry.score ?? 0) != 0)
                                Tooltip(
                                  message: scoreToText(
                                    widget
                                            .response
                                            .parsedData!
                                            .MediaListCollection!
                                            .user!
                                            .mediaListOptions
                                            ?.scoreFormat ??
                                        Enum$ScoreFormat.POINT_10,
                                    entry.score ?? 0,
                                  ),
                                  child: const Icon(Icons.star, size: 20),
                                ),
                              if (entry.private == true)
                                const Tooltip(
                                  message: "Private",
                                  child: Icon(Icons.lock, size: 20),
                                ),
                              if (entry.notes != null)
                                Tooltip(
                                  message: entry.notes,
                                  child: const Icon(Icons.note_alt, size: 20),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // onLongPress: () => MediaSheet.show(context, entry.media!),
                    onTap: () => context.push(
                      Routes.media(entry.mediaId),
                      extra: {"placeholder": entry.media},
                    ),
                    blur: entry.media!.isAdult!,
                    chips: [
                      GridChip(
                        color: Colors.transparent,
                        child: Wrap(
                          spacing: 5,
                          runSpacing: 5,
                          children: [
                            if ((entry.score ?? 0) != 0)
                              GridChip.nonPositioned(
                                child: Row(
                                  mainAxisSize: .min,
                                  spacing: 2,
                                  children: [
                                    const Icon(Icons.star, size: 15),
                                    Text(
                                      scoreToText(
                                        widget
                                                .response
                                                .parsedData!
                                                .MediaListCollection!
                                                .user!
                                                .mediaListOptions
                                                ?.scoreFormat ??
                                            Enum$ScoreFormat.POINT_10,
                                        entry.score ?? 0,
                                      ),
                                      style:
                                          context.theme.textTheme.labelMedium,
                                    ),
                                  ],
                                ),
                              ),
                            if (entry.notes != null)
                              GridChip.nonPositioned(
                                child: Tooltip(
                                  message: entry.notes,
                                  child: const Icon(Icons.note_alt, size: 15),
                                ),
                              ),
                            if (entry.private == true)
                              GridChip.nonPositioned(
                                child: const Tooltip(
                                  message: "Private",
                                  child: Icon(Icons.lock, size: 15),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
                itemCount: group.entries!.length,
                padding: setting == ListType.grid
                    ? const EdgeInsets.all(8)
                    : null,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 150,
                  childAspectRatio: GridCard.listRatio,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class RandomMediaEntry extends ConsumerWidget {
  const RandomMediaEntry({
    super.key,
    required this.entry,
    required this.user,
    required this.refetch,
  });

  final Fragment$MediaListEntry entry;
  final Query$MediaList$MediaListCollection$user user;
  final QueryRefetch refetch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: imageRadius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Wrap(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: SizedBox(
                height: 120,
                child: MediaCard(
                  listType: ListType.grid,
                  image: entry.media!.coverImage!.extraLarge!,
                  // onLongPress: () => MediaSheet.show(context, entry.media!),
                  overlayItems: OverlayMenuItem.defaultMediaItem(
                    context: context,
                    media: entry.media!,
                    refetch: refetch,
                    userId: ref.read(userProvider).value?.id,
                  ),
                  onTap: () => context.push(
                    Routes.media(entry.mediaId),
                    extra: {"placeholder": entry.media},
                  ),
                  blur: entry.media!.isAdult!,
                  chips: [
                    if (entry.private == true)
                      GridChip(
                        top: entry.score != 0 ? 30 : 5,
                        left: 5,
                        child: const Tooltip(
                          message: "Private",
                          child: Icon(Icons.lock, size: 15),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.media!.title!.userPreferred!,
                  style: context.theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                ),
                Text("Status: ${entry.status!.name.capitalize()}"),
                Text(
                  "Rating: ${scoreToText(user.mediaListOptions?.scoreFormat ?? Enum$ScoreFormat.POINT_10, entry.score ?? 0, fallback: "N/A")}",
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: entry.media!.type == Enum$MediaType.ANIME
                            ? "Episodes Watched: "
                            : "Chapters Read",
                      ),
                      TextSpan(text: "${entry.progress ?? 0}/"),
                      TextSpan(
                        text:
                            "${entry.media!.episodes ?? entry.media!.chapters ?? 'N/A'}",
                      ),
                    ],
                  ),
                ),
                if (entry.notes != null) Text("Notes: ${entry.notes}"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.filters});

  final _Filters filters;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  _Filters filters = _Filters();

  @override
  void initState() {
    super.initState();
    filters.sort = widget.filters.sort;
    filters.format = widget.filters.format;
    filters.status = widget.filters.status;
    filters.year = widget.filters.year;
    filters.genres = widget.filters.genres;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            ElevatedButton(
              child: Text("Apply"),
              onPressed: () => context.pop(filters),
            ),
            SettingsSection(
              title: "Filters",
              tiles: [
                PopupSettingsTile(
                  title: "Sort By",
                  value: filters.sort,
                  items: [
                    for (final option in listSortingOptions.entries)
                      PopupSettingItem(value: option.key, label: option.value),
                  ],
                  onSelected: (value) => setState(() {
                    filters.sort = value;
                  }),
                ),
                PopupSettingsTile(
                  title: "Format",
                  value: filters.format,
                  onClear: () => setState(() {
                    filters.format = null;
                  }),
                  onSelected: (value) => setState(() {
                    filters.format = value;
                  }),
                  items: [
                    for (final format in Enum$MediaFormat.values.noUnknown)
                      PopupSettingItem(
                        label: format.name.capitalize(),
                        value: format,
                      ),
                  ],
                ),
                PopupSettingsTile(
                  title: "Status",
                  value: filters.status,
                  onClear: () => setState(() {
                    filters.status = null;
                  }),
                  onSelected: (value) => setState(() {
                    filters.status = value;
                  }),
                  items: [
                    for (final status in Enum$MediaStatus.values.noUnknown)
                      PopupSettingItem(
                        label: status.name.capitalize(),
                        value: status,
                      ),
                  ],
                ),
                PopupSettingsTile<int?>(
                  title: "Year",
                  value: filters.year,
                  onClear: () => setState(() {
                    filters.year = null;
                  }),
                  onSelected: (value) => setState(() {
                    filters.year = value;
                  }),
                  items: [
                    for (final year in List<int>.generate(
                      DateTime.now().year + 2 - 1940,
                      (index) => 1940 + index,
                    ).reversed)
                      PopupSettingItem(label: "$year", value: year),
                  ],
                ),
                PopupSettingsTile<String?>(
                  title: "Country",
                  value: filters.country,
                  onClear: () => setState(() {
                    filters.country = null;
                  }),
                  onSelected: (value) => setState(() {
                    filters.country = value;
                  }),
                  items: [
                    for (final country in countries.entries)
                      PopupSettingItem(
                        label: country.key,
                        value: country.value,
                      ),
                  ],
                ),
                GenresButton(
                  genres: filters.genres.isEmpty ? null : filters.genres,
                  onChanged: (genres) {
                    setState(() {
                      filters.genres = genres ?? [];
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
