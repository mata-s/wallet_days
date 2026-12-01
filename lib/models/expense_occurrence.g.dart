// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_occurrence.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetExpenseOccurrenceCollection on Isar {
  IsarCollection<ExpenseOccurrence> get expenseOccurrences => this.collection();
}

const ExpenseOccurrenceSchema = CollectionSchema(
  name: r'ExpenseOccurrence',
  id: -1461509949881618882,
  properties: {
    r'spentAt': PropertySchema(
      id: 0,
      name: r'spentAt',
      type: IsarType.dateTime,
    ),
  },

  estimateSize: _expenseOccurrenceEstimateSize,
  serialize: _expenseOccurrenceSerialize,
  deserialize: _expenseOccurrenceDeserialize,
  deserializeProp: _expenseOccurrenceDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _expenseOccurrenceGetId,
  getLinks: _expenseOccurrenceGetLinks,
  attach: _expenseOccurrenceAttach,
  version: '3.3.2',
);

int _expenseOccurrenceEstimateSize(
  ExpenseOccurrence object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _expenseOccurrenceSerialize(
  ExpenseOccurrence object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.spentAt);
}

ExpenseOccurrence _expenseOccurrenceDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ExpenseOccurrence();
  object.id = id;
  object.spentAt = reader.readDateTime(offsets[0]);
  return object;
}

P _expenseOccurrenceDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _expenseOccurrenceGetId(ExpenseOccurrence object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _expenseOccurrenceGetLinks(
  ExpenseOccurrence object,
) {
  return [];
}

void _expenseOccurrenceAttach(
  IsarCollection<dynamic> col,
  Id id,
  ExpenseOccurrence object,
) {
  object.id = id;
}

extension ExpenseOccurrenceQueryWhereSort
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QWhere> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ExpenseOccurrenceQueryWhere
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QWhereClause> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhereClause>
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhereClause>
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

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterWhereClause>
  idBetween(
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

extension ExpenseOccurrenceQueryFilter
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QFilterCondition> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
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

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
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

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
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

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
  spentAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'spentAt', value: value),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
  spentAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'spentAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
  spentAtLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'spentAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterFilterCondition>
  spentAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'spentAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ExpenseOccurrenceQueryObject
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QFilterCondition> {}

extension ExpenseOccurrenceQueryLinks
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QFilterCondition> {}

extension ExpenseOccurrenceQuerySortBy
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QSortBy> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy>
  sortBySpentAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'spentAt', Sort.asc);
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy>
  sortBySpentAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'spentAt', Sort.desc);
    });
  }
}

extension ExpenseOccurrenceQuerySortThenBy
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QSortThenBy> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy>
  thenBySpentAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'spentAt', Sort.asc);
    });
  }

  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QAfterSortBy>
  thenBySpentAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'spentAt', Sort.desc);
    });
  }
}

extension ExpenseOccurrenceQueryWhereDistinct
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QDistinct> {
  QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QDistinct>
  distinctBySpentAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'spentAt');
    });
  }
}

extension ExpenseOccurrenceQueryProperty
    on QueryBuilder<ExpenseOccurrence, ExpenseOccurrence, QQueryProperty> {
  QueryBuilder<ExpenseOccurrence, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ExpenseOccurrence, DateTime, QQueryOperations>
  spentAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'spentAt');
    });
  }
}
