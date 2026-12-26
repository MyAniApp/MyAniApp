import 'package:myaniapp/graphql/__gen/activity.graphql.dart';
import 'package:myaniapp/graphql/__gen/home_activities.graphql.dart'
    hide Variables$Mutation$SaveTextActivity;
import 'package:myaniapp/graphql/__gen/media.graphql.dart';
import 'package:myaniapp/graphql/__gen/recommendations.graphql.dart';
import 'package:myaniapp/graphql/__gen/schema.graphql.dart';
import 'package:myaniapp/graphql/__gen/thread.graphql.dart';
import 'package:myaniapp/graphql/__gen/user.graphql.dart';
import 'package:myaniapp/graphql/__gen/viewer.graphql.dart';
import 'package:myaniapp/graphql/queries.dart';
import 'package:myaniapp/main.dart';
import 'package:mygraphql/graphql.dart';

Future<GQLResponse> mutationToggleLike(Enum$LikeableType type, int id) {
  return gqlClient
      .query(
        GQLRequest(
          toggleLikeQuery,
          variables: Variables$Mutation$ToggleLike(id: id, type: type).toJson(),
        ),
      )
      .last;
}

enum ToggableSubscripition { activity, thread }

Future<GQLResponse> mutationToggleSubscription(
  ToggableSubscripition type,
  int id,
  bool isSubscribed,
) {
  return switch (type) {
    ToggableSubscripition.thread =>
      gqlClient
          .query(
            GQLRequest(
              toggleThreadSubscriptionQuery,
              variables: Variables$Mutation$ToggleThreadSubscription(
                id: id,
                subscribe: isSubscribed,
              ).toJson(),
            ),
          )
          .last,
    ToggableSubscripition.activity =>
      gqlClient
          .query(
            GQLRequest(
              toggleActivitySubscriptionQuery,
              variables: Variables$Mutation$ToggleActivitySubscription(
                id: id,
                subscribe: isSubscribed,
              ).toJson(),
            ),
          )
          .last,
  };
}

Future<GQLResponse> mutationSaveComment(
  String text, {
  int? parentCommentId,
  int? threadId,
}) {
  return gqlClient
      .query(
        GQLRequest(
          saveCommentQuery,
          variables: Variables$Mutation$SaveComment(
            comment: text,
            threadId: threadId,
            parentCommentId: parentCommentId,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationSaveTextActivity(String text, {int? id}) {
  return gqlClient
      .query(
        GQLRequest(
          saveTextActivityQuery,
          variables: Variables$Mutation$SaveTextActivity(
            text: text,
            id: id,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationSaveMessageActivity(String text, {int? id}) {
  return gqlClient
      .query(
        GQLRequest(
          saveMessageActivityQuery,
          variables: Variables$Mutation$SaveMessageActivity(
            message: text,
            id: id,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationSaveActivityReply(int id, String text) {
  return gqlClient
      .query(
        GQLRequest(
          saveActivityReplyQuery,
          variables: Variables$Mutation$SaveActivityReply(
            text: text,
            activityId: id,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationToggleFavorite({
  int? animeId,
  int? mangaId,
  int? characterId,
  int? staffId,
  int? studioId,
}) {
  return gqlClient
      .query(
        GQLRequest(
          toggleFavoriteQuery,
          variables: Variables$Mutation$ToggleFavorite(
            characterId: characterId,
            animeId: animeId,
            mangaId: mangaId,
            staffId: staffId,
            studioId: staffId,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationSaveRecommendation(
  int mediaId,
  int mediaRecId,
  Enum$RecommendationRating rating,
) {
  return gqlClient
      .query(
        GQLRequest(
          saveRecommendationQuery,
          variables: Variables$Mutation$SaveRecommendation(
            mediaId: mediaId,
            mediaRecommendationId: mediaRecId,
            rating: rating,
          ).toJson(),
        ),
      )
      .last;
}

Future<GQLResponse<Fragment$ThisUser>> mutationUpdateUser(
  Variables$Mutation$UpdateUser variables,
) {
  return gqlClient
      .query(
        GQLRequest(
          updateUserQuery,
          parseData: (json) => Fragment$ThisUser.fromJson(json['UpdateUser']),
          variables: variables.toJson(),
        ),
      )
      .last;
}

Future<GQLResponse> mutationSaveThread(
  Variables$Mutation$SaveThread variables,
) {
  return gqlClient
      .query(GQLRequest(saveThreadQuery, variables: variables.toJson()))
      .last;
}

Future<GQLResponse<Mutation$UserToggleFollow>> mutationUserToggleFollow(
  int userId,
  String? note,
) {
  return gqlClient
      .query(
        GQLRequest(
          userToggleFollowQuery,
          variables: Variables$Mutation$UserToggleFollow(
            id: userId,
            note: note,
          ).toJson(),
          parseData: Mutation$UserToggleFollow.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$CancelFollowRequest>> mutationCancelFollowRequest(
  int userId,
) {
  return gqlClient
      .query(
        GQLRequest(
          cancelFollowRequestQuery,
          variables: Variables$Mutation$CancelFollowRequest(
            id: userId,
          ).toJson(),
          parseData: Mutation$CancelFollowRequest.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$ApproveFollowRequest>> mutationApproveFollowRequest(
  int userId,
) {
  return gqlClient
      .query(
        GQLRequest(
          approveFollowRequestQuery,
          variables: Variables$Mutation$ApproveFollowRequest(
            id: userId,
          ).toJson(),
          parseData: Mutation$ApproveFollowRequest.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$DeclineFollowRequest>> mutationDeclineFollowRequest(
  int userId,
) {
  return gqlClient
      .query(
        GQLRequest(
          declineFollowRequestQuery,
          variables: Variables$Mutation$DeclineFollowRequest(
            id: userId,
          ).toJson(),
          parseData: Mutation$DeclineFollowRequest.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$DeleteActivityReply>> mutationDeleteActivityReply(
  int replyId,
) {
  return gqlClient
      .query(
        GQLRequest(
          deleteActivityReplyQuery,
          variables: Variables$Mutation$DeleteActivityReply(
            id: replyId,
          ).toJson(),
          parseData: Mutation$DeleteActivityReply.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$DeleteComment>> mutationDeleteComment(
  int commentId,
) {
  return gqlClient
      .query(
        GQLRequest(
          deleteCommentQuery,
          variables: Variables$Mutation$DeleteComment(id: commentId).toJson(),
          parseData: Mutation$DeleteComment.fromJson,
        ),
      )
      .last;
}

Future<GQLResponse<Mutation$DeleteCustomList>> mutationDeleteCustomList(
  String name,
  Enum$MediaType type,
) {
  return gqlClient
      .query(
        GQLRequest(
          deleteCustomListQuery,
          variables: Variables$Mutation$DeleteCustomList(
            name: name,
            type: type,
          ).toJson(),
          parseData: Mutation$DeleteCustomList.fromJson,
        ),
      )
      .last;
}
