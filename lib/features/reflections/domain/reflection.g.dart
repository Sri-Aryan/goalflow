// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reflection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetReflectionCollection on Isar {
  IsarCollection<Reflection> get reflections => this.collection();
}

const ReflectionSchema = CollectionSchema(
  name: r'Reflection',
  id: -4896689789499089769,
  properties: {
    r'actionsCompleted': PropertySchema(
      id: 0,
      name: r'actionsCompleted',
      type: IsarType.long,
    ),
    r'actionsMissed': PropertySchema(
      id: 1,
      name: r'actionsMissed',
      type: IsarType.long,
    ),
    r'goalsWorkedOn': PropertySchema(
      id: 2,
      name: r'goalsWorkedOn',
      type: IsarType.long,
    ),
    r'improveNext': PropertySchema(
      id: 3,
      name: r'improveNext',
      type: IsarType.string,
    ),
    r'madeDifficult': PropertySchema(
      id: 4,
      name: r'madeDifficult',
      type: IsarType.string,
    ),
    r'weekStartDate': PropertySchema(
      id: 5,
      name: r'weekStartDate',
      type: IsarType.dateTime,
    ),
    r'wentWell': PropertySchema(
      id: 6,
      name: r'wentWell',
      type: IsarType.string,
    )
  },
  estimateSize: _reflectionEstimateSize,
  serialize: _reflectionSerialize,
  deserialize: _reflectionDeserialize,
  deserializeProp: _reflectionDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _reflectionGetId,
  getLinks: _reflectionGetLinks,
  attach: _reflectionAttach,
  version: '3.1.0+1',
);

int _reflectionEstimateSize(
  Reflection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.improveNext;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.madeDifficult;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.wentWell;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _reflectionSerialize(
  Reflection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.actionsCompleted);
  writer.writeLong(offsets[1], object.actionsMissed);
  writer.writeLong(offsets[2], object.goalsWorkedOn);
  writer.writeString(offsets[3], object.improveNext);
  writer.writeString(offsets[4], object.madeDifficult);
  writer.writeDateTime(offsets[5], object.weekStartDate);
  writer.writeString(offsets[6], object.wentWell);
}

Reflection _reflectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Reflection();
  object.actionsCompleted = reader.readLong(offsets[0]);
  object.actionsMissed = reader.readLong(offsets[1]);
  object.goalsWorkedOn = reader.readLong(offsets[2]);
  object.id = id;
  object.improveNext = reader.readStringOrNull(offsets[3]);
  object.madeDifficult = reader.readStringOrNull(offsets[4]);
  object.weekStartDate = reader.readDateTime(offsets[5]);
  object.wentWell = reader.readStringOrNull(offsets[6]);
  return object;
}

P _reflectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _reflectionGetId(Reflection object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _reflectionGetLinks(Reflection object) {
  return [];
}

void _reflectionAttach(IsarCollection<dynamic> col, Id id, Reflection object) {
  object.id = id;
}

extension ReflectionQueryWhereSort
    on QueryBuilder<Reflection, Reflection, QWhere> {
  QueryBuilder<Reflection, Reflection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ReflectionQueryWhere
    on QueryBuilder<Reflection, Reflection, QWhereClause> {
  QueryBuilder<Reflection, Reflection, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Reflection, Reflection, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ReflectionQueryFilter
    on QueryBuilder<Reflection, Reflection, QFilterCondition> {
  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsCompletedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actionsCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsCompletedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'actionsCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsCompletedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'actionsCompleted',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsCompletedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'actionsCompleted',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsMissedEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actionsMissed',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsMissedGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'actionsMissed',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsMissedLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'actionsMissed',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      actionsMissedBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'actionsMissed',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      goalsWorkedOnEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'goalsWorkedOn',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      goalsWorkedOnGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'goalsWorkedOn',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      goalsWorkedOnLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'goalsWorkedOn',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      goalsWorkedOnBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'goalsWorkedOn',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'improveNext',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'improveNext',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'improveNext',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'improveNext',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'improveNext',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'improveNext',
        value: '',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      improveNextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'improveNext',
        value: '',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'madeDifficult',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'madeDifficult',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'madeDifficult',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'madeDifficult',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'madeDifficult',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'madeDifficult',
        value: '',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      madeDifficultIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'madeDifficult',
        value: '',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      weekStartDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weekStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      weekStartDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weekStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      weekStartDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weekStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      weekStartDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weekStartDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'wentWell',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      wentWellIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'wentWell',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      wentWellGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'wentWell',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      wentWellStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'wentWell',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition> wentWellMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'wentWell',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      wentWellIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'wentWell',
        value: '',
      ));
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterFilterCondition>
      wentWellIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'wentWell',
        value: '',
      ));
    });
  }
}

