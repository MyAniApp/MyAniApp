import 'package:flutter_hooks/flutter_hooks.dart' hide useTabController;
import 'package:go_router/go_router.dart';
import 'package:material_hooks/material_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myaniapp/app/search/character.screen.dart';
import 'package:myaniapp/app/search/media/editor.dart';
import 'package:myaniapp/app/search/media/query.dart';
import 'package:myaniapp/app/search/media/screen.dart';
import 'package:myaniapp/app/search/staff.screen.dart';
import 'package:myaniapp/app/search/user.screen.dart';

class SearchScreen extends HookWidget {
  const SearchScreen({super.key, this.autofocus, this.initialQuery});

  final bool? autofocus;
  final MediaSearchQuery? initialQuery;

  @override
  Widget build(BuildContext context) {
    final search = useState<String?>(null);
    final mediaQuery = useState<MediaSearchQuery>(
      initialQuery ?? MediaSearchQuery({}),
    );
    final tabController = useTabController(initialLength: 4);
    useListenable(tabController);

    final focusNode = useFocusNode();
    final isAnimationComplete = useState(false);
    final animation = ModalRoute.of(context)?.animation;

    // such a weird way to focus the textfield bc its a hero
    useEffect(() {
      if (autofocus != true) {
        return null;
      }
      void completeFlightAndFocus() {
        isAnimationComplete.value = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            focusNode.requestFocus();
          }
        });
      }

      void listener(AnimationStatus status) {
        if (status == AnimationStatus.completed) {
          animation?.removeStatusListener(listener);
          completeFlightAndFocus();
        }
      }

      animation?.addStatusListener(listener);

      return () => animation?.removeStatusListener(listener);
    }, [animation]);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        titleSpacing: 8,
        title: Hero(
          tag: "search",
          child: Material(
            child: TextField(
              focusNode: isAnimationComplete.value ? focusNode : null,
              autofocus: false,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                prefixIcon: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: BackButton(),
                ),
                hintText: "Search",
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                suffixIcon: tabController.index == 0
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: IconButton(
                          onPressed: () async {
                            focusNode.unfocus();
                            final updatedQuery = await MediaSearchEditor.show(
                              context,
                              mediaQuery.value,
                            );
                            if (updatedQuery != null) {
                              mediaQuery.value = updatedQuery;
                            }
                            // _focusNode.unfocus();
                          },
                          icon: const Icon(Icons.more_horiz),
                        ),
                      )
                    : null,
              ),
              onSubmitted: (value) {
                search.value = value.isNotEmpty ? value : null;
              },
            ),
          ),
        ),
        bottom: TabBar(
          isScrollable: true,
          controller: tabController,
          tabs: [
            Tab(text: "Media"),
            Tab(text: "Staff"),
            Tab(text: "Characters"),
            Tab(text: "Users"),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          MediaSearchScreen(
            key: Key(mediaQuery.value.toString()),
            search: mediaQuery.value..search = search.value,
          ),
          StaffSearchScreen(search.value),
          CharacterSearchScreen(search.value),
          UserSearchScreen(search.value),
        ],
      ),
    );
  }
}
