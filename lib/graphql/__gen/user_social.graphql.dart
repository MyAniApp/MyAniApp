import 'fragments/page_info.graphql.dart';
import 'fragments/user.graphql.dart';

import 'package:gql/ast.dart';

class Variables$Query$UserFollowers {
  factory Variables$Query$UserFollowers({required int id, int? page}) =>
      Variables$Query$UserFollowers._({
        r'id': id,
        if (page != null) r'page': page,
      });

  Variables$Query$UserFollowers._(this._$data);

  factory Variables$Query$UserFollowers.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as int);
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$UserFollowers._(result$data);
  }

  Map<String, dynamic> _$data;

  int get id => (_$data['id'] as int);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$UserFollowers<Variables$Query$UserFollowers>
  get copyWith => CopyWith$Variables$Query$UserFollowers(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$UserFollowers ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$page = page;
    return Object.hashAll([
      l$id,
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$UserFollowers<TRes> {
  factory CopyWith$Variables$Query$UserFollowers(
    Variables$Query$UserFollowers instance,
    TRes Function(Variables$Query$UserFollowers) then,
  ) = _CopyWithImpl$Variables$Query$UserFollowers;

  factory CopyWith$Variables$Query$UserFollowers.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$UserFollowers;

  TRes call({int? id, int? page});
}

class _CopyWithImpl$Variables$Query$UserFollowers<TRes>
    implements CopyWith$Variables$Query$UserFollowers<TRes> {
  _CopyWithImpl$Variables$Query$UserFollowers(this._instance, this._then);

  final Variables$Query$UserFollowers _instance;

  final TRes Function(Variables$Query$UserFollowers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? page = _undefined}) => _then(
    Variables$Query$UserFollowers._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as int),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$UserFollowers<TRes>
    implements CopyWith$Variables$Query$UserFollowers<TRes> {
  _CopyWithStubImpl$Variables$Query$UserFollowers(this._res);

  TRes _res;

  call({int? id, int? page}) => _res;
}

class Query$UserFollowers {
  Query$UserFollowers({this.Page, this.$__typename = 'Query'});

  factory Query$UserFollowers.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$UserFollowers(
      Page: l$Page == null
          ? null
          : Query$UserFollowers$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$UserFollowers$Page? Page;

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
    if (other is! Query$UserFollowers || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$UserFollowers on Query$UserFollowers {
  CopyWith$Query$UserFollowers<Query$UserFollowers> get copyWith =>
      CopyWith$Query$UserFollowers(this, (i) => i);
}

abstract class CopyWith$Query$UserFollowers<TRes> {
  factory CopyWith$Query$UserFollowers(
    Query$UserFollowers instance,
    TRes Function(Query$UserFollowers) then,
  ) = _CopyWithImpl$Query$UserFollowers;

  factory CopyWith$Query$UserFollowers.stub(TRes res) =
      _CopyWithStubImpl$Query$UserFollowers;

  TRes call({Query$UserFollowers$Page? Page, String? $__typename});
  CopyWith$Query$UserFollowers$Page<TRes> get Page;
}

class _CopyWithImpl$Query$UserFollowers<TRes>
    implements CopyWith$Query$UserFollowers<TRes> {
  _CopyWithImpl$Query$UserFollowers(this._instance, this._then);

  final Query$UserFollowers _instance;

  final TRes Function(Query$UserFollowers) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$UserFollowers(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$UserFollowers$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$UserFollowers$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$UserFollowers$Page.stub(_then(_instance))
        : CopyWith$Query$UserFollowers$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$UserFollowers<TRes>
    implements CopyWith$Query$UserFollowers<TRes> {
  _CopyWithStubImpl$Query$UserFollowers(this._res);

  TRes _res;

  call({Query$UserFollowers$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$UserFollowers$Page<TRes> get Page =>
      CopyWith$Query$UserFollowers$Page.stub(_res);
}

const documentNodeQueryUserFollowers = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'UserFollowers'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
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
                  name: NameNode(value: 'followers'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'userId'),
                      value: VariableNode(name: NameNode(value: 'id')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'sort'),
                      value: EnumValueNode(name: NameNode(value: 'USERNAME')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'UserFragment'),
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
    fragmentDefinitionPageInfo,
    fragmentDefinitionUserFragment,
  ],
);

class Query$UserFollowers$Page {
  Query$UserFollowers$Page({
    this.pageInfo,
    this.followers,
    this.$__typename = 'Page',
  });

  factory Query$UserFollowers$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$followers = json['followers'];
    final l$$__typename = json['__typename'];
    return Query$UserFollowers$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      followers: (l$followers as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Fragment$UserFragment.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PageInfo? pageInfo;

  final List<Fragment$UserFragment?>? followers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$followers = followers;
    _resultData['followers'] = l$followers?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$followers = followers;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$followers == null ? null : Object.hashAll(l$followers.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$UserFollowers$Page ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$followers = followers;
    final lOther$followers = other.followers;
    if (l$followers != null && lOther$followers != null) {
      if (l$followers.length != lOther$followers.length) {
        return false;
      }
      for (int i = 0; i < l$followers.length; i++) {
        final l$followers$entry = l$followers[i];
        final lOther$followers$entry = lOther$followers[i];
        if (l$followers$entry != lOther$followers$entry) {
          return false;
        }
      }
    } else if (l$followers != lOther$followers) {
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

extension UtilityExtension$Query$UserFollowers$Page
    on Query$UserFollowers$Page {
  CopyWith$Query$UserFollowers$Page<Query$UserFollowers$Page> get copyWith =>
      CopyWith$Query$UserFollowers$Page(this, (i) => i);
}

abstract class CopyWith$Query$UserFollowers$Page<TRes> {
  factory CopyWith$Query$UserFollowers$Page(
    Query$UserFollowers$Page instance,
    TRes Function(Query$UserFollowers$Page) then,
  ) = _CopyWithImpl$Query$UserFollowers$Page;

  factory CopyWith$Query$UserFollowers$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$UserFollowers$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? followers,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes followers(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$UserFollowers$Page<TRes>
    implements CopyWith$Query$UserFollowers$Page<TRes> {
  _CopyWithImpl$Query$UserFollowers$Page(this._instance, this._then);

  final Query$UserFollowers$Page _instance;

  final TRes Function(Query$UserFollowers$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? followers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$UserFollowers$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      followers: followers == _undefined
          ? _instance.followers
          : (followers as List<Fragment$UserFragment?>?),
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

  TRes followers(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  ) => call(
    followers: _fn(
      _instance.followers?.map(
        (e) => e == null ? null : CopyWith$Fragment$UserFragment(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$UserFollowers$Page<TRes>
    implements CopyWith$Query$UserFollowers$Page<TRes> {
  _CopyWithStubImpl$Query$UserFollowers$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? followers,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  followers(_fn) => _res;
}

class Variables$Query$UserFollowing {
  factory Variables$Query$UserFollowing({required int id, int? page}) =>
      Variables$Query$UserFollowing._({
        r'id': id,
        if (page != null) r'page': page,
      });

  Variables$Query$UserFollowing._(this._$data);

  factory Variables$Query$UserFollowing.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as int);
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$UserFollowing._(result$data);
  }

  Map<String, dynamic> _$data;

  int get id => (_$data['id'] as int);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$UserFollowing<Variables$Query$UserFollowing>
  get copyWith => CopyWith$Variables$Query$UserFollowing(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$UserFollowing ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$page = page;
    return Object.hashAll([
      l$id,
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$UserFollowing<TRes> {
  factory CopyWith$Variables$Query$UserFollowing(
    Variables$Query$UserFollowing instance,
    TRes Function(Variables$Query$UserFollowing) then,
  ) = _CopyWithImpl$Variables$Query$UserFollowing;

  factory CopyWith$Variables$Query$UserFollowing.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$UserFollowing;

  TRes call({int? id, int? page});
}

class _CopyWithImpl$Variables$Query$UserFollowing<TRes>
    implements CopyWith$Variables$Query$UserFollowing<TRes> {
  _CopyWithImpl$Variables$Query$UserFollowing(this._instance, this._then);

  final Variables$Query$UserFollowing _instance;

  final TRes Function(Variables$Query$UserFollowing) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? page = _undefined}) => _then(
    Variables$Query$UserFollowing._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as int),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$UserFollowing<TRes>
    implements CopyWith$Variables$Query$UserFollowing<TRes> {
  _CopyWithStubImpl$Variables$Query$UserFollowing(this._res);

  TRes _res;

  call({int? id, int? page}) => _res;
}

class Query$UserFollowing {
  Query$UserFollowing({this.Page, this.$__typename = 'Query'});

  factory Query$UserFollowing.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$UserFollowing(
      Page: l$Page == null
          ? null
          : Query$UserFollowing$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$UserFollowing$Page? Page;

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
    if (other is! Query$UserFollowing || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$UserFollowing on Query$UserFollowing {
  CopyWith$Query$UserFollowing<Query$UserFollowing> get copyWith =>
      CopyWith$Query$UserFollowing(this, (i) => i);
}

abstract class CopyWith$Query$UserFollowing<TRes> {
  factory CopyWith$Query$UserFollowing(
    Query$UserFollowing instance,
    TRes Function(Query$UserFollowing) then,
  ) = _CopyWithImpl$Query$UserFollowing;

  factory CopyWith$Query$UserFollowing.stub(TRes res) =
      _CopyWithStubImpl$Query$UserFollowing;

  TRes call({Query$UserFollowing$Page? Page, String? $__typename});
  CopyWith$Query$UserFollowing$Page<TRes> get Page;
}

class _CopyWithImpl$Query$UserFollowing<TRes>
    implements CopyWith$Query$UserFollowing<TRes> {
  _CopyWithImpl$Query$UserFollowing(this._instance, this._then);

  final Query$UserFollowing _instance;

  final TRes Function(Query$UserFollowing) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$UserFollowing(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$UserFollowing$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$UserFollowing$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$UserFollowing$Page.stub(_then(_instance))
        : CopyWith$Query$UserFollowing$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$UserFollowing<TRes>
    implements CopyWith$Query$UserFollowing<TRes> {
  _CopyWithStubImpl$Query$UserFollowing(this._res);

  TRes _res;

  call({Query$UserFollowing$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$UserFollowing$Page<TRes> get Page =>
      CopyWith$Query$UserFollowing$Page.stub(_res);
}

const documentNodeQueryUserFollowing = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'UserFollowing'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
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
                value: IntValueNode(value: '25'),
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
                  name: NameNode(value: 'following'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'userId'),
                      value: VariableNode(name: NameNode(value: 'id')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'sort'),
                      value: EnumValueNode(name: NameNode(value: 'USERNAME')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'UserFragment'),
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
    fragmentDefinitionPageInfo,
    fragmentDefinitionUserFragment,
  ],
);

class Query$UserFollowing$Page {
  Query$UserFollowing$Page({
    this.pageInfo,
    this.following,
    this.$__typename = 'Page',
  });

  factory Query$UserFollowing$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$following = json['following'];
    final l$$__typename = json['__typename'];
    return Query$UserFollowing$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      following: (l$following as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Fragment$UserFragment.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PageInfo? pageInfo;

  final List<Fragment$UserFragment?>? following;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$following = following;
    _resultData['following'] = l$following?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$following = following;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$following == null ? null : Object.hashAll(l$following.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$UserFollowing$Page ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$following = following;
    final lOther$following = other.following;
    if (l$following != null && lOther$following != null) {
      if (l$following.length != lOther$following.length) {
        return false;
      }
      for (int i = 0; i < l$following.length; i++) {
        final l$following$entry = l$following[i];
        final lOther$following$entry = lOther$following[i];
        if (l$following$entry != lOther$following$entry) {
          return false;
        }
      }
    } else if (l$following != lOther$following) {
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

extension UtilityExtension$Query$UserFollowing$Page
    on Query$UserFollowing$Page {
  CopyWith$Query$UserFollowing$Page<Query$UserFollowing$Page> get copyWith =>
      CopyWith$Query$UserFollowing$Page(this, (i) => i);
}

abstract class CopyWith$Query$UserFollowing$Page<TRes> {
  factory CopyWith$Query$UserFollowing$Page(
    Query$UserFollowing$Page instance,
    TRes Function(Query$UserFollowing$Page) then,
  ) = _CopyWithImpl$Query$UserFollowing$Page;

  factory CopyWith$Query$UserFollowing$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$UserFollowing$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? following,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes following(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$UserFollowing$Page<TRes>
    implements CopyWith$Query$UserFollowing$Page<TRes> {
  _CopyWithImpl$Query$UserFollowing$Page(this._instance, this._then);

  final Query$UserFollowing$Page _instance;

  final TRes Function(Query$UserFollowing$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? following = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$UserFollowing$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      following: following == _undefined
          ? _instance.following
          : (following as List<Fragment$UserFragment?>?),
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

  TRes following(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  ) => call(
    following: _fn(
      _instance.following?.map(
        (e) => e == null ? null : CopyWith$Fragment$UserFragment(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$UserFollowing$Page<TRes>
    implements CopyWith$Query$UserFollowing$Page<TRes> {
  _CopyWithStubImpl$Query$UserFollowing$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? following,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  following(_fn) => _res;
}

class Variables$Query$UserMutuals {
  factory Variables$Query$UserMutuals({required int id, int? page}) =>
      Variables$Query$UserMutuals._({
        r'id': id,
        if (page != null) r'page': page,
      });

  Variables$Query$UserMutuals._(this._$data);

  factory Variables$Query$UserMutuals.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as int);
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$UserMutuals._(result$data);
  }

  Map<String, dynamic> _$data;

  int get id => (_$data['id'] as int);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$UserMutuals<Variables$Query$UserMutuals>
  get copyWith => CopyWith$Variables$Query$UserMutuals(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$UserMutuals ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$page = page;
    return Object.hashAll([
      l$id,
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$UserMutuals<TRes> {
  factory CopyWith$Variables$Query$UserMutuals(
    Variables$Query$UserMutuals instance,
    TRes Function(Variables$Query$UserMutuals) then,
  ) = _CopyWithImpl$Variables$Query$UserMutuals;

  factory CopyWith$Variables$Query$UserMutuals.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$UserMutuals;

  TRes call({int? id, int? page});
}

class _CopyWithImpl$Variables$Query$UserMutuals<TRes>
    implements CopyWith$Variables$Query$UserMutuals<TRes> {
  _CopyWithImpl$Variables$Query$UserMutuals(this._instance, this._then);

  final Variables$Query$UserMutuals _instance;

  final TRes Function(Variables$Query$UserMutuals) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? page = _undefined}) => _then(
    Variables$Query$UserMutuals._({
      ..._instance._$data,
      if (id != _undefined && id != null) 'id': (id as int),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$UserMutuals<TRes>
    implements CopyWith$Variables$Query$UserMutuals<TRes> {
  _CopyWithStubImpl$Variables$Query$UserMutuals(this._res);

  TRes _res;

  call({int? id, int? page}) => _res;
}

class Query$UserMutuals {
  Query$UserMutuals({this.Page, this.$__typename = 'Query'});

  factory Query$UserMutuals.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$UserMutuals(
      Page: l$Page == null
          ? null
          : Query$UserMutuals$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$UserMutuals$Page? Page;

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
    if (other is! Query$UserMutuals || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$UserMutuals on Query$UserMutuals {
  CopyWith$Query$UserMutuals<Query$UserMutuals> get copyWith =>
      CopyWith$Query$UserMutuals(this, (i) => i);
}

abstract class CopyWith$Query$UserMutuals<TRes> {
  factory CopyWith$Query$UserMutuals(
    Query$UserMutuals instance,
    TRes Function(Query$UserMutuals) then,
  ) = _CopyWithImpl$Query$UserMutuals;

  factory CopyWith$Query$UserMutuals.stub(TRes res) =
      _CopyWithStubImpl$Query$UserMutuals;

  TRes call({Query$UserMutuals$Page? Page, String? $__typename});
  CopyWith$Query$UserMutuals$Page<TRes> get Page;
}

class _CopyWithImpl$Query$UserMutuals<TRes>
    implements CopyWith$Query$UserMutuals<TRes> {
  _CopyWithImpl$Query$UserMutuals(this._instance, this._then);

  final Query$UserMutuals _instance;

  final TRes Function(Query$UserMutuals) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$UserMutuals(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$UserMutuals$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$UserMutuals$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$UserMutuals$Page.stub(_then(_instance))
        : CopyWith$Query$UserMutuals$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$UserMutuals<TRes>
    implements CopyWith$Query$UserMutuals<TRes> {
  _CopyWithStubImpl$Query$UserMutuals(this._res);

  TRes _res;

  call({Query$UserMutuals$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$UserMutuals$Page<TRes> get Page =>
      CopyWith$Query$UserMutuals$Page.stub(_res);
}

const documentNodeQueryUserMutuals = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'UserMutuals'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'id')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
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
                  name: NameNode(value: 'mutualFollowers'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'userId'),
                      value: VariableNode(name: NameNode(value: 'id')),
                    ),
                    ArgumentNode(
                      name: NameNode(value: 'sort'),
                      value: EnumValueNode(name: NameNode(value: 'USERNAME')),
                    ),
                  ],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FragmentSpreadNode(
                        name: NameNode(value: 'UserFragment'),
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
    fragmentDefinitionPageInfo,
    fragmentDefinitionUserFragment,
  ],
);

class Query$UserMutuals$Page {
  Query$UserMutuals$Page({
    this.pageInfo,
    this.mutualFollowers,
    this.$__typename = 'Page',
  });

  factory Query$UserMutuals$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$mutualFollowers = json['mutualFollowers'];
    final l$$__typename = json['__typename'];
    return Query$UserMutuals$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      mutualFollowers: (l$mutualFollowers as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : Fragment$UserFragment.fromJson((e as Map<String, dynamic>)),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final Fragment$PageInfo? pageInfo;

  final List<Fragment$UserFragment?>? mutualFollowers;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$mutualFollowers = mutualFollowers;
    _resultData['mutualFollowers'] = l$mutualFollowers
        ?.map((e) => e?.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$mutualFollowers = mutualFollowers;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$mutualFollowers == null
          ? null
          : Object.hashAll(l$mutualFollowers.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$UserMutuals$Page || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$mutualFollowers = mutualFollowers;
    final lOther$mutualFollowers = other.mutualFollowers;
    if (l$mutualFollowers != null && lOther$mutualFollowers != null) {
      if (l$mutualFollowers.length != lOther$mutualFollowers.length) {
        return false;
      }
      for (int i = 0; i < l$mutualFollowers.length; i++) {
        final l$mutualFollowers$entry = l$mutualFollowers[i];
        final lOther$mutualFollowers$entry = lOther$mutualFollowers[i];
        if (l$mutualFollowers$entry != lOther$mutualFollowers$entry) {
          return false;
        }
      }
    } else if (l$mutualFollowers != lOther$mutualFollowers) {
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

extension UtilityExtension$Query$UserMutuals$Page on Query$UserMutuals$Page {
  CopyWith$Query$UserMutuals$Page<Query$UserMutuals$Page> get copyWith =>
      CopyWith$Query$UserMutuals$Page(this, (i) => i);
}

abstract class CopyWith$Query$UserMutuals$Page<TRes> {
  factory CopyWith$Query$UserMutuals$Page(
    Query$UserMutuals$Page instance,
    TRes Function(Query$UserMutuals$Page) then,
  ) = _CopyWithImpl$Query$UserMutuals$Page;

  factory CopyWith$Query$UserMutuals$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$UserMutuals$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? mutualFollowers,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes mutualFollowers(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$UserMutuals$Page<TRes>
    implements CopyWith$Query$UserMutuals$Page<TRes> {
  _CopyWithImpl$Query$UserMutuals$Page(this._instance, this._then);

  final Query$UserMutuals$Page _instance;

  final TRes Function(Query$UserMutuals$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? mutualFollowers = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$UserMutuals$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      mutualFollowers: mutualFollowers == _undefined
          ? _instance.mutualFollowers
          : (mutualFollowers as List<Fragment$UserFragment?>?),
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

  TRes mutualFollowers(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  ) => call(
    mutualFollowers: _fn(
      _instance.mutualFollowers?.map(
        (e) => e == null ? null : CopyWith$Fragment$UserFragment(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$UserMutuals$Page<TRes>
    implements CopyWith$Query$UserMutuals$Page<TRes> {
  _CopyWithStubImpl$Query$UserMutuals$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? mutualFollowers,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  mutualFollowers(_fn) => _res;
}
