import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:myaniapp/app/home/forum/create.dart';
import 'package:myaniapp/app/home/forum/new.dart';
import 'package:myaniapp/app/home/forum/overview.dart';
import 'package:myaniapp/app/home/forum/recent.dart';
import 'package:myaniapp/app/home/forum/search.dart';
import 'package:myaniapp/app/home/forum/subscribed.dart';
import 'package:myaniapp/common/custom_dropdown.dart';
import 'package:myaniapp/common/hiding_floating_button.dart';
import 'package:myaniapp/extensions.dart';
import 'package:myaniapp/routes.dart';

enum ForumTabs { overview, recent, $new, subscribed, search }

class ForumCategory {
  final String name;
  final int id;

  ForumCategory({required this.name, required this.id});
}

final allCategories = [
  ForumCategory(id: 7, name: 'General'),
  ForumCategory(id: 1, name: "Anime"),
  ForumCategory(id: 2, name: "Manga"),
  ForumCategory(id: 5, name: "Release Discussion"),
  ForumCategory(id: 8, name: "News"),
  ForumCategory(id: 13, name: "Site Announcements"),
  ForumCategory(id: 19, name: "Events"),
  ForumCategory(id: 9, name: "Music"),
  ForumCategory(id: 10, name: "Gaming"),
  ForumCategory(id: 4, name: "Visual Novels"),
  ForumCategory(id: 3, name: "Light Novels"),
  ForumCategory(id: 16, name: "Forum Games"),
  ForumCategory(id: 15, name: "Recommendations"),
  ForumCategory(id: 11, name: "Site Feedback"),
  ForumCategory(id: 12, name: "Bug Reports"),
  ForumCategory(id: 18, name: "AniList Apps"),
  // ForumCategory(id: 17, name: "Misc"), got removed
];

class ForumScreen extends StatefulWidget {
  const ForumScreen({
    super.key,
    this.search,
    this.category,
    required this.tab,
    this.overlay = false,
  });

  final String tab;
  final String? search;
  final int? category;
  final bool overlay;

  @override
  State<ForumScreen> createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void goTo(ForumTabs tab, {int? category, String? search}) {
    final targetTab = category != null && tab == ForumTabs.overview
        ? ForumTabs.recent
        : tab;
    final location = widget.overlay
        ? Routes.forumsOverlay(targetTab, search: search, category: category)
        : Routes.forums(targetTab, search: search, category: category);

    if (widget.overlay) {
      context.replace(location);
    } else {
      context.go(location);
    }
  }

  @override
  Widget build(BuildContext context) {
    var tabEnum = ForumTabs.values.firstWhere(
      (element) => element.name == widget.tab,
    );

    return HidingFloatingButton(
      button: FloatingActionButton(
        heroTag: 'thread_create',
        onPressed: () => CreateThread.show(context),
        child: Icon(Icons.add),
      ),
      builder: (button) => Scaffold(
        key: _scaffoldKey,
        floatingActionButton: button,
        drawer: NavigationDrawer(
          selectedIndex: widget.category == null
              ? 0
              : allCategories.indexWhere(
                      (element) => element.id == widget.category,
                    ) +
                    1,
          onDestinationSelected: (index) => index == 0
              ? goTo(tabEnum, search: widget.search)
              : goTo(
                  tabEnum,
                  category: allCategories.elementAt(index - 1).id,
                  search: widget.search,
                ),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Categories",
                style: context.theme.textTheme.titleMedium,
              ),
            ),
            const NavigationDrawerDestination(
              icon: SizedBox(),
              label: Text("All"),
            ),
            for (var category in allCategories)
              NavigationDrawerDestination(
                icon: const SizedBox(),
                label: Text(category.name),
              ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              title: Row(
                crossAxisAlignment: .center,
                spacing: 10,
                children: [
                  if (widget.overlay && context.canPop()) BackButton(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 130),
                    child: SheetDropdownMenu(
                      key: Key(widget.tab),
                      value: tabEnum,
                      onChanged: (values) => goTo(
                        values.first,
                        category: values.first == ForumTabs.overview
                            ? null
                            : widget.category,
                        search: widget.search,
                      ),
                      items: ForumTabs.values.map(
                        (e) => DropdownMenuEntry(
                          value: e,
                          label: e != ForumTabs.$new
                              ? e.name.capitalize()
                              : "New",
                        ),
                      ),
                    ),
                  ),
                  if (tabEnum != .search)
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 200),
                      child: SheetDropdownMenu(
                        key: Key(widget.tab),
                        value: widget.category != null
                            ? allCategories.firstWhere(
                                (element) => element.id == widget.category,
                              )
                            : null,
                        hint: "Select a Category",
                        onChanged: (values) {
                          goTo(
                            tabEnum,
                            category: values.first?.id,
                            search: widget.search,
                          );
                        },
                        onClear: () {
                          goTo(tabEnum, search: widget.search);
                        },
                        items: allCategories.map(
                          (e) => DropdownMenuEntry(
                            value: e,
                            label: e.name.capitalize(),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
          body: switch (tabEnum) {
            ForumTabs.overview => const ForumOverviewTab(),
            ForumTabs.recent => ForumRecentTab(categoryId: widget.category),
            ForumTabs.$new => ForumNewTab(categoryId: widget.category),
            ForumTabs.subscribed => ForumSubscribedTab(
              categoryId: widget.category,
            ),
            ForumTabs.search => ForumSearchTab(
              search: widget.search,
              onChange: (search) =>
                  goTo(tabEnum, category: widget.category, search: search),
            ),
          },
        ),
      ),
    );
  }
}
