// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_decision.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWishlistItemCollection on Isar {
  IsarCollection<WishlistItem> get wishlistItems => this.collection();
}

const WishlistItemSchema = CollectionSchema(
  name: r'WishlistItem',
  id: -5849335386916499629,
  properties: {
    r'amount': PropertySchema(id: 0, name: r'amount', type: IsarType.long),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currencyCode': PropertySchema(
      id: 2,
      name: r'currencyCode',
      type: IsarType.string,
    ),
    r'name': PropertySchema(id: 3, name: r'name', type: IsarType.string),
    r'updatedAt': PropertySchema(
      id: 4,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _wishlistItemEstimateSize,
  serialize: _wishlistItemSerialize,
  deserialize: _wishlistItemDeserialize,
  deserializeProp: _wishlistItemDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _wishlistItemGetId,
  getLinks: _wishlistItemGetLinks,
  attach: _wishlistItemAttach,
  version: '3.3.2',
);

int _wishlistItemEstimateSize(
  WishlistItem object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.currencyCode.length * 3;
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _wishlistItemSerialize(
  WishlistItem object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amount);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.currencyCode);
  writer.writeString(offsets[3], object.name);
  writer.writeDateTime(offsets[4], object.updatedAt);
}

WishlistItem _wishlistItemDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WishlistItem();
  object.amount = reader.readLong(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.currencyCode = reader.readString(offsets[2]);
  object.id = id;
  object.name = reader.readString(offsets[3]);
  object.updatedAt = reader.readDateTime(offsets[4]);
  return object;
}

