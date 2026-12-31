import 'fragments/message_activity.graphql.dart';
import 'fragments/page_info.graphql.dart';
import 'fragments/user.graphql.dart';

import 'package:gql/ast.dart';

import 'schema.graphql.dart';

class Variables$Query$SentMessages {
  factory Variables$Query$SentMessages({
    int? messengerId,
    int? page,
    int? perPage,
  }) => Variables$Query$SentMessages._({
    if (messengerId != null) r'messengerId': messengerId,
    if (page != null) r'page': page,
    if (perPage != null) r'perPage': perPage,
  });

  Variables$Query$SentMessages._(this._$data);

  factory Variables$Query$SentMessages.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('messengerId')) {
      final l$messengerId = data['messengerId'];
      result$data['messengerId'] = (l$messengerId as int?);
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    if (data.containsKey('perPage')) {
      final l$perPage = data['perPage'];
      result$data['perPage'] = (l$perPage as int?);
    }
    return Variables$Query$SentMessages._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get messengerId => (_$data['messengerId'] as int?);

  int? get page => (_$data['page'] as int?);

  int? get perPage => (_$data['perPage'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('messengerId')) {
      final l$messengerId = messengerId;
      result$data['messengerId'] = l$messengerId;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    if (_$data.containsKey('perPage')) {
      final l$perPage = perPage;
      result$data['perPage'] = l$perPage;
    }
    return result$data;
  }

  CopyWith$Variables$Query$SentMessages<Variables$Query$SentMessages>
  get copyWith => CopyWith$Variables$Query$SentMessages(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$SentMessages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$messengerId = messengerId;
    final lOther$messengerId = other.messengerId;
    if (_$data.containsKey('messengerId') !=
        other._$data.containsKey('messengerId')) {
      return false;
    }
    if (l$messengerId != lOther$messengerId) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    final l$perPage = perPage;
    final lOther$perPage = other.perPage;
    if (_$data.containsKey('perPage') != other._$data.containsKey('perPage')) {
      return false;
    }
    if (l$perPage != lOther$perPage) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$messengerId = messengerId;
    final l$page = page;
    final l$perPage = perPage;
    return Object.hashAll([
      _$data.containsKey('messengerId') ? l$messengerId : const {},
      _$data.containsKey('page') ? l$page : const {},
      _$data.containsKey('perPage') ? l$perPage : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$SentMessages<TRes> {
  factory CopyWith$Variables$Query$SentMessages(
    Variables$Query$SentMessages instance,
    TRes Function(Variables$Query$SentMessages) then,
  ) = _CopyWithImpl$Variables$Query$SentMessages;

  factory CopyWith$Variables$Query$SentMessages.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$SentMessages;

  TRes call({int? messengerId, int? page, int? perPage});
}

class _CopyWithImpl$Variables$Query$SentMessages<TRes>
    implements CopyWith$Variables$Query$SentMessages<TRes> {
  _CopyWithImpl$Variables$Query$SentMessages(this._instance, this._then);

  final Variables$Query$SentMessages _instance;

  final TRes Function(Variables$Query$SentMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? messengerId = _undefined,
    Object? page = _undefined,
    Object? perPage = _undefined,
  }) => _then(
    Variables$Query$SentMessages._({
      ..._instance._$data,
      if (messengerId != _undefined) 'messengerId': (messengerId as int?),
      if (page != _undefined) 'page': (page as int?),
      if (perPage != _undefined) 'perPage': (perPage as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$SentMessages<TRes>
    implements CopyWith$Variables$Query$SentMessages<TRes> {
  _CopyWithStubImpl$Variables$Query$SentMessages(this._res);

  TRes _res;

  call({int? messengerId, int? page, int? perPage}) => _res;
}

class Query$SentMessages {
  Query$SentMessages({this.Page, this.$__typename = 'Query'});

  factory Query$SentMessages.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$SentMessages(
      Page: l$Page == null
          ? null
          : Query$SentMessages$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$SentMessages$Page? Page;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$Page = Page;
    _resultData['Page'] = l$Page?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$Page = Page;
    final l$$__typename = $__typename;
    return Object.hashAll([l$Page, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages || runtimeType != other.runtimeType) {
      return false;
    }
    final l$Page = Page;
    final lOther$Page = other.Page;
    if (l$Page != lOther$Page) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages on Query$SentMessages {
  CopyWith$Query$SentMessages<Query$SentMessages> get copyWith =>
      CopyWith$Query$SentMessages(this, (i) => i);
}

abstract class CopyWith$Query$SentMessages<TRes> {
  factory CopyWith$Query$SentMessages(
    Query$SentMessages instance,
    TRes Function(Query$SentMessages) then,
  ) = _CopyWithImpl$Query$SentMessages;

  factory CopyWith$Query$SentMessages.stub(TRes res) =
      _CopyWithStubImpl$Query$SentMessages;

  TRes call({Query$SentMessages$Page? Page, String? $__typename});
  CopyWith$Query$SentMessages$Page<TRes> get Page;
}

class _CopyWithImpl$Query$SentMessages<TRes>
    implements CopyWith$Query$SentMessages<TRes> {
  _CopyWithImpl$Query$SentMessages(this._instance, this._then);

  final Query$SentMessages _instance;

  final TRes Function(Query$SentMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$SentMessages(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$SentMessages$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$SentMessages$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$SentMessages$Page.stub(_then(_instance))
        : CopyWith$Query$SentMessages$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$SentMessages<TRes>
    implements CopyWith$Query$SentMessages<TRes> {
  _CopyWithStubImpl$Query$SentMessages(this._res);

  TRes _res;

  call({Query$SentMessages$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$SentMessages$Page<TRes> get Page =>
      CopyWith$Query$SentMessages$Page.stub(_res);
}

const documentNodeQuerySentMessages = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'SentMessages'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'messengerId')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'perPage')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'Page'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
              ArgumentNode(
                name: NameNode(value: 'perPage'),
                value: VariableNode(name: NameNode(value: 'perPage')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PageInfo'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'activities'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'messengerId'),
                      value: VariableNode(name: NameNode(value: 'messengerId')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'type'),
                      value: EnumValueNode(name: NameNode(value: 'MESSAGE')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'sort'),
                      value: EnumValueNode(name: NameNode(value: 'ID_DESC')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'MessageActivity'),
                            isNonNull: false,
                          ),
                        ),
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'MessageActivity'),
                              directives: [],
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionPageInfo,
    fragmentDefinitionMessageActivity,
    fragmentDefinitionUserFragment,
  ],
);

class Query$SentMessages$Page {
  Query$SentMessages$Page({
    this.pageInfo,
    this.activities,
    this.$__typename = 'Page',
  });

  factory Query$SentMessages$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$activities = json['activities'];
    final l$$__typename = json['__typename'];
    return Query$SentMessages$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      activities: (l$activities as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Query$SentMessages$Page$activities.fromJson(
                    (e as Map<String, dynamic>),
                  ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PageInfo? pageInfo;

  final List<Query$SentMessages$Page$activities?>? activities;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$activities = activities;
    _resultData['activities'] = l$activities?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$activities = activities;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$activities == null ? null : Object.hashAll(l$activities.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages$Page || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$activities = activities;
    final lOther$activities = other.activities;
    if (l$activities != null && lOther$activities != null) {
      if (l$activities.length != lOther$activities.length) {
        return false;
      }
      for (int i = 0; i < l$activities.length; i++) {
        final l$activities$entry = l$activities[i];
        final lOther$activities$entry = lOther$activities[i];
        if (l$activities$entry != lOther$activities$entry) {
          return false;
        }
      }
    } else if (l$activities != lOther$activities) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages$Page on Query$SentMessages$Page {
  CopyWith$Query$SentMessages$Page<Query$SentMessages$Page> get copyWith =>
      CopyWith$Query$SentMessages$Page(this, (i) => i);
}

abstract class CopyWith$Query$SentMessages$Page<TRes> {
  factory CopyWith$Query$SentMessages$Page(
    Query$SentMessages$Page instance,
    TRes Function(Query$SentMessages$Page) then,
  ) = _CopyWithImpl$Query$SentMessages$Page;

  factory CopyWith$Query$SentMessages$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$SentMessages$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Query$SentMessages$Page$activities?>? activities,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes activities(
    Iterable<Query$SentMessages$Page$activities?>? Function(
      Iterable<
        CopyWith$Query$SentMessages$Page$activities<
          Query$SentMessages$Page$activities
        >?
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$SentMessages$Page<TRes>
    implements CopyWith$Query$SentMessages$Page<TRes> {
  _CopyWithImpl$Query$SentMessages$Page(this._instance, this._then);

  final Query$SentMessages$Page _instance;

  final TRes Function(Query$SentMessages$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? activities = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$SentMessages$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      activities: activities == _undefined
          ? _instance.activities
          : (activities as List<Query$SentMessages$Page$activities?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Fragment$PageInfo.stub(_then(_instance))
        : CopyWith$Fragment$PageInfo(local$pageInfo, (e) => call(pageInfo: e));
  }

  TRes activities(
    Iterable<Query$SentMessages$Page$activities?>? Function(
      Iterable<
        CopyWith$Query$SentMessages$Page$activities<
          Query$SentMessages$Page$activities
        >?
      >?,
    )
    _fn,
  ) => call(
    activities: _fn(
      _instance.activities?.map(
        (e) => e == null
            ? null
            : CopyWith$Query$SentMessages$Page$activities(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$SentMessages$Page<TRes>
    implements CopyWith$Query$SentMessages$Page<TRes> {
  _CopyWithStubImpl$Query$SentMessages$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Query$SentMessages$Page$activities?>? activities,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  activities(_fn) => _res;
}

class Query$SentMessages$Page$activities {
  Query$SentMessages$Page$activities({required this.$__typename});

  factory Query$SentMessages$Page$activities.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "MessageActivity":
        return Query$SentMessages$Page$activities$$MessageActivity.fromJson(
          json,
        );

      case "TextActivity":
        return Query$SentMessages$Page$activities$$TextActivity.fromJson(json);

      case "ListActivity":
        return Query$SentMessages$Page$activities$$ListActivity.fromJson(json);

      default:
        final l$$__typename = json['__typename'];
        return Query$SentMessages$Page$activities(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages$Page$activities ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages$Page$activities
    on Query$SentMessages$Page$activities {
  CopyWith$Query$SentMessages$Page$activities<
    Query$SentMessages$Page$activities
  >
  get copyWith => CopyWith$Query$SentMessages$Page$activities(this, (i) => i);

  _T when<_T>({
    required _T Function(Query$SentMessages$Page$activities$$MessageActivity)
    messageActivity,
    required _T Function(Query$SentMessages$Page$activities$$TextActivity)
    textActivity,
    required _T Function(Query$SentMessages$Page$activities$$ListActivity)
    listActivity,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MessageActivity":
        return messageActivity(
          this as Query$SentMessages$Page$activities$$MessageActivity,
        );

      case "TextActivity":
        return textActivity(
          this as Query$SentMessages$Page$activities$$TextActivity,
        );

      case "ListActivity":
        return listActivity(
          this as Query$SentMessages$Page$activities$$ListActivity,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Query$SentMessages$Page$activities$$MessageActivity)?
    messageActivity,
    _T Function(Query$SentMessages$Page$activities$$TextActivity)? textActivity,
    _T Function(Query$SentMessages$Page$activities$$ListActivity)? listActivity,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MessageActivity":
        if (messageActivity != null) {
          return messageActivity(
            this as Query$SentMessages$Page$activities$$MessageActivity,
          );
        } else {
          return orElse();
        }

      case "TextActivity":
        if (textActivity != null) {
          return textActivity(
            this as Query$SentMessages$Page$activities$$TextActivity,
          );
        } else {
          return orElse();
        }

      case "ListActivity":
        if (listActivity != null) {
          return listActivity(
            this as Query$SentMessages$Page$activities$$ListActivity,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$SentMessages$Page$activities<TRes> {
  factory CopyWith$Query$SentMessages$Page$activities(
    Query$SentMessages$Page$activities instance,
    TRes Function(Query$SentMessages$Page$activities) then,
  ) = _CopyWithImpl$Query$SentMessages$Page$activities;

  factory CopyWith$Query$SentMessages$Page$activities.stub(TRes res) =
      _CopyWithStubImpl$Query$SentMessages$Page$activities;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$SentMessages$Page$activities<TRes>
    implements CopyWith$Query$SentMessages$Page$activities<TRes> {
  _CopyWithImpl$Query$SentMessages$Page$activities(this._instance, this._then);

  final Query$SentMessages$Page$activities _instance;

  final TRes Function(Query$SentMessages$Page$activities) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$SentMessages$Page$activities(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$SentMessages$Page$activities<TRes>
    implements CopyWith$Query$SentMessages$Page$activities<TRes> {
  _CopyWithStubImpl$Query$SentMessages$Page$activities(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$SentMessages$Page$activities$$MessageActivity
    implements Fragment$MessageActivity, Query$SentMessages$Page$activities {
  Query$SentMessages$Page$activities$$MessageActivity({
    required this.id,
    this.type,
    this.message,
    required this.replyCount,
    this.isPrivate,
    this.isLocked,
    this.isSubscribed,
    this.isLiked,
    required this.likeCount,
    required this.createdAt,
    this.userId,
    this.messenger,
    this.recipient,
    this.$__typename = 'MessageActivity',
  });

  factory Query$SentMessages$Page$activities$$MessageActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$message = json['message'];
    final l$replyCount = json['replyCount'];
    final l$isPrivate = json['isPrivate'];
    final l$isLocked = json['isLocked'];
    final l$isSubscribed = json['isSubscribed'];
    final l$isLiked = json['isLiked'];
    final l$likeCount = json['likeCount'];
    final l$createdAt = json['createdAt'];
    final l$userId = json['userId'];
    final l$messenger = json['messenger'];
    final l$recipient = json['recipient'];
    final l$$__typename = json['__typename'];
    return Query$SentMessages$Page$activities$$MessageActivity(
      id: (l$id as int),
      type: l$type == null
          ? null
          : fromJson$Enum$ActivityType((l$type as String)),
      message: (l$message as String?),
      replyCount: (l$replyCount as int),
      isPrivate: (l$isPrivate as bool?),
      isLocked: (l$isLocked as bool?),
      isSubscribed: (l$isSubscribed as bool?),
      isLiked: (l$isLiked as bool?),
      likeCount: (l$likeCount as int),
      createdAt: (l$createdAt as int),
      userId: (l$userId as int?),
      messenger: l$messenger == null
          ? null
          : Fragment$UserFragment.fromJson(
              (l$messenger as Map<String, dynamic>),
            ),
      recipient: l$recipient == null
          ? null
          : Fragment$UserFragment.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final int id;

  final Enum$ActivityType? type;

  final String? message;

  final int replyCount;

  final bool? isPrivate;

  final bool? isLocked;

  final bool? isSubscribed;

  final bool? isLiked;

  final int likeCount;

  final int createdAt;

  final int? userId;

  final Fragment$UserFragment? messenger;

  final Fragment$UserFragment? recipient;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$type = type;
    _resultData['type'] = l$type == null
        ? null
        : toJson$Enum$ActivityType(l$type);
    final l$message = message;
    _resultData['message'] = l$message;
    final l$replyCount = replyCount;
    _resultData['replyCount'] = l$replyCount;
    final l$isPrivate = isPrivate;
    _resultData['isPrivate'] = l$isPrivate;
    final l$isLocked = isLocked;
    _resultData['isLocked'] = l$isLocked;
    final l$isSubscribed = isSubscribed;
    _resultData['isSubscribed'] = l$isSubscribed;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$likeCount = likeCount;
    _resultData['likeCount'] = l$likeCount;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$messenger = messenger;
    _resultData['messenger'] = l$messenger?.toJson();
    final l$recipient = recipient;
    _resultData['recipient'] = l$recipient?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$type = type;
    final l$message = message;
    final l$replyCount = replyCount;
    final l$isPrivate = isPrivate;
    final l$isLocked = isLocked;
    final l$isSubscribed = isSubscribed;
    final l$isLiked = isLiked;
    final l$likeCount = likeCount;
    final l$createdAt = createdAt;
    final l$userId = userId;
    final l$messenger = messenger;
    final l$recipient = recipient;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$message,
      l$replyCount,
      l$isPrivate,
      l$isLocked,
      l$isSubscribed,
      l$isLiked,
      l$likeCount,
      l$createdAt,
      l$userId,
      l$messenger,
      l$recipient,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages$Page$activities$$MessageActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$replyCount = replyCount;
    final lOther$replyCount = other.replyCount;
    if (l$replyCount != lOther$replyCount) {
      return false;
    }
    final l$isPrivate = isPrivate;
    final lOther$isPrivate = other.isPrivate;
    if (l$isPrivate != lOther$isPrivate) {
      return false;
    }
    final l$isLocked = isLocked;
    final lOther$isLocked = other.isLocked;
    if (l$isLocked != lOther$isLocked) {
      return false;
    }
    final l$isSubscribed = isSubscribed;
    final lOther$isSubscribed = other.isSubscribed;
    if (l$isSubscribed != lOther$isSubscribed) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$likeCount = likeCount;
    final lOther$likeCount = other.likeCount;
    if (l$likeCount != lOther$likeCount) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$messenger = messenger;
    final lOther$messenger = other.messenger;
    if (l$messenger != lOther$messenger) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages$Page$activities$$MessageActivity
    on Query$SentMessages$Page$activities$$MessageActivity {
  CopyWith$Query$SentMessages$Page$activities$$MessageActivity<
    Query$SentMessages$Page$activities$$MessageActivity
  >
  get copyWith => CopyWith$Query$SentMessages$Page$activities$$MessageActivity(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$SentMessages$Page$activities$$MessageActivity<
  TRes
> {
  factory CopyWith$Query$SentMessages$Page$activities$$MessageActivity(
    Query$SentMessages$Page$activities$$MessageActivity instance,
    TRes Function(Query$SentMessages$Page$activities$$MessageActivity) then,
  ) = _CopyWithImpl$Query$SentMessages$Page$activities$$MessageActivity;

  factory CopyWith$Query$SentMessages$Page$activities$$MessageActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$SentMessages$Page$activities$$MessageActivity;

  TRes call({
    int? id,
    Enum$ActivityType? type,
    String? message,
    int? replyCount,
    bool? isPrivate,
    bool? isLocked,
    bool? isSubscribed,
    bool? isLiked,
    int? likeCount,
    int? createdAt,
    int? userId,
    Fragment$UserFragment? messenger,
    Fragment$UserFragment? recipient,
    String? $__typename,
  });
  CopyWith$Fragment$UserFragment<TRes> get messenger;
  CopyWith$Fragment$UserFragment<TRes> get recipient;
}

class _CopyWithImpl$Query$SentMessages$Page$activities$$MessageActivity<TRes>
    implements
        CopyWith$Query$SentMessages$Page$activities$$MessageActivity<TRes> {
  _CopyWithImpl$Query$SentMessages$Page$activities$$MessageActivity(
    this._instance,
    this._then,
  );

  final Query$SentMessages$Page$activities$$MessageActivity _instance;

  final TRes Function(Query$SentMessages$Page$activities$$MessageActivity)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? message = _undefined,
    Object? replyCount = _undefined,
    Object? isPrivate = _undefined,
    Object? isLocked = _undefined,
    Object? isSubscribed = _undefined,
    Object? isLiked = _undefined,
    Object? likeCount = _undefined,
    Object? createdAt = _undefined,
    Object? userId = _undefined,
    Object? messenger = _undefined,
    Object? recipient = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$SentMessages$Page$activities$$MessageActivity(
      id: id == _undefined || id == null ? _instance.id : (id as int),
      type: type == _undefined ? _instance.type : (type as Enum$ActivityType?),
      message: message == _undefined ? _instance.message : (message as String?),
      replyCount: replyCount == _undefined || replyCount == null
          ? _instance.replyCount
          : (replyCount as int),
      isPrivate: isPrivate == _undefined
          ? _instance.isPrivate
          : (isPrivate as bool?),
      isLocked: isLocked == _undefined
          ? _instance.isLocked
          : (isLocked as bool?),
      isSubscribed: isSubscribed == _undefined
          ? _instance.isSubscribed
          : (isSubscribed as bool?),
      isLiked: isLiked == _undefined ? _instance.isLiked : (isLiked as bool?),
      likeCount: likeCount == _undefined || likeCount == null
          ? _instance.likeCount
          : (likeCount as int),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as int),
      userId: userId == _undefined ? _instance.userId : (userId as int?),
      messenger: messenger == _undefined
          ? _instance.messenger
          : (messenger as Fragment$UserFragment?),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient as Fragment$UserFragment?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$UserFragment<TRes> get messenger {
    final local$messenger = _instance.messenger;
    return local$messenger == null
        ? CopyWith$Fragment$UserFragment.stub(_then(_instance))
        : CopyWith$Fragment$UserFragment(
            local$messenger,
            (e) => call(messenger: e),
          );
  }

  CopyWith$Fragment$UserFragment<TRes> get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Fragment$UserFragment.stub(_then(_instance))
        : CopyWith$Fragment$UserFragment(
            local$recipient,
            (e) => call(recipient: e),
          );
  }
}

class _CopyWithStubImpl$Query$SentMessages$Page$activities$$MessageActivity<
  TRes
>
    implements
        CopyWith$Query$SentMessages$Page$activities$$MessageActivity<TRes> {
  _CopyWithStubImpl$Query$SentMessages$Page$activities$$MessageActivity(
    this._res,
  );

  TRes _res;

  call({
    int? id,
    Enum$ActivityType? type,
    String? message,
    int? replyCount,
    bool? isPrivate,
    bool? isLocked,
    bool? isSubscribed,
    bool? isLiked,
    int? likeCount,
    int? createdAt,
    int? userId,
    Fragment$UserFragment? messenger,
    Fragment$UserFragment? recipient,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$UserFragment<TRes> get messenger =>
      CopyWith$Fragment$UserFragment.stub(_res);

  CopyWith$Fragment$UserFragment<TRes> get recipient =>
      CopyWith$Fragment$UserFragment.stub(_res);
}

class Query$SentMessages$Page$activities$$TextActivity
    implements Query$SentMessages$Page$activities {
  Query$SentMessages$Page$activities$$TextActivity({
    this.$__typename = 'TextActivity',
  });

  factory Query$SentMessages$Page$activities$$TextActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Query$SentMessages$Page$activities$$TextActivity(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages$Page$activities$$TextActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages$Page$activities$$TextActivity
    on Query$SentMessages$Page$activities$$TextActivity {
  CopyWith$Query$SentMessages$Page$activities$$TextActivity<
    Query$SentMessages$Page$activities$$TextActivity
  >
  get copyWith =>
      CopyWith$Query$SentMessages$Page$activities$$TextActivity(this, (i) => i);
}

abstract class CopyWith$Query$SentMessages$Page$activities$$TextActivity<TRes> {
  factory CopyWith$Query$SentMessages$Page$activities$$TextActivity(
    Query$SentMessages$Page$activities$$TextActivity instance,
    TRes Function(Query$SentMessages$Page$activities$$TextActivity) then,
  ) = _CopyWithImpl$Query$SentMessages$Page$activities$$TextActivity;

  factory CopyWith$Query$SentMessages$Page$activities$$TextActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$SentMessages$Page$activities$$TextActivity;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$SentMessages$Page$activities$$TextActivity<TRes>
    implements CopyWith$Query$SentMessages$Page$activities$$TextActivity<TRes> {
  _CopyWithImpl$Query$SentMessages$Page$activities$$TextActivity(
    this._instance,
    this._then,
  );

  final Query$SentMessages$Page$activities$$TextActivity _instance;

  final TRes Function(Query$SentMessages$Page$activities$$TextActivity) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$SentMessages$Page$activities$$TextActivity(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$SentMessages$Page$activities$$TextActivity<TRes>
    implements CopyWith$Query$SentMessages$Page$activities$$TextActivity<TRes> {
  _CopyWithStubImpl$Query$SentMessages$Page$activities$$TextActivity(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$SentMessages$Page$activities$$ListActivity
    implements Query$SentMessages$Page$activities {
  Query$SentMessages$Page$activities$$ListActivity({
    this.$__typename = 'ListActivity',
  });

  factory Query$SentMessages$Page$activities$$ListActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Query$SentMessages$Page$activities$$ListActivity(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$SentMessages$Page$activities$$ListActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$SentMessages$Page$activities$$ListActivity
    on Query$SentMessages$Page$activities$$ListActivity {
  CopyWith$Query$SentMessages$Page$activities$$ListActivity<
    Query$SentMessages$Page$activities$$ListActivity
  >
  get copyWith =>
      CopyWith$Query$SentMessages$Page$activities$$ListActivity(this, (i) => i);
}

abstract class CopyWith$Query$SentMessages$Page$activities$$ListActivity<TRes> {
  factory CopyWith$Query$SentMessages$Page$activities$$ListActivity(
    Query$SentMessages$Page$activities$$ListActivity instance,
    TRes Function(Query$SentMessages$Page$activities$$ListActivity) then,
  ) = _CopyWithImpl$Query$SentMessages$Page$activities$$ListActivity;

  factory CopyWith$Query$SentMessages$Page$activities$$ListActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$SentMessages$Page$activities$$ListActivity;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$SentMessages$Page$activities$$ListActivity<TRes>
    implements CopyWith$Query$SentMessages$Page$activities$$ListActivity<TRes> {
  _CopyWithImpl$Query$SentMessages$Page$activities$$ListActivity(
    this._instance,
    this._then,
  );

  final Query$SentMessages$Page$activities$$ListActivity _instance;

  final TRes Function(Query$SentMessages$Page$activities$$ListActivity) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$SentMessages$Page$activities$$ListActivity(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$SentMessages$Page$activities$$ListActivity<TRes>
    implements CopyWith$Query$SentMessages$Page$activities$$ListActivity<TRes> {
  _CopyWithStubImpl$Query$SentMessages$Page$activities$$ListActivity(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Variables$Query$ReceivedMessages {
  factory Variables$Query$ReceivedMessages({
    int? userId,
    int? page,
    int? perPage,
  }) => Variables$Query$ReceivedMessages._({
    if (userId != null) r'userId': userId,
    if (page != null) r'page': page,
    if (perPage != null) r'perPage': perPage,
  });

  Variables$Query$ReceivedMessages._(this._$data);

  factory Variables$Query$ReceivedMessages.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('userId')) {
      final l$userId = data['userId'];
      result$data['userId'] = (l$userId as int?);
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    if (data.containsKey('perPage')) {
      final l$perPage = data['perPage'];
      result$data['perPage'] = (l$perPage as int?);
    }
    return Variables$Query$ReceivedMessages._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get userId => (_$data['userId'] as int?);

  int? get page => (_$data['page'] as int?);

  int? get perPage => (_$data['perPage'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('userId')) {
      final l$userId = userId;
      result$data['userId'] = l$userId;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    if (_$data.containsKey('perPage')) {
      final l$perPage = perPage;
      result$data['perPage'] = l$perPage;
    }
    return result$data;
  }

  CopyWith$Variables$Query$ReceivedMessages<Variables$Query$ReceivedMessages>
  get copyWith => CopyWith$Variables$Query$ReceivedMessages(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$ReceivedMessages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (_$data.containsKey('userId') != other._$data.containsKey('userId')) {
      return false;
    }
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    final l$perPage = perPage;
    final lOther$perPage = other.perPage;
    if (_$data.containsKey('perPage') != other._$data.containsKey('perPage')) {
      return false;
    }
    if (l$perPage != lOther$perPage) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$userId = userId;
    final l$page = page;
    final l$perPage = perPage;
    return Object.hashAll([
      _$data.containsKey('userId') ? l$userId : const {},
      _$data.containsKey('page') ? l$page : const {},
      _$data.containsKey('perPage') ? l$perPage : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$ReceivedMessages<TRes> {
  factory CopyWith$Variables$Query$ReceivedMessages(
    Variables$Query$ReceivedMessages instance,
    TRes Function(Variables$Query$ReceivedMessages) then,
  ) = _CopyWithImpl$Variables$Query$ReceivedMessages;

  factory CopyWith$Variables$Query$ReceivedMessages.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$ReceivedMessages;

  TRes call({int? userId, int? page, int? perPage});
}

class _CopyWithImpl$Variables$Query$ReceivedMessages<TRes>
    implements CopyWith$Variables$Query$ReceivedMessages<TRes> {
  _CopyWithImpl$Variables$Query$ReceivedMessages(this._instance, this._then);

  final Variables$Query$ReceivedMessages _instance;

  final TRes Function(Variables$Query$ReceivedMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? userId = _undefined,
    Object? page = _undefined,
    Object? perPage = _undefined,
  }) => _then(
    Variables$Query$ReceivedMessages._({
      ..._instance._$data,
      if (userId != _undefined) 'userId': (userId as int?),
      if (page != _undefined) 'page': (page as int?),
      if (perPage != _undefined) 'perPage': (perPage as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$ReceivedMessages<TRes>
    implements CopyWith$Variables$Query$ReceivedMessages<TRes> {
  _CopyWithStubImpl$Variables$Query$ReceivedMessages(this._res);

  TRes _res;

  call({int? userId, int? page, int? perPage}) => _res;
}

class Query$ReceivedMessages {
  Query$ReceivedMessages({this.Page, this.$__typename = 'Query'});

  factory Query$ReceivedMessages.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$ReceivedMessages(
      Page: l$Page == null
          ? null
          : Query$ReceivedMessages$Page.fromJson(
              (l$Page as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$ReceivedMessages$Page? Page;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$Page = Page;
    _resultData['Page'] = l$Page?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$Page = Page;
    final l$$__typename = $__typename;
    return Object.hashAll([l$Page, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages || runtimeType != other.runtimeType) {
      return false;
    }
    final l$Page = Page;
    final lOther$Page = other.Page;
    if (l$Page != lOther$Page) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages on Query$ReceivedMessages {
  CopyWith$Query$ReceivedMessages<Query$ReceivedMessages> get copyWith =>
      CopyWith$Query$ReceivedMessages(this, (i) => i);
}

abstract class CopyWith$Query$ReceivedMessages<TRes> {
  factory CopyWith$Query$ReceivedMessages(
    Query$ReceivedMessages instance,
    TRes Function(Query$ReceivedMessages) then,
  ) = _CopyWithImpl$Query$ReceivedMessages;

  factory CopyWith$Query$ReceivedMessages.stub(TRes res) =
      _CopyWithStubImpl$Query$ReceivedMessages;

  TRes call({Query$ReceivedMessages$Page? Page, String? $__typename});
  CopyWith$Query$ReceivedMessages$Page<TRes> get Page;
}

class _CopyWithImpl$Query$ReceivedMessages<TRes>
    implements CopyWith$Query$ReceivedMessages<TRes> {
  _CopyWithImpl$Query$ReceivedMessages(this._instance, this._then);

  final Query$ReceivedMessages _instance;

  final TRes Function(Query$ReceivedMessages) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$ReceivedMessages(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$ReceivedMessages$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$ReceivedMessages$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$ReceivedMessages$Page.stub(_then(_instance))
        : CopyWith$Query$ReceivedMessages$Page(
            local$Page,
            (e) => call(Page: e),
          );
  }
}

class _CopyWithStubImpl$Query$ReceivedMessages<TRes>
    implements CopyWith$Query$ReceivedMessages<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages(this._res);

  TRes _res;

  call({Query$ReceivedMessages$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$ReceivedMessages$Page<TRes> get Page =>
      CopyWith$Query$ReceivedMessages$Page.stub(_res);
}

const documentNodeQueryReceivedMessages = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'ReceivedMessages'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'perPage')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'Page'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
              ArgumentNode(
                name: NameNode(value: 'perPage'),
                value: VariableNode(name: NameNode(value: 'perPage')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'PageInfo'),
                        directives: [],
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'activities'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'userId'),
                      value: VariableNode(name: NameNode(value: 'userId')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'type'),
                      value: EnumValueNode(name: NameNode(value: 'MESSAGE')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'sort'),
                      value: EnumValueNode(name: NameNode(value: 'ID_DESC')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      InlineFragmentNode(
                        typeCondition: TypeConditionNode(
                          on: NamedTypeNode(
                            name: NameNode(value: 'MessageActivity'),
                            isNonNull: false,
                          ),
                        ),
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FragmentSpreadNode(
                              name: NameNode(value: 'MessageActivity'),
                              directives: [],
                            ),
                            FieldNode(
                              name: NameNode(value: '__typename'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                          ],
                        ),
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
    fragmentDefinitionPageInfo,
    fragmentDefinitionMessageActivity,
    fragmentDefinitionUserFragment,
  ],
);

class Query$ReceivedMessages$Page {
  Query$ReceivedMessages$Page({
    this.pageInfo,
    this.activities,
    this.$__typename = 'Page',
  });

  factory Query$ReceivedMessages$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$activities = json['activities'];
    final l$$__typename = json['__typename'];
    return Query$ReceivedMessages$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      activities: (l$activities as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Query$ReceivedMessages$Page$activities.fromJson(
                    (e as Map<String, dynamic>),
                  ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PageInfo? pageInfo;

  final List<Query$ReceivedMessages$Page$activities?>? activities;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$activities = activities;
    _resultData['activities'] = l$activities?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$activities = activities;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$activities == null ? null : Object.hashAll(l$activities.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages$Page ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$activities = activities;
    final lOther$activities = other.activities;
    if (l$activities != null && lOther$activities != null) {
      if (l$activities.length != lOther$activities.length) {
        return false;
      }
      for (int i = 0; i < l$activities.length; i++) {
        final l$activities$entry = l$activities[i];
        final lOther$activities$entry = lOther$activities[i];
        if (l$activities$entry != lOther$activities$entry) {
          return false;
        }
      }
    } else if (l$activities != lOther$activities) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages$Page
    on Query$ReceivedMessages$Page {
  CopyWith$Query$ReceivedMessages$Page<Query$ReceivedMessages$Page>
  get copyWith => CopyWith$Query$ReceivedMessages$Page(this, (i) => i);
}

abstract class CopyWith$Query$ReceivedMessages$Page<TRes> {
  factory CopyWith$Query$ReceivedMessages$Page(
    Query$ReceivedMessages$Page instance,
    TRes Function(Query$ReceivedMessages$Page) then,
  ) = _CopyWithImpl$Query$ReceivedMessages$Page;

  factory CopyWith$Query$ReceivedMessages$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$ReceivedMessages$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Query$ReceivedMessages$Page$activities?>? activities,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes activities(
    Iterable<Query$ReceivedMessages$Page$activities?>? Function(
      Iterable<
        CopyWith$Query$ReceivedMessages$Page$activities<
          Query$ReceivedMessages$Page$activities
        >?
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$ReceivedMessages$Page<TRes>
    implements CopyWith$Query$ReceivedMessages$Page<TRes> {
  _CopyWithImpl$Query$ReceivedMessages$Page(this._instance, this._then);

  final Query$ReceivedMessages$Page _instance;

  final TRes Function(Query$ReceivedMessages$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? activities = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ReceivedMessages$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      activities: activities == _undefined
          ? _instance.activities
          : (activities as List<Query$ReceivedMessages$Page$activities?>?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$PageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Fragment$PageInfo.stub(_then(_instance))
        : CopyWith$Fragment$PageInfo(local$pageInfo, (e) => call(pageInfo: e));
  }

  TRes activities(
    Iterable<Query$ReceivedMessages$Page$activities?>? Function(
      Iterable<
        CopyWith$Query$ReceivedMessages$Page$activities<
          Query$ReceivedMessages$Page$activities
        >?
      >?,
    )
    _fn,
  ) => call(
    activities: _fn(
      _instance.activities?.map(
        (e) => e == null
            ? null
            : CopyWith$Query$ReceivedMessages$Page$activities(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$ReceivedMessages$Page<TRes>
    implements CopyWith$Query$ReceivedMessages$Page<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Query$ReceivedMessages$Page$activities?>? activities,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  activities(_fn) => _res;
}

class Query$ReceivedMessages$Page$activities {
  Query$ReceivedMessages$Page$activities({required this.$__typename});

  factory Query$ReceivedMessages$Page$activities.fromJson(
    Map<String, dynamic> json,
  ) {
    switch (json["__typename"] as String) {
      case "MessageActivity":
        return Query$ReceivedMessages$Page$activities$$MessageActivity.fromJson(
          json,
        );

      case "TextActivity":
        return Query$ReceivedMessages$Page$activities$$TextActivity.fromJson(
          json,
        );

      case "ListActivity":
        return Query$ReceivedMessages$Page$activities$$ListActivity.fromJson(
          json,
        );

      default:
        final l$$__typename = json['__typename'];
        return Query$ReceivedMessages$Page$activities(
          $__typename: (l$$__typename as String),
        );
    }
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages$Page$activities ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages$Page$activities
    on Query$ReceivedMessages$Page$activities {
  CopyWith$Query$ReceivedMessages$Page$activities<
    Query$ReceivedMessages$Page$activities
  >
  get copyWith =>
      CopyWith$Query$ReceivedMessages$Page$activities(this, (i) => i);

  _T when<_T>({
    required _T Function(
      Query$ReceivedMessages$Page$activities$$MessageActivity,
    )
    messageActivity,
    required _T Function(Query$ReceivedMessages$Page$activities$$TextActivity)
    textActivity,
    required _T Function(Query$ReceivedMessages$Page$activities$$ListActivity)
    listActivity,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MessageActivity":
        return messageActivity(
          this as Query$ReceivedMessages$Page$activities$$MessageActivity,
        );

      case "TextActivity":
        return textActivity(
          this as Query$ReceivedMessages$Page$activities$$TextActivity,
        );

      case "ListActivity":
        return listActivity(
          this as Query$ReceivedMessages$Page$activities$$ListActivity,
        );

      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(Query$ReceivedMessages$Page$activities$$MessageActivity)?
    messageActivity,
    _T Function(Query$ReceivedMessages$Page$activities$$TextActivity)?
    textActivity,
    _T Function(Query$ReceivedMessages$Page$activities$$ListActivity)?
    listActivity,
    required _T Function() orElse,
  }) {
    switch ($__typename) {
      case "MessageActivity":
        if (messageActivity != null) {
          return messageActivity(
            this as Query$ReceivedMessages$Page$activities$$MessageActivity,
          );
        } else {
          return orElse();
        }

      case "TextActivity":
        if (textActivity != null) {
          return textActivity(
            this as Query$ReceivedMessages$Page$activities$$TextActivity,
          );
        } else {
          return orElse();
        }

      case "ListActivity":
        if (listActivity != null) {
          return listActivity(
            this as Query$ReceivedMessages$Page$activities$$ListActivity,
          );
        } else {
          return orElse();
        }

      default:
        return orElse();
    }
  }
}

abstract class CopyWith$Query$ReceivedMessages$Page$activities<TRes> {
  factory CopyWith$Query$ReceivedMessages$Page$activities(
    Query$ReceivedMessages$Page$activities instance,
    TRes Function(Query$ReceivedMessages$Page$activities) then,
  ) = _CopyWithImpl$Query$ReceivedMessages$Page$activities;

  factory CopyWith$Query$ReceivedMessages$Page$activities.stub(TRes res) =
      _CopyWithStubImpl$Query$ReceivedMessages$Page$activities;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$ReceivedMessages$Page$activities<TRes>
    implements CopyWith$Query$ReceivedMessages$Page$activities<TRes> {
  _CopyWithImpl$Query$ReceivedMessages$Page$activities(
    this._instance,
    this._then,
  );

  final Query$ReceivedMessages$Page$activities _instance;

  final TRes Function(Query$ReceivedMessages$Page$activities) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$ReceivedMessages$Page$activities(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ReceivedMessages$Page$activities<TRes>
    implements CopyWith$Query$ReceivedMessages$Page$activities<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages$Page$activities(this._res);

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$ReceivedMessages$Page$activities$$MessageActivity
    implements
        Fragment$MessageActivity,
        Query$ReceivedMessages$Page$activities {
  Query$ReceivedMessages$Page$activities$$MessageActivity({
    required this.id,
    this.type,
    this.message,
    required this.replyCount,
    this.isPrivate,
    this.isLocked,
    this.isSubscribed,
    this.isLiked,
    required this.likeCount,
    required this.createdAt,
    this.userId,
    this.messenger,
    this.recipient,
    this.$__typename = 'MessageActivity',
  });

  factory Query$ReceivedMessages$Page$activities$$MessageActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$message = json['message'];
    final l$replyCount = json['replyCount'];
    final l$isPrivate = json['isPrivate'];
    final l$isLocked = json['isLocked'];
    final l$isSubscribed = json['isSubscribed'];
    final l$isLiked = json['isLiked'];
    final l$likeCount = json['likeCount'];
    final l$createdAt = json['createdAt'];
    final l$userId = json['userId'];
    final l$messenger = json['messenger'];
    final l$recipient = json['recipient'];
    final l$$__typename = json['__typename'];
    return Query$ReceivedMessages$Page$activities$$MessageActivity(
      id: (l$id as int),
      type: l$type == null
          ? null
          : fromJson$Enum$ActivityType((l$type as String)),
      message: (l$message as String?),
      replyCount: (l$replyCount as int),
      isPrivate: (l$isPrivate as bool?),
      isLocked: (l$isLocked as bool?),
      isSubscribed: (l$isSubscribed as bool?),
      isLiked: (l$isLiked as bool?),
      likeCount: (l$likeCount as int),
      createdAt: (l$createdAt as int),
      userId: (l$userId as int?),
      messenger: l$messenger == null
          ? null
          : Fragment$UserFragment.fromJson(
              (l$messenger as Map<String, dynamic>),
            ),
      recipient: l$recipient == null
          ? null
          : Fragment$UserFragment.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final int id;

  final Enum$ActivityType? type;

  final String? message;

  final int replyCount;

  final bool? isPrivate;

  final bool? isLocked;

  final bool? isSubscribed;

  final bool? isLiked;

  final int likeCount;

  final int createdAt;

  final int? userId;

  final Fragment$UserFragment? messenger;

  final Fragment$UserFragment? recipient;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$type = type;
    _resultData['type'] = l$type == null
        ? null
        : toJson$Enum$ActivityType(l$type);
    final l$message = message;
    _resultData['message'] = l$message;
    final l$replyCount = replyCount;
    _resultData['replyCount'] = l$replyCount;
    final l$isPrivate = isPrivate;
    _resultData['isPrivate'] = l$isPrivate;
    final l$isLocked = isLocked;
    _resultData['isLocked'] = l$isLocked;
    final l$isSubscribed = isSubscribed;
    _resultData['isSubscribed'] = l$isSubscribed;
    final l$isLiked = isLiked;
    _resultData['isLiked'] = l$isLiked;
    final l$likeCount = likeCount;
    _resultData['likeCount'] = l$likeCount;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$userId = userId;
    _resultData['userId'] = l$userId;
    final l$messenger = messenger;
    _resultData['messenger'] = l$messenger?.toJson();
    final l$recipient = recipient;
    _resultData['recipient'] = l$recipient?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$type = type;
    final l$message = message;
    final l$replyCount = replyCount;
    final l$isPrivate = isPrivate;
    final l$isLocked = isLocked;
    final l$isSubscribed = isSubscribed;
    final l$isLiked = isLiked;
    final l$likeCount = likeCount;
    final l$createdAt = createdAt;
    final l$userId = userId;
    final l$messenger = messenger;
    final l$recipient = recipient;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$message,
      l$replyCount,
      l$isPrivate,
      l$isLocked,
      l$isSubscribed,
      l$isLiked,
      l$likeCount,
      l$createdAt,
      l$userId,
      l$messenger,
      l$recipient,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages$Page$activities$$MessageActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$replyCount = replyCount;
    final lOther$replyCount = other.replyCount;
    if (l$replyCount != lOther$replyCount) {
      return false;
    }
    final l$isPrivate = isPrivate;
    final lOther$isPrivate = other.isPrivate;
    if (l$isPrivate != lOther$isPrivate) {
      return false;
    }
    final l$isLocked = isLocked;
    final lOther$isLocked = other.isLocked;
    if (l$isLocked != lOther$isLocked) {
      return false;
    }
    final l$isSubscribed = isSubscribed;
    final lOther$isSubscribed = other.isSubscribed;
    if (l$isSubscribed != lOther$isSubscribed) {
      return false;
    }
    final l$isLiked = isLiked;
    final lOther$isLiked = other.isLiked;
    if (l$isLiked != lOther$isLiked) {
      return false;
    }
    final l$likeCount = likeCount;
    final lOther$likeCount = other.likeCount;
    if (l$likeCount != lOther$likeCount) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$messenger = messenger;
    final lOther$messenger = other.messenger;
    if (l$messenger != lOther$messenger) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages$Page$activities$$MessageActivity
    on Query$ReceivedMessages$Page$activities$$MessageActivity {
  CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity<
    Query$ReceivedMessages$Page$activities$$MessageActivity
  >
  get copyWith =>
      CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity<
  TRes
> {
  factory CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity(
    Query$ReceivedMessages$Page$activities$$MessageActivity instance,
    TRes Function(Query$ReceivedMessages$Page$activities$$MessageActivity) then,
  ) = _CopyWithImpl$Query$ReceivedMessages$Page$activities$$MessageActivity;

  factory CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$MessageActivity;

  TRes call({
    int? id,
    Enum$ActivityType? type,
    String? message,
    int? replyCount,
    bool? isPrivate,
    bool? isLocked,
    bool? isSubscribed,
    bool? isLiked,
    int? likeCount,
    int? createdAt,
    int? userId,
    Fragment$UserFragment? messenger,
    Fragment$UserFragment? recipient,
    String? $__typename,
  });
  CopyWith$Fragment$UserFragment<TRes> get messenger;
  CopyWith$Fragment$UserFragment<TRes> get recipient;
}

class _CopyWithImpl$Query$ReceivedMessages$Page$activities$$MessageActivity<
  TRes
>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity<TRes> {
  _CopyWithImpl$Query$ReceivedMessages$Page$activities$$MessageActivity(
    this._instance,
    this._then,
  );

  final Query$ReceivedMessages$Page$activities$$MessageActivity _instance;

  final TRes Function(Query$ReceivedMessages$Page$activities$$MessageActivity)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? message = _undefined,
    Object? replyCount = _undefined,
    Object? isPrivate = _undefined,
    Object? isLocked = _undefined,
    Object? isSubscribed = _undefined,
    Object? isLiked = _undefined,
    Object? likeCount = _undefined,
    Object? createdAt = _undefined,
    Object? userId = _undefined,
    Object? messenger = _undefined,
    Object? recipient = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$ReceivedMessages$Page$activities$$MessageActivity(
      id: id == _undefined || id == null ? _instance.id : (id as int),
      type: type == _undefined ? _instance.type : (type as Enum$ActivityType?),
      message: message == _undefined ? _instance.message : (message as String?),
      replyCount: replyCount == _undefined || replyCount == null
          ? _instance.replyCount
          : (replyCount as int),
      isPrivate: isPrivate == _undefined
          ? _instance.isPrivate
          : (isPrivate as bool?),
      isLocked: isLocked == _undefined
          ? _instance.isLocked
          : (isLocked as bool?),
      isSubscribed: isSubscribed == _undefined
          ? _instance.isSubscribed
          : (isSubscribed as bool?),
      isLiked: isLiked == _undefined ? _instance.isLiked : (isLiked as bool?),
      likeCount: likeCount == _undefined || likeCount == null
          ? _instance.likeCount
          : (likeCount as int),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as int),
      userId: userId == _undefined ? _instance.userId : (userId as int?),
      messenger: messenger == _undefined
          ? _instance.messenger
          : (messenger as Fragment$UserFragment?),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient as Fragment$UserFragment?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Fragment$UserFragment<TRes> get messenger {
    final local$messenger = _instance.messenger;
    return local$messenger == null
        ? CopyWith$Fragment$UserFragment.stub(_then(_instance))
        : CopyWith$Fragment$UserFragment(
            local$messenger,
            (e) => call(messenger: e),
          );
  }

  CopyWith$Fragment$UserFragment<TRes> get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Fragment$UserFragment.stub(_then(_instance))
        : CopyWith$Fragment$UserFragment(
            local$recipient,
            (e) => call(recipient: e),
          );
  }
}

class _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$MessageActivity<
  TRes
>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$MessageActivity<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$MessageActivity(
    this._res,
  );

  TRes _res;

  call({
    int? id,
    Enum$ActivityType? type,
    String? message,
    int? replyCount,
    bool? isPrivate,
    bool? isLocked,
    bool? isSubscribed,
    bool? isLiked,
    int? likeCount,
    int? createdAt,
    int? userId,
    Fragment$UserFragment? messenger,
    Fragment$UserFragment? recipient,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$UserFragment<TRes> get messenger =>
      CopyWith$Fragment$UserFragment.stub(_res);

  CopyWith$Fragment$UserFragment<TRes> get recipient =>
      CopyWith$Fragment$UserFragment.stub(_res);
}

class Query$ReceivedMessages$Page$activities$$TextActivity
    implements Query$ReceivedMessages$Page$activities {
  Query$ReceivedMessages$Page$activities$$TextActivity({
    this.$__typename = 'TextActivity',
  });

  factory Query$ReceivedMessages$Page$activities$$TextActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Query$ReceivedMessages$Page$activities$$TextActivity(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages$Page$activities$$TextActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages$Page$activities$$TextActivity
    on Query$ReceivedMessages$Page$activities$$TextActivity {
  CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity<
    Query$ReceivedMessages$Page$activities$$TextActivity
  >
  get copyWith => CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity<
  TRes
> {
  factory CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity(
    Query$ReceivedMessages$Page$activities$$TextActivity instance,
    TRes Function(Query$ReceivedMessages$Page$activities$$TextActivity) then,
  ) = _CopyWithImpl$Query$ReceivedMessages$Page$activities$$TextActivity;

  factory CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$TextActivity;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$ReceivedMessages$Page$activities$$TextActivity<TRes>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity<TRes> {
  _CopyWithImpl$Query$ReceivedMessages$Page$activities$$TextActivity(
    this._instance,
    this._then,
  );

  final Query$ReceivedMessages$Page$activities$$TextActivity _instance;

  final TRes Function(Query$ReceivedMessages$Page$activities$$TextActivity)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$ReceivedMessages$Page$activities$$TextActivity(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$TextActivity<
  TRes
>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$TextActivity<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$TextActivity(
    this._res,
  );

  TRes _res;

  call({String? $__typename}) => _res;
}

class Query$ReceivedMessages$Page$activities$$ListActivity
    implements Query$ReceivedMessages$Page$activities {
  Query$ReceivedMessages$Page$activities$$ListActivity({
    this.$__typename = 'ListActivity',
  });

  factory Query$ReceivedMessages$Page$activities$$ListActivity.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$$__typename = json['__typename'];
    return Query$ReceivedMessages$Page$activities$$ListActivity(
      $__typename: (l$$__typename as String),
    );
  }

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$$__typename = $__typename;
    return Object.hashAll([l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$ReceivedMessages$Page$activities$$ListActivity ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$ReceivedMessages$Page$activities$$ListActivity
    on Query$ReceivedMessages$Page$activities$$ListActivity {
  CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity<
    Query$ReceivedMessages$Page$activities$$ListActivity
  >
  get copyWith => CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity<
  TRes
> {
  factory CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity(
    Query$ReceivedMessages$Page$activities$$ListActivity instance,
    TRes Function(Query$ReceivedMessages$Page$activities$$ListActivity) then,
  ) = _CopyWithImpl$Query$ReceivedMessages$Page$activities$$ListActivity;

  factory CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$ListActivity;

  TRes call({String? $__typename});
}

class _CopyWithImpl$Query$ReceivedMessages$Page$activities$$ListActivity<TRes>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity<TRes> {
  _CopyWithImpl$Query$ReceivedMessages$Page$activities$$ListActivity(
    this._instance,
    this._then,
  );

  final Query$ReceivedMessages$Page$activities$$ListActivity _instance;

  final TRes Function(Query$ReceivedMessages$Page$activities$$ListActivity)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? $__typename = _undefined}) => _then(
    Query$ReceivedMessages$Page$activities$$ListActivity(
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$ListActivity<
  TRes
>
    implements
        CopyWith$Query$ReceivedMessages$Page$activities$$ListActivity<TRes> {
  _CopyWithStubImpl$Query$ReceivedMessages$Page$activities$$ListActivity(
    this._res,
  );

  TRes _res;

  call({String? $__typename}) => _res;
}
