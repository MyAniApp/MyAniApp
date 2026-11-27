import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:myaniapp/common/media_list_view.dart';
import 'package:myaniapp/graphql/__gen/media_list.graphql.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:mygraphql/graphql.dart';

class UserListScreen extends StatefulHookWidget {
  const UserListScreen({super.key, required this.name, required this.type});

  final String name;
  final Enum$MediaType type;

  @override
  State<UserListScreen> createState() => _UserAnimeScreenState();
}

class _UserAnimeScreenState extends State<UserListScreen> {
  Icon getThumbIcon(Set<WidgetState> state) {
    if (state.contains(WidgetState.selected)) {
      return const Icon(Icons.tv);
    }

    return const Icon(Icons.book);
  }

  @override
  Widget build(BuildContext context) {
    final mediaType = useState(widget.type);
    var (:snapshot, :fetchMore, :refetch) = gqlClient.useQuery(
      GQLRequest(
        mediaListQuery,
        variables: Variables$Query$MediaList(
          userName: widget.name,
          type: mediaType.value,
        ).toJson(),
        fetchPolicy: FetchPolicy.noCache,
        parseData: Query$MediaList.fromJson,
      ),
    );

    return RefreshIndicator.adaptive(
      onRefresh: refetch,
      notificationPredicate: (notification) => notification.depth == 1,
      child: MediaListView(
        response: snapshot,
        type: mediaType.value,
        refetch: refetch,
        appBarActions: [
          Tooltip(
            message:
                "${mediaType.value == Enum$MediaType.ANIME ? "Anime" : "Manga"} List",
            child: Switch.adaptive(
              value: mediaType.value == Enum$MediaType.ANIME,
              onChanged: (value) => setState(
                () => mediaType.value = mediaType.value == Enum$MediaType.ANIME
                    ? Enum$MediaType.MANGA
                    : Enum$MediaType.ANIME,
              ),
              thumbIcon: WidgetStateProperty.resolveWith(getThumbIcon),
            ),
          ),
        ],
      ),
    );
  }
}