P _wishlistItemDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _wishlistItemGetId(WishlistItem object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _wishlistItemGetLinks(WishlistItem object) {
  return [];
}

void _wishlistItemAttach(
  IsarCollection<dynamic> col,
  Id id,
  WishlistItem object,
) {
  object.id = id;
}

extension WishlistItemQueryWhereSort
    on QueryBuilder<WishlistItem, WishlistItem, QWhere> {
  QueryBuilder<WishlistItem, WishlistItem, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WishlistItemQueryWhere
    on QueryBuilder<WishlistItem, WishlistItem, QWhereClause> {
  QueryBuilder<WishlistItem, WishlistItem, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension WishlistItemQueryFilter
    on QueryBuilder<WishlistItem, WishlistItem, QFilterCondition> {
  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> amountEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amount', value: value),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  amountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  amountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> amountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currencyCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'currencyCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currencyCode', value: ''),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  currencyCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'currencyCode', value: ''),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'name',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  nameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'name',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition> nameMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'name',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'name', value: ''),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'updatedAt', value: value),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  updatedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  updatedAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'updatedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterFilterCondition>
  updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'updatedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension WishlistItemQueryObject
    on QueryBuilder<WishlistItem, WishlistItem, QFilterCondition> {}

extension WishlistItemQueryLinks
    on QueryBuilder<WishlistItem, WishlistItem, QFilterCondition> {}

extension WishlistItemQuerySortBy
    on QueryBuilder<WishlistItem, WishlistItem, QSortBy> {
  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByCurrencyCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy>
  sortByCurrencyCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension WishlistItemQuerySortThenBy
    on QueryBuilder<WishlistItem, WishlistItem, QSortThenBy> {
  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByCurrencyCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy>
  thenByCurrencyCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension WishlistItemQueryWhereDistinct
    on QueryBuilder<WishlistItem, WishlistItem, QDistinct> {
  QueryBuilder<WishlistItem, WishlistItem, QDistinct> distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QDistinct> distinctByCurrencyCode({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currencyCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QDistinct> distinctByName({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WishlistItem, WishlistItem, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension WishlistItemQueryProperty
    on QueryBuilder<WishlistItem, WishlistItem, QQueryProperty> {
  QueryBuilder<WishlistItem, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WishlistItem, int, QQueryOperations> amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<WishlistItem, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<WishlistItem, String, QQueryOperations> currencyCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currencyCode');
    });
  }

  QueryBuilder<WishlistItem, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<WishlistItem, DateTime, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPurchaseDecisionCollection on Isar {
  IsarCollection<PurchaseDecision> get purchaseDecisions => this.collection();
}

const PurchaseDecisionSchema = CollectionSchema(
  name: r'PurchaseDecision',
  id: -6799727041616284611,
  properties: {
    r'amount': PropertySchema(id: 0, name: r'amount', type: IsarType.long),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'currencyCode': PropertySchema(
      id: 2,
      name: r'currencyCode',
      type: IsarType.string,
    ),
    r'currentDailyBudget': PropertySchema(
      id: 3,
      name: r'currentDailyBudget',
      type: IsarType.long,
    ),
    r'currentRemainingBudget': PropertySchema(
      id: 4,
      name: r'currentRemainingBudget',
      type: IsarType.long,
    ),
    r'dailyBudgetAfterPurchase': PropertySchema(
      id: 5,
      name: r'dailyBudgetAfterPurchase',
      type: IsarType.long,
    ),
    r'decision': PropertySchema(
      id: 6,
      name: r'decision',
      type: IsarType.string,
    ),
    r'itemName': PropertySchema(
      id: 7,
      name: r'itemName',
      type: IsarType.string,
    ),
    r'remainingBudgetAfterPurchase': PropertySchema(
      id: 8,
      name: r'remainingBudgetAfterPurchase',
      type: IsarType.long,
    ),
    r'remainingDays': PropertySchema(
      id: 9,
      name: r'remainingDays',
      type: IsarType.long,
    ),
  },

  estimateSize: _purchaseDecisionEstimateSize,
  serialize: _purchaseDecisionSerialize,
  deserialize: _purchaseDecisionDeserialize,
  deserializeProp: _purchaseDecisionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _purchaseDecisionGetId,
  getLinks: _purchaseDecisionGetLinks,
  attach: _purchaseDecisionAttach,
  version: '3.3.2',
);

int _purchaseDecisionEstimateSize(
  PurchaseDecision object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.currencyCode.length * 3;
  bytesCount += 3 + object.decision.length * 3;
  {
    final value = object.itemName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _purchaseDecisionSerialize(
  PurchaseDecision object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.amount);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.currencyCode);
  writer.writeLong(offsets[3], object.currentDailyBudget);
  writer.writeLong(offsets[4], object.currentRemainingBudget);
  writer.writeLong(offsets[5], object.dailyBudgetAfterPurchase);
  writer.writeString(offsets[6], object.decision);
  writer.writeString(offsets[7], object.itemName);
  writer.writeLong(offsets[8], object.remainingBudgetAfterPurchase);
  writer.writeLong(offsets[9], object.remainingDays);
}

PurchaseDecision _purchaseDecisionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PurchaseDecision();
  object.amount = reader.readLong(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.currencyCode = reader.readString(offsets[2]);
  object.currentDailyBudget = reader.readLong(offsets[3]);
  object.currentRemainingBudget = reader.readLong(offsets[4]);
  object.dailyBudgetAfterPurchase = reader.readLong(offsets[5]);
  object.decision = reader.readString(offsets[6]);
  object.id = id;
  object.itemName = reader.readStringOrNull(offsets[7]);
  object.remainingBudgetAfterPurchase = reader.readLong(offsets[8]);
  object.remainingDays = reader.readLong(offsets[9]);
  return object;
}

P _purchaseDecisionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _purchaseDecisionGetId(PurchaseDecision object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _purchaseDecisionGetLinks(PurchaseDecision object) {
  return [];
}

void _purchaseDecisionAttach(
  IsarCollection<dynamic> col,
  Id id,
  PurchaseDecision object,
) {
  object.id = id;
}

extension PurchaseDecisionQueryWhereSort
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QWhere> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PurchaseDecisionQueryWhere
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QWhereClause> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PurchaseDecisionQueryFilter
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QFilterCondition> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  amountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'amount', value: value),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  amountGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  amountLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'amount',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  amountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'amount',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'createdAt', value: value),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  createdAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  createdAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'createdAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'createdAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currencyCode',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'currencyCode',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'currencyCode',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currencyCode', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currencyCodeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'currencyCode', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentDailyBudgetEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'currentDailyBudget', value: value),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentDailyBudgetGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currentDailyBudget',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentDailyBudgetLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currentDailyBudget',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentDailyBudgetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currentDailyBudget',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentRemainingBudgetEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'currentRemainingBudget',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentRemainingBudgetGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'currentRemainingBudget',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentRemainingBudgetLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'currentRemainingBudget',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  currentRemainingBudgetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'currentRemainingBudget',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  dailyBudgetAfterPurchaseEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'dailyBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  dailyBudgetAfterPurchaseGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'dailyBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  dailyBudgetAfterPurchaseLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'dailyBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  dailyBudgetAfterPurchaseBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'dailyBudgetAfterPurchase',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'decision',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'decision',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'decision',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'decision', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  decisionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'decision', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'itemName'),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'itemName'),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'itemName',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'itemName',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'itemName',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'itemName', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  itemNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'itemName', value: ''),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingBudgetAfterPurchaseEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'remainingBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingBudgetAfterPurchaseGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'remainingBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingBudgetAfterPurchaseLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'remainingBudgetAfterPurchase',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingBudgetAfterPurchaseBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'remainingBudgetAfterPurchase',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingDaysEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'remainingDays', value: value),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingDaysGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'remainingDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingDaysLessThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'remainingDays',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterFilterCondition>
  remainingDaysBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'remainingDays',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension PurchaseDecisionQueryObject
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QFilterCondition> {}

extension PurchaseDecisionQueryLinks
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QFilterCondition> {}

extension PurchaseDecisionQuerySortBy
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QSortBy> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrencyCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrencyCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrentDailyBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentDailyBudget', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrentDailyBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentDailyBudget', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrentRemainingBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentRemainingBudget', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByCurrentRemainingBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentRemainingBudget', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByDailyBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyBudgetAfterPurchase', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByDailyBudgetAfterPurchaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyBudgetAfterPurchase', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByDecision() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'decision', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByDecisionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'decision', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByItemName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByItemNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByRemainingBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBudgetAfterPurchase', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByRemainingBudgetAfterPurchaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBudgetAfterPurchase', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  sortByRemainingDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.desc);
    });
  }
}

