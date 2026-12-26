import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myaniapp/graphql/__gen/viewer.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:myaniapp/providers/settings.dart';
import 'package:mygraphql/graphql.dart';

final userProvider =
    StreamNotifierProvider<UserStreamProvider, Fragment$ThisUser?>(() {
      return UserStreamProvider();
    });

class UserStreamProvider extends StreamNotifier<Fragment$ThisUser?> {
  @override
  Stream<Fragment$ThisUser?> build() async* {
    var token = ref.watch(settingsProvider.select((value) => value.token));
    if (token == null) {
      yield null;
    } else {
      var stream = gqlClient.query(
        GQLRequest(
          viewerQuery,
          parseData: Query$Viewer.fromJson,
          // fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      // ref.onDispose(() => stream)

      await for (var s in stream) {
        // ref.read(s);
        if (!s.loading) yield s.parsedData?.Viewer;
      }
    }
  }

  void updateUser(Fragment$ThisUser? user) {
    if (user != null) state = AsyncData(user);
  }

  Future<void> refreshCache() async {
    final u = await gqlClient
        .query(
          GQLRequest(
            viewerQuery,
            parseData: Query$Viewer.fromJson,
            fetchPolicy: .cacheOnly,
          ),
        )
        .last;
    if (u.parsedData != null) state = AsyncData(u.parsedData?.Viewer);
  }

  void logout() {
    state = AsyncData(null);
  }
}

// final userProvider = StreamProvider.autoDispose<Fragment$ThisUser?>((
//   ref,
// ) async* {
//   var token = ref.watch(settingsProvider.select((value) => value.token));
//   if (token == null) {
//     yield null;
//   } else {
//     var stream = gqlClient.query(
//       GQLRequest(
//         viewerQuery,
//         parseData: Query$Viewer.fromJson,
//         // fetchPolicy: FetchPolicy.networkOnly,
//       ),
//     );

//     // ref.onDispose(() => stream)

//     await for (var s in stream) {
//       // ref.read(s);
//       if (!s.loading) yield s.parsedData?.Viewer;
//     }
//   }
// });