extension ReflectionQueryObject
    on QueryBuilder<Reflection, Reflection, QFilterCondition> {}

extension ReflectionQueryLinks
    on QueryBuilder<Reflection, Reflection, QFilterCondition> {}

extension ReflectionQuerySortBy
    on QueryBuilder<Reflection, Reflection, QSortBy> {
  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByActionsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsCompleted', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy>
      sortByActionsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsCompleted', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByActionsMissed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsMissed', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByActionsMissedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsMissed', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByGoalsWorkedOn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalsWorkedOn', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByGoalsWorkedOnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalsWorkedOn', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByImproveNext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'improveNext', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByImproveNextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'improveNext', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByMadeDifficult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'madeDifficult', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByMadeDifficultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'madeDifficult', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByWeekStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weekStartDate', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByWeekStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weekStartDate', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByWentWell() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wentWell', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> sortByWentWellDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wentWell', Sort.desc);
    });
  }
}

extension ReflectionQuerySortThenBy
    on QueryBuilder<Reflection, Reflection, QSortThenBy> {
  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByActionsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsCompleted', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy>
      thenByActionsCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsCompleted', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByActionsMissed() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsMissed', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByActionsMissedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actionsMissed', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByGoalsWorkedOn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalsWorkedOn', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByGoalsWorkedOnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goalsWorkedOn', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByImproveNext() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'improveNext', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByImproveNextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'improveNext', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByMadeDifficult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'madeDifficult', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByMadeDifficultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'madeDifficult', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByWeekStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weekStartDate', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByWeekStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weekStartDate', Sort.desc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByWentWell() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wentWell', Sort.asc);
    });
  }

  QueryBuilder<Reflection, Reflection, QAfterSortBy> thenByWentWellDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wentWell', Sort.desc);
    });
  }
}

extension ReflectionQueryWhereDistinct
    on QueryBuilder<Reflection, Reflection, QDistinct> {
  QueryBuilder<Reflection, Reflection, QDistinct> distinctByActionsCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionsCompleted');
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByActionsMissed() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actionsMissed');
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByGoalsWorkedOn() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'goalsWorkedOn');
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByImproveNext(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'improveNext', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByMadeDifficult(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'madeDifficult',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByWeekStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weekStartDate');
    });
  }

  QueryBuilder<Reflection, Reflection, QDistinct> distinctByWentWell(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'wentWell', caseSensitive: caseSensitive);
    });
  }
}

extension ReflectionQueryProperty
    on QueryBuilder<Reflection, Reflection, QQueryProperty> {
  QueryBuilder<Reflection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Reflection, int, QQueryOperations> actionsCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionsCompleted');
    });
  }

  QueryBuilder<Reflection, int, QQueryOperations> actionsMissedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actionsMissed');
    });
  }

  QueryBuilder<Reflection, int, QQueryOperations> goalsWorkedOnProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'goalsWorkedOn');
    });
  }

  QueryBuilder<Reflection, String?, QQueryOperations> improveNextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'improveNext');
    });
  }

  QueryBuilder<Reflection, String?, QQueryOperations> madeDifficultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'madeDifficult');
    });
  }

  QueryBuilder<Reflection, DateTime, QQueryOperations> weekStartDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weekStartDate');
    });
  }

  QueryBuilder<Reflection, String?, QQueryOperations> wentWellProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'wentWell');
    });
  }
}