extension PurchaseDecisionQuerySortThenBy
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QSortThenBy> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByAmountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'amount', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrencyCode() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrencyCodeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currencyCode', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrentDailyBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentDailyBudget', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrentDailyBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentDailyBudget', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrentRemainingBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentRemainingBudget', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByCurrentRemainingBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentRemainingBudget', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByDailyBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyBudgetAfterPurchase', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByDailyBudgetAfterPurchaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dailyBudgetAfterPurchase', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByDecision() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'decision', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByDecisionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'decision', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByItemName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByItemNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'itemName', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByRemainingBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBudgetAfterPurchase', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByRemainingBudgetAfterPurchaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingBudgetAfterPurchase', Sort.desc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.asc);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QAfterSortBy>
  thenByRemainingDaysDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingDays', Sort.desc);
    });
  }
}

extension PurchaseDecisionQueryWhereDistinct
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct> {
  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByAmount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'amount');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByCurrencyCode({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currencyCode', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByCurrentDailyBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentDailyBudget');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByCurrentRemainingBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentRemainingBudget');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByDailyBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dailyBudgetAfterPurchase');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByDecision({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'decision', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByItemName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'itemName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByRemainingBudgetAfterPurchase() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingBudgetAfterPurchase');
    });
  }

  QueryBuilder<PurchaseDecision, PurchaseDecision, QDistinct>
  distinctByRemainingDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingDays');
    });
  }
}

extension PurchaseDecisionQueryProperty
    on QueryBuilder<PurchaseDecision, PurchaseDecision, QQueryProperty> {
  QueryBuilder<PurchaseDecision, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations> amountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'amount');
    });
  }

  QueryBuilder<PurchaseDecision, DateTime, QQueryOperations>
  createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<PurchaseDecision, String, QQueryOperations>
  currencyCodeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currencyCode');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations>
  currentDailyBudgetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentDailyBudget');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations>
  currentRemainingBudgetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentRemainingBudget');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations>
  dailyBudgetAfterPurchaseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dailyBudgetAfterPurchase');
    });
  }

  QueryBuilder<PurchaseDecision, String, QQueryOperations> decisionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'decision');
    });
  }

  QueryBuilder<PurchaseDecision, String?, QQueryOperations> itemNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'itemName');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations>
  remainingBudgetAfterPurchaseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingBudgetAfterPurchase');
    });
  }

  QueryBuilder<PurchaseDecision, int, QQueryOperations>
  remainingDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingDays');
    });
  }
}
