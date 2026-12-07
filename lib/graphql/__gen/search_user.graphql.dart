import 'fragments/page_info.graphql.dart';
import 'fragments/user.graphql.dart';

import 'package:gql/ast.dart';

class Variables$Query$UserSearch {
  factory Variables$Query$UserSearch({int? page, String? search}) =>
      Variables$Query$UserSearch._({
        if (page != null) r'page': page,
        if (search != null) r'search': search,
      });

  Variables$Query$UserSearch._(this._$data);

  factory Variables$Query$UserSearch.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    if (data.containsKey('search')) {
      final l$search = data['search'];
      result$data['search'] = (l$search as String?);
    }
    return Variables$Query$UserSearch._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get page => (_$data['page'] as int?);

  String? get search => (_$data['search'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    if (_$data.containsKey('search')) {
      final l$search = search;
      result$data['search'] = l$search;
    }
    return result$data;
  }

  CopyWith$Variables$Query$UserSearch<Variables$Query$UserSearch>
  get copyWith => CopyWith$Variables$Query$UserSearch(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$UserSearch ||
        runtimeType != other.runtimeType) {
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
    final l$search = search;
    final lOther$search = other.search;
    if (_$data.containsKey('search') != other._$data.containsKey('search')) {
      return false;
    }
    if (l$search != lOther$search) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$page = page;
    final l$search = search;
    return Object.hashAll([
      _$data.containsKey('page') ? l$page : const {},
      _$data.containsKey('search') ? l$search : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$UserSearch<TRes> {
  factory CopyWith$Variables$Query$UserSearch(
    Variables$Query$UserSearch instance,
    TRes Function(Variables$Query$UserSearch) then,
  ) = _CopyWithImpl$Variables$Query$UserSearch;

  factory CopyWith$Variables$Query$UserSearch.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$UserSearch;

  TRes call({int? page, String? search});
}

class _CopyWithImpl$Variables$Query$UserSearch<TRes>
    implements CopyWith$Variables$Query$UserSearch<TRes> {
  _CopyWithImpl$Variables$Query$UserSearch(this._instance, this._then);

  final Variables$Query$UserSearch _instance;

  final TRes Function(Variables$Query$UserSearch) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? page = _undefined, Object? search = _undefined}) => _then(
    Variables$Query$UserSearch._({
      ..._instance._$data,
      if (page != _undefined) 'page': (page as int?),
      if (search != _undefined) 'search': (search as String?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$UserSearch<TRes>
    implements CopyWith$Variables$Query$UserSearch<TRes> {
  _CopyWithStubImpl$Variables$Query$UserSearch(this._res);

  TRes _res;

  call({int? page, String? search}) => _res;
}

class Query$UserSearch {
  Query$UserSearch({this.Page, this.$__typename = 'Query'});

  factory Query$UserSearch.fromJson(Map<String, dynamic> json) {
    final l$Page = json['Page'];
    final l$$__typename = json['__typename'];
    return Query$UserSearch(
      Page: l$Page == null
          ? null
          : Query$UserSearch$Page.fromJson((l$Page as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$UserSearch$Page? Page;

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
    if (other is! Query$UserSearch || runtimeType != other.runtimeType) {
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

extension UtilityExtension$Query$UserSearch on Query$UserSearch {
  CopyWith$Query$UserSearch<Query$UserSearch> get copyWith =>
      CopyWith$Query$UserSearch(this, (i) => i);
}

abstract class CopyWith$Query$UserSearch<TRes> {
  factory CopyWith$Query$UserSearch(
    Query$UserSearch instance,
    TRes Function(Query$UserSearch) then,
  ) = _CopyWithImpl$Query$UserSearch;

  factory CopyWith$Query$UserSearch.stub(TRes res) =
      _CopyWithStubImpl$Query$UserSearch;

  TRes call({Query$UserSearch$Page? Page, String? $__typename});
  CopyWith$Query$UserSearch$Page<TRes> get Page;
}

class _CopyWithImpl$Query$UserSearch<TRes>
    implements CopyWith$Query$UserSearch<TRes> {
  _CopyWithImpl$Query$UserSearch(this._instance, this._then);

  final Query$UserSearch _instance;

  final TRes Function(Query$UserSearch) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? Page = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$UserSearch(
          Page: Page == _undefined
              ? _instance.Page
              : (Page as Query$UserSearch$Page?),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$UserSearch$Page<TRes> get Page {
    final local$Page = _instance.Page;
    return local$Page == null
        ? CopyWith$Query$UserSearch$Page.stub(_then(_instance))
        : CopyWith$Query$UserSearch$Page(local$Page, (e) => call(Page: e));
  }
}

class _CopyWithStubImpl$Query$UserSearch<TRes>
    implements CopyWith$Query$UserSearch<TRes> {
  _CopyWithStubImpl$Query$UserSearch(this._res);

  TRes _res;

  call({Query$UserSearch$Page? Page, String? $__typename}) => _res;

  CopyWith$Query$UserSearch$Page<TRes> get Page =>
      CopyWith$Query$UserSearch$Page.stub(_res);
}

const documentNodeQueryUserSearch = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'UserSearch'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: IntValueNode(value: '1')),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'search')),
          type: NamedTypeNode(
            name: NameNode(value: 'String'),
            isNonNull: false,
          ),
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
                value: IntValueNode(value: '30'),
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
                  name: NameNode(value: 'users'),
                  alias: null,
                  arguments: [
                    ArgumentNode(
                      name: NameNode(value: 'search'),
                      value: VariableNode(name: NameNode(value: 'search')),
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

class Query$UserSearch$Page {
  Query$UserSearch$Page({this.pageInfo, this.users, this.$__typename = 'Page'});

  factory Query$UserSearch$Page.fromJson(Map<String, dynamic> json) {
    final l$pageInfo = json['pageInfo'];
    final l$users = json['users'];
    final l$$__typename = json['__typename'];
    return Query$UserSearch$Page(
      pageInfo: l$pageInfo == null
          ? null
          : Fragment$PageInfo.fromJson((l$pageInfo as Map<String, dynamic>)),
      users: (l$users as List<dynamic>?)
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

  final List<Fragment$UserFragment?>? users;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$users = users;
    _resultData['users'] = l$users?.map((e) => e?.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$pageInfo = pageInfo;
    final l$users = users;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$pageInfo,
      l$users == null ? null : Object.hashAll(l$users.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$UserSearch$Page || runtimeType != other.runtimeType) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
      return false;
    }
    final l$users = users;
    final lOther$users = other.users;
    if (l$users != null && lOther$users != null) {
      if (l$users.length != lOther$users.length) {
        return false;
      }
      for (int i = 0; i < l$users.length; i++) {
        final l$users$entry = l$users[i];
        final lOther$users$entry = lOther$users[i];
        if (l$users$entry != lOther$users$entry) {
          return false;
        }
      }
    } else if (l$users != lOther$users) {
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

extension UtilityExtension$Query$UserSearch$Page on Query$UserSearch$Page {
  CopyWith$Query$UserSearch$Page<Query$UserSearch$Page> get copyWith =>
      CopyWith$Query$UserSearch$Page(this, (i) => i);
}

abstract class CopyWith$Query$UserSearch$Page<TRes> {
  factory CopyWith$Query$UserSearch$Page(
    Query$UserSearch$Page instance,
    TRes Function(Query$UserSearch$Page) then,
  ) = _CopyWithImpl$Query$UserSearch$Page;

  factory CopyWith$Query$UserSearch$Page.stub(TRes res) =
      _CopyWithStubImpl$Query$UserSearch$Page;

  TRes call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? users,
    String? $__typename,
  });
  CopyWith$Fragment$PageInfo<TRes> get pageInfo;
  TRes users(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$UserSearch$Page<TRes>
    implements CopyWith$Query$UserSearch$Page<TRes> {
  _CopyWithImpl$Query$UserSearch$Page(this._instance, this._then);

  final Query$UserSearch$Page _instance;

  final TRes Function(Query$UserSearch$Page) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? pageInfo = _undefined,
    Object? users = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$UserSearch$Page(
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Fragment$PageInfo?),
      users: users == _undefined
          ? _instance.users
          : (users as List<Fragment$UserFragment?>?),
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

  TRes users(
    Iterable<Fragment$UserFragment?>? Function(
      Iterable<CopyWith$Fragment$UserFragment<Fragment$UserFragment>?>?,
    )
    _fn,
  ) => call(
    users: _fn(
      _instance.users?.map(
        (e) => e == null ? null : CopyWith$Fragment$UserFragment(e, (i) => i),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Query$UserSearch$Page<TRes>
    implements CopyWith$Query$UserSearch$Page<TRes> {
  _CopyWithStubImpl$Query$UserSearch$Page(this._res);

  TRes _res;

  call({
    Fragment$PageInfo? pageInfo,
    List<Fragment$UserFragment?>? users,
    String? $__typename,
  }) => _res;

  CopyWith$Fragment$PageInfo<TRes> get pageInfo =>
      CopyWith$Fragment$PageInfo.stub(_res);

  users(_fn) => _res;
}
