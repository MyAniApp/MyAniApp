import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myaniapp/app/settings/widgets.dart';
import 'package:myaniapp/common/markdown_editor.dart';
import 'package:myaniapp/constants.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/__gen/viewer.graphql.dart';
import 'package:myaniapp/graphql/mutations.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/settings.dart';
import 'package:myaniapp/providers/user.dart';
import 'package:myaniapp/utils.dart';
import 'package:url_launcher/url_launcher.dart';

var mergeTimes = [
  0,
  30,
  60,
  120,
  180,
  360,
  720,
  1440,
  2880,
  4320,
  10080,
  20160,
  29160,
];

const defaultProfileColors = {
  'blue': '3db4f2',
  'purple': 'c063ff',
  'green': '4cca51',
  'orange': 'ef881a',
  'red': 'e13333',
  'pink': 'fc9dd6',
  'gray': '677b94',
};

const defaultSectionOrder = [
  // no split
  {
    "anime": [
      'Watching',
      'Rewatching',
      'Completed',
      'Paused',
      'Dropped',
      'Planning',
    ],
    "manga": [
      'Reading',
      'Rereading',
      'Completed',
      'Paused',
      'Dropped',
      'Planning',
    ],
  },
  // split
  {
    "anime": [
      'Watching',
      'Rewatching',
      'Completed TV',
      'Completed Movie',
      'Completed OVA',
      'Completed ONA',
      'Completed TV Short',
      'Completed Special',
      'Completed Music',
      'Paused',
      'Dropped',
      'Planning',
    ],
    "manga": [
      'Reading',
      'Rereading',
      'Completed Manga',
      'Completed Novel',
      'Completed One-Shot',
      'Paused',
      'Dropped',
      'Planning',
    ],
  },
];

