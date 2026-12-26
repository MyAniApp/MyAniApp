import 'package:gql_http_link/gql_http_link.dart';
import 'package:myaniapp/graphql/__gen/notifications.graphql.dart';
import 'package:myaniapp/graphql/__gen/viewer.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/notifications/notifications.dart';
import 'package:myaniapp/notifications/push.dart';
import 'package:myaniapp/routes.dart';
import 'package:mygraphql/graphql.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      if (!(await PushNotifications().hasPermission())) {
        return true;
      }
      await PushNotifications().init();
      // show debug notification
      // PushNotifications().show(
      //   'Notification run',
      //   PushNotifications.testDetails(),
      //   'Last ran at ${DateTime.now().toIso8601String()}',
      //   id: 92127,
      // );
      final client = GraphqlClient(
        cache: Cache(store: InMemoryStore()),
        link: AuthLink(
          getToken: () async {
            var prefs = await SharedPreferences.getInstance();
            return prefs.getString("token");
          },
          authHeader: "Authorization",
        ).concat(HttpLink("https://graphql.anilist.co")),
      );

      var settings = await SharedPreferences.getInstance();
      if (!settings.containsKey('token')) return true;

      // var user = await client
      //     .request(GNotificationCountReq(
      //       (b) => b..fetchPolicy = FetchPolicy.NoCache,
      //     ))
      //     .first;

      var user = await client
          .query(
            GQLRequest(
              notificationCountQuery,
              fetchPolicy: FetchPolicy.noCache,
              parseData: Query$NotificationCount.fromJson,
            ),
          )
          .last;

      if (user.parsedData?.Viewer?.options?.airingNotifications != true ||
          (user.parsedData?.Viewer?.unreadNotificationCount ?? 0) == 0) {
        return true;
      }

      var notifsReq = await client
          .query(
            GQLRequest(
              notificationsQuery,
              fetchPolicy: FetchPolicy.noCache,
              parseData: Query$Notifications.fromJson,
            ),
          )
          .last;

      var notifs = notifsReq.parsedData?.Page?.notifications?.take(
        user.parsedData!.Viewer!.unreadNotificationCount!,
      );

      if (notifs?.isEmpty == true) return true;

      for (var notif in notifs!) {
        if (notif == null) continue;

        var parsed = AnilistNotification(notification: notif);
        var texts = parsed.extractText();

        if (notif
            is Query$Notifications$Page$notifications$$AiringNotification) {
          await PushNotifications().show(
            notif.media?.title?.userPreferred,
            await PushNotifications.releaseDetails(
              bigPictureUrl: notif.media!.coverImage?.extraLarge,
            ),
            texts.join(),
            payload: {'path': Routes.media(notif.media!.id)},
          );
          continue;
        }

        if (parsed.isMedia) {
          await PushNotifications().show(
            texts[0],
            PushNotifications.mediaDetails(),
            texts.join(),
            payload: notif.$__typename != 'MediaDeletionNotification'
                ? {'path': Routes.media((notif as dynamic).media.id)}
                : null,
          );
        } else if (parsed.isActivity) {
          await PushNotifications().show(
            texts[0],
            await PushNotifications.activityDetails(
              avatar: (notif as dynamic)?.user?.avatar?.large,
            ),
            texts.join(),
            payload: {'path': Routes.activity((notif as dynamic).activityId)},
          );
        } else if (parsed.isThread) {
          await PushNotifications().show(
            texts[0],
            PushNotifications.threadDetails(),
            texts.join(),
            payload: {'path': Routes.thread((notif as dynamic).thread.id)},
          );
        } else if (notif.$__typename == 'FollowingNotification') {
          await PushNotifications().show(
            texts[0],
            await PushNotifications.followingDetails(
              avatar:
                  (notif
                          as Query$Notifications$Page$notifications$$FollowingNotification)
                      .user
                      ?.avatar
                      ?.large,
            ),
            texts.join(),
            payload: {'path': Routes.user(notif.user!.name)},
          );
        } else if (notif
            is Query$Notifications$Page$notifications$$FollowRequestNotification) {
          await PushNotifications().show(
            texts[0],
            await PushNotifications.followingRequestDetails(
              avatar: notif.user?.avatar?.large,
            ),
            texts.join(),
            payload: {'path': Routes.notifications},
          );
        }
      }
    } catch (err) {
      PushNotifications().show(
        'An Error Occurred',
        PushNotifications.testDetails(),
        err.toString(),
      );
    }
    return true;
  });
}