class SettingsScreen extends HookConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var settings = ref.watch(settingsProvider);
    var user = ref.watch(userProvider);

    final refreshKey = useState(0);

    final manager = CachedNetworkImageProvider.defaultCacheManager;
    final future = useMemoized(
      () => manager is DefaultCacheManager
          ? manager.getCacheSize()
          : Future.value(0),
      [refreshKey.value],
    );
    final snapshot = useFuture(future);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        actions: [
          IconButton(
            onPressed: () {
              launchUrl(
                Uri.parse("https://anilist.co/settings"),
                mode: .externalApplication,
              );
            },
            icon: Icon(Icons.open_in_browser),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 8, left: 8, right: 8),
        children: [
          SettingsSection(
            title: "Appearance",
            tiles: [
              PopupSettingsTile(
                title: "Theme",
                icon: const Icon(Icons.palette),
                value: settings.themeMode,
                items: [
                  PopupSettingItem(value: ThemeMode.light, label: "Light"),
                  PopupSettingItem(value: ThemeMode.dark, label: "Dark"),
                  PopupSettingItem(value: ThemeMode.system, label: "System"),
                ],
                onSelected: (value) =>
                    ref.read(settingsProvider.notifier).updateThemeMode(value),
              ),
              PopupSettingsTile(
                title: "Color",
                value: settings.primaryColor ?? Colors.blue[500],
                icon: const Icon(Icons.palette),
                subtitle: Container(
                  height: 20,
                  width: 20,
                  color: settings.primaryColor ?? Colors.blue[500],
                ),
                items: Colors.primaries
                    .map(
                      (e) => PopupSettingItem(
                        value: e.shade500,
                        label: null,
                        child: Container(
                          width: double.maxFinite,
                          height: 40,
                          color: e.shade500,
                        ),
                      ),
                    )
                    .toList(),
                onSelected: (value) => ref
                    .read(settingsProvider.notifier)
                    .updatePrimaryColor(value),
              ),
              SwitchSettingsTile(
                title: "Blur 18+ covers",
                value: settings.blurCovers,
                onChanged: (value) =>
                    ref.read(settingsProvider.notifier).updateBlurCovers(value),
              ),
            ],
          ),
          if (user.value != null) ...[
            SettingsSection(
              title: "Profile",
              tiles: [
                PopupSettingsTile(
                  title: 'Profile Color',
                  icon: Icon(Icons.palette),
                  value: user.value?.options?.profileColor,
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(profileColor: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                  subtitle: Container(
                    color: switch (user.value?.options?.profileColor) {
                      'blue' => defaultProfileColors['blue']!.hexToColor(),
                      'purple' => defaultProfileColors['purple']!.hexToColor(),
                      'green' => defaultProfileColors['green']!.hexToColor(),
                      'orange' => defaultProfileColors['orange']!.hexToColor(),
                      'red' => defaultProfileColors['red']!.hexToColor(),
                      'pink' => defaultProfileColors['pink']!.hexToColor(),
                      'gray' => defaultProfileColors['gray']!.hexToColor(),
                      String() =>
                        user.value?.options!.profileColor!.hexToColor(),
                      null => null,
                    },
                    height: 20,
                    width: 20,
                  ),
                  items: defaultProfileColors.entries
                      .map(
                        (entry) => PopupSettingItem(
                          label: null,
                          value: entry.key,
                          child: Container(
                            color: entry.value.hexToColor(),
                            height: 40,
                          ),
                        ),
                      )
                      .toList(),
                ),
                SettingsTile(
                  title: Text("About"),
                  subtitle: Text("(Click to edit)"),
                  onTap: () => MarkdownEditor.show(
                    context,
                    text: user.value!.about,
                    onSave: (text) =>
                        mutationUpdateUser(
                          Variables$Mutation$UpdateUser(about: text),
                        ).then(
                          (value) => ref
                              .read(userProvider.notifier)
                              .updateUser(value.parsedData),
                        ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "(Click top right to visit site for more settings)",
                    style: context.theme.textTheme.labelMedium?.copyWith(
                      color: context.theme.hintColor,
                    ),
                  ),
                ),
              ],
            ),
            SettingsSection(
              title: "Anime & Manga",
              tiles: [
                PopupSettingsTile(
                  title: "Title Language",
                  value: user.value?.options?.titleLanguage,
                  items: [
                    PopupSettingItem(
                      value: Enum$UserTitleLanguage.NATIVE,
                      label: Enum$UserTitleLanguage.NATIVE.name.capitalize(),
                    ),
                    PopupSettingItem(
                      value: Enum$UserTitleLanguage.ROMAJI,
                      label: Enum$UserTitleLanguage.ROMAJI.name.capitalize(),
                    ),
                    PopupSettingItem(
                      value: Enum$UserTitleLanguage.ENGLISH,
                      label: Enum$UserTitleLanguage.ENGLISH.name.capitalize(),
                    ),
                  ],
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(titleLanguage: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                PopupSettingsTile(
                  title: "Staff & Character Name Language",
                  value: user.value?.options?.staffNameLanguage,
                  items: [
                    PopupSettingItem(
                      value: Enum$UserStaffNameLanguage.NATIVE,
                      label: Enum$UserStaffNameLanguage.NATIVE.name
                          .capitalize(),
                    ),
                    PopupSettingItem(
                      value: Enum$UserStaffNameLanguage.ROMAJI,
                      label: Enum$UserStaffNameLanguage.ROMAJI.name
                          .capitalize(),
                    ),
                    PopupSettingItem(
                      value: Enum$UserStaffNameLanguage.ROMAJI_WESTERN,
                      label: Enum$UserStaffNameLanguage.ROMAJI_WESTERN.name
                          .capitalize(),
                    ),
                  ],
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(staffNameLanguage: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                PopupSettingsTile(
                  title: "Activity Time",
                  value: user.value!.options!.activityMergeTime!,
                  items: mergeTimes
                      .map(
                        (e) => PopupSettingItem(
                          value: e,
                          label: switch (e) {
                            0 => 'Never',
                            30 => '30 Minutes',
                            60 => '1 Hour',
                            120 => '2 Hours',
                            180 => '3 Hours',
                            360 => '6 Hours',
                            720 => '12 Hours',
                            1440 => '1 Day',
                            2880 => '2 Days',
                            4320 => '3 Days',
                            10080 => '1 Week',
                            20160 => '2 Weeks',
                            29160 => 'Always',
                            _ => e.toString(),
                          },
                        ),
                      )
                      .toList(),
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(activityMergeTime: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                SwitchSettingsTile(
                  title: "Airing Anime Notifications",
                  value: user.value!.options!.airingNotifications!,
                  onChanged: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          airingNotifications: value,
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                if (!hideAdultContent) ...[
                  SwitchSettingsTile(
                    title: "Dsiplay 18+ Content",
                    value: user.value!.options!.displayAdultContent!,
                    onChanged: (value) =>
                        mutationUpdateUser(
                          Variables$Mutation$UpdateUser(
                            displayAdultContent: value,
                          ),
                        ).then(
                          (value) => ref
                              .read(userProvider.notifier)
                              .updateUser(value.parsedData),
                        ),
                  ),
                  SwitchSettingsTile(
                    title: "Include 18+ Media on Browse Page by Default",
                    value:
                        user.value!.options!.includeAdultContentInSearch ??
                        true,
                    onChanged: (value) =>
                        mutationUpdateUser(
                          Variables$Mutation$UpdateUser(
                            includeAdultContentInSearch: value,
                          ),
                        ).then(
                          (value) => ref
                              .read(userProvider.notifier)
                              .updateUser(value.parsedData),
                        ),
                  ),
                ],
              ],
            ),
          ],
          if (user.value != null)
            SettingsSection(
              title: "Lists",
              tiles: [
                PopupSettingsTile(
                  title: "Scoring System",
                  value: user.value!.mediaListOptions!.scoreFormat!,
                  items: [
                    for (var score in Enum$ScoreFormat.values.noUnknown)
                      PopupSettingItem(
                        value: score,
                        label: switch (score) {
                          Enum$ScoreFormat.POINT_3 =>
                            "3 Point Smiley ${scoreToText(score, 3)}",
                          Enum$ScoreFormat.POINT_5 =>
                            "5 Point ${scoreToText(score, 3)}",
                          Enum$ScoreFormat.POINT_10 =>
                            "10 Point ${scoreToText(score, 5)}",
                          Enum$ScoreFormat.POINT_10_DECIMAL =>
                            "10 Point Decimal ${scoreToText(score, 5.5)}",
                          Enum$ScoreFormat.POINT_100 =>
                            "100 Point ${scoreToText(score, 50)}",
                          _ => "",
                        },
                      ),
                  ],
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(scoreFormat: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                PopupSettingsTile(
                  title: "Default List Order",
                  value: user.value!.mediaListOptions!.rowOrder!,
                  items: [
                    PopupSettingItem(value: "score", label: "Score"),
                    PopupSettingItem(value: "title", label: "Title"),
                    PopupSettingItem(value: "updatedAt", label: "Last Updated"),
                    PopupSettingItem(value: "id", label: "Last Added"),
                  ],
                  onSelected: (value) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(rowOrder: value),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                MultiPopupSettingsTile(
                  title: "Split Completed List Section By Format",
                  initialValues: [
                    user
                                .value!
                                .mediaListOptions!
                                .animeList!
                                .splitCompletedSectionByFormat ==
                            true
                        ? "anime"
                        : null,
                    user
                                .value!
                                .mediaListOptions!
                                .mangaList!
                                .splitCompletedSectionByFormat ==
                            true
                        ? "manga"
                        : null,
                  ],
                  items: [
                    PopupSettingCheckbox(value: "anime", label: "Anime"),
                    PopupSettingCheckbox(value: "manga", label: "Manga"),
                  ],
                  onSaved: (values) {
                    if (values.contains("anime")) {
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          animeListOptions: Input$MediaListOptionsInput(
                            splitCompletedSectionByFormat:
                                !(user
                                        .value!
                                        .mediaListOptions!
                                        .animeList!
                                        .splitCompletedSectionByFormat ??
                                    false),
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      );
                    }
                    if (values.contains("manga")) {
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          mangaListOptions: Input$MediaListOptionsInput(
                            splitCompletedSectionByFormat:
                                !(user
                                        .value!
                                        .mediaListOptions!
                                        .mangaList!
                                        .splitCompletedSectionByFormat ??
                                    false),
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      );
                    }

                    if (values.length == 1 && values.first == null) {
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          mangaListOptions: Input$MediaListOptionsInput(
                            splitCompletedSectionByFormat: false,
                          ),
                          animeListOptions: Input$MediaListOptionsInput(
                            splitCompletedSectionByFormat: false,
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      );
                    }
                  },
                ),
                if (user.value!.mediaListOptions!.scoreFormat != .POINT_3)
                  SwitchSettingsTile(
                    title: "Advaced Scores",
                    value:
                        user
                            .value!
                            .mediaListOptions!
                            .animeList!
                            .advancedScoringEnabled ??
                        false,
                    onChanged: (value) =>
                        mutationUpdateUser(
                          Variables$Mutation$UpdateUser(
                            animeListOptions: Input$MediaListOptionsInput(
                              advancedScoringEnabled: value,
                            ),
                          ),
                        ).then(
                          (value) => ref
                              .read(userProvider.notifier)
                              .updateUser(value.parsedData),
                        ),
                  ),
                if (user
                        .value!
                        .mediaListOptions!
                        .animeList!
                        .advancedScoringEnabled ==
                    true)
                  CustomListSetting(
                    initialList: user
                        .value!
                        .mediaListOptions!
                        .animeList!
                        .advancedScoring!,
                    onUpdate: (values) =>
                        mutationUpdateUser(
                          Variables$Mutation$UpdateUser(
                            animeListOptions: Input$MediaListOptionsInput(
                              advancedScoring: values,
                            ),
                          ),
                        ).then(
                          (v) => ref
                              .read(userProvider.notifier)
                              .updateUser(v.parsedData),
                        ),
                    title: "Advaced Scores Category",
                  ),
                PopupSettingsTile(
                  title: "Default Home Page List",
                  value: settings.defaultHomeList,
                  onSelected: (value) => ref
                      .read(settingsProvider.notifier)
                      .updateDefaultHomeList(value),
                  items: [
                    PopupSettingItem(
                      value: Enum$MediaType.ANIME,
                      label: "Anime",
                    ),
                    PopupSettingItem(
                      value: Enum$MediaType.MANGA,
                      label: "Manga",
                    ),
                  ],
                ),
                SettingsTile(
                  title: Text("Reorder Anime List"),
                  onTap: () async {
                    final initialList = combineList(
                      user.value!.mediaListOptions!.animeList!.customLists!,
                      user
                                  .value!
                                  .mediaListOptions!
                                  .animeList!
                                  .splitCompletedSectionByFormat ==
                              true
                          ? defaultSectionOrder[1]['anime']!
                          : defaultSectionOrder[0]['anime']!,
                    );
                    final updatedList = await showDialog<List<String?>>(
                      context: context,
                      builder: (context) =>
                          ReorderSections(initialList: initialList),
                    );
                    if (updatedList != null &&
                        !updatedList.equals(initialList)) {
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          animeListOptions: Input$MediaListOptionsInput(
                            sectionOrder: updatedList,
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      );
                    }
                  },
                ),
                SettingsTile(
                  title: Text("Reorder Manga List"),
                  onTap: () async {
                    final initialList = combineList(
                      user.value!.mediaListOptions!.mangaList!.customLists!,
                      user
                                  .value!
                                  .mediaListOptions!
                                  .mangaList!
                                  .splitCompletedSectionByFormat ==
                              true
                          ? defaultSectionOrder[1]['manga']!
                          : defaultSectionOrder[0]['manga']!,
                    );
                    final updatedList = await showDialog<List<String?>>(
                      context: context,
                      builder: (context) =>
                          ReorderSections(initialList: initialList),
                    );
                    if (updatedList != null &&
                        !updatedList.equals(initialList)) {
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          mangaListOptions: Input$MediaListOptionsInput(
                            sectionOrder: updatedList,
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      );
                    }
                  },
                ),
                CustomListSetting(
                  title: "Custom Anime List",
                  initialList:
                      user.value!.mediaListOptions!.animeList!.customLists ??
                      [],
                  onUpdate: (values) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          animeListOptions: Input$MediaListOptionsInput(
                            customLists: values,
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
                CustomListSetting(
                  title: "Custom Manga List",
                  initialList:
                      user.value!.mediaListOptions!.mangaList!.customLists ??
                      [],
                  onUpdate: (values) =>
                      mutationUpdateUser(
                        Variables$Mutation$UpdateUser(
                          mangaListOptions: Input$MediaListOptionsInput(
                            customLists: values,
                          ),
                        ),
                      ).then(
                        (value) => ref
                            .read(userProvider.notifier)
                            .updateUser(value.parsedData),
                      ),
                ),
              ],
            ),
          SettingsSection(
            title: "Cache",
            tiles: [
              SettingsTile(
                title: Text("Clear Image Cache"),
                subtitle: Text(
                  snapshot.connectionState == ConnectionState.done
                      ? "${((snapshot.data ?? 0) / (1024 * 1024)).toStringAsFixed(2)} MB"
                      : "Loading...",
                ),
                onTap: snapshot.connectionState != ConnectionState.done
                    ? null
                    : () async {
                        if (manager is! DefaultCacheManager) return;

                        await manager.emptyCache();
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Image cache cleared")),
                          );
                        }
                        refreshKey.value++;
                      },
              ),
              SettingsTile(
                title: Text("Clear Request Cache"),
                onTap: () async {
                  gqlClient.cache.store.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Request cache cleared")),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<String?> combineList(
    List<String?> customList,
    List<String> defaultOrder,
  ) {
    final list = [...defaultOrder, ...customList];

    return list;
  }
}

class ReorderSections extends HookWidget {
  const ReorderSections({super.key, required this.initialList});

  final List<String?> initialList;

  @override
  Widget build(BuildContext context) {
    final list = useState([...initialList]);

    return Dialog(
      child: ReorderableListView(
        shrinkWrap: true,
        onReorderItem: (oldIndex, newIndex) => list.value = [
          ...list.value..insert(newIndex, list.value.removeAt(oldIndex)),
        ],
        footer: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 5,
            children: [
              TextButton(onPressed: () => context.pop(), child: Text("Cancel")),
              if (!list.value
                  .whereNot((l) => l == null)
                  .toList()
                  .equals(initialList)) ...[
                FilledButton(
                  onPressed: () => context.pop(
                    list.value.whereNot((v) => v == null).toList(),
                  ),
                  child: Text("Save"),
                ),
                FilledButton(
                  onPressed: () => list.value = [...initialList],
                  child: Text("Revert"),
                ),
              ],
            ],
          ),
        ),
        children: [
          for (var (idx, list) in list.value.indexed)
            ListTile(key: Key("$idx"), title: Text(list ?? "")),
        ],
      ),
    );
  }
}

class CustomListSetting extends HookWidget {
  const CustomListSetting({
    super.key,
    required this.initialList,
    required this.onUpdate,
    required this.title,
  });

  final List<String?> initialList;
  final String title;
  final Function(List<String?> values) onUpdate;

  @override
  Widget build(BuildContext context) {
    final customLists = useState([...initialList]);

    return SettingsTile(
      title: Text(title),
      subtitle: DefaultTextStyle(
        style: TextStyle(),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            for (var (idx, list) in customLists.value.indexed)
              if (list != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: CustomListField(
                    key: Key("$idx"),
                    text: list,
                    onChanged: (value) {
                      customLists.value = [
                        ...customLists.value
                          ..replaceRange(idx, idx + 1, [value]),
                      ];
                    },
                    onDelete: () => customLists.value = [
                      ...customLists.value..removeAt(idx),
                    ],
                  ),
                ),
            Row(
              spacing: 5,
              children: [
                TextButton(
                  onPressed: () =>
                      customLists.value = [...customLists.value, ""],
                  child: Text('Add'),
                ),
                if (!customLists.value
                    .whereNot((l) => l == null)
                    .toList()
                    .equals(initialList)) ...[
                  FilledButton(
                    onPressed: () {
                      // remove empty strings
                      final newLists = customLists.value
                          .where((list) => list?.isNotEmpty == true)
                          .toList();
                      if (newLists.isEmpty) return;
                      onUpdate(newLists);
                    },
                    child: Text('Save'),
                  ),
                  FilledButton(
                    onPressed: () {
                      customLists.value = [...initialList];
                    },
                    child: Text("Revert"),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomListField extends HookWidget {
  const CustomListField({
    super.key,
    required this.onChanged,
    required this.onDelete,
    required this.text,
  });

  final void Function(String value) onChanged;
  final VoidCallback onDelete;
  final String text;

  @override
  Widget build(BuildContext context) {
    final textController = useTextEditingController(text: text);

    // Assume the passed `text` will always be correct (Main purpose for text updates on revert)
    useEffect(() {
      if (text != textController.text) textController.text = text;
      return null;
    }, [text]);
    return TextField(
      controller: textController,
      onChanged: onChanged,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: imageRadius),
        suffixIcon: IconButton(onPressed: onDelete, icon: Icon(Icons.clear)),
      ),
    );
  }
}
