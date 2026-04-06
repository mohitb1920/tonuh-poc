// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reproductive_risk_entry.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetReproductiveRiskEntryIsarCollection on Isar {
  IsarCollection<ReproductiveRiskEntryIsar> get reproductiveRiskEntryIsars =>
      this.collection();
}

const ReproductiveRiskEntryIsarSchema = CollectionSchema(
  name: r'ReproductiveRiskEntryIsar',
  id: -4684432494341756762,
  properties: {
    r'age': PropertySchema(
      id: 0,
      name: r'age',
      type: IsarType.long,
    ),
    r'ageAtFirstChildbirth': PropertySchema(
      id: 1,
      name: r'ageAtFirstChildbirth',
      type: IsarType.long,
    ),
    r'ageAtFirstPeriod': PropertySchema(
      id: 2,
      name: r'ageAtFirstPeriod',
      type: IsarType.long,
    ),
    r'breastfeedingHistory': PropertySchema(
      id: 3,
      name: r'breastfeedingHistory',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 4,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'ethnicity': PropertySchema(
      id: 5,
      name: r'ethnicity',
      type: IsarType.string,
    ),
    r'familyHistory': PropertySchema(
      id: 6,
      name: r'familyHistory',
      type: IsarType.bool,
    ),
    r'irregularPeriods': PropertySchema(
      id: 7,
      name: r'irregularPeriods',
      type: IsarType.bool,
    ),
    r'remoteId': PropertySchema(
      id: 8,
      name: r'remoteId',
      type: IsarType.string,
    ),
    r'riskLevel': PropertySchema(
      id: 9,
      name: r'riskLevel',
      type: IsarType.string,
    ),
    r'riskScore': PropertySchema(
      id: 10,
      name: r'riskScore',
      type: IsarType.long,
    ),
    r'synced': PropertySchema(
      id: 11,
      name: r'synced',
      type: IsarType.bool,
    )
  },
  estimateSize: _reproductiveRiskEntryIsarEstimateSize,
  serialize: _reproductiveRiskEntryIsarSerialize,
  deserialize: _reproductiveRiskEntryIsarDeserialize,
  deserializeProp: _reproductiveRiskEntryIsarDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _reproductiveRiskEntryIsarGetId,
  getLinks: _reproductiveRiskEntryIsarGetLinks,
  attach: _reproductiveRiskEntryIsarAttach,
  version: '3.1.0+1',
);

int _reproductiveRiskEntryIsarEstimateSize(
  ReproductiveRiskEntryIsar object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.breastfeedingHistory.length * 3;
  bytesCount += 3 + object.ethnicity.length * 3;
  {
    final value = object.remoteId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.riskLevel.length * 3;
  return bytesCount;
}

void _reproductiveRiskEntryIsarSerialize(
  ReproductiveRiskEntryIsar object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.age);
  writer.writeLong(offsets[1], object.ageAtFirstChildbirth);
  writer.writeLong(offsets[2], object.ageAtFirstPeriod);
  writer.writeString(offsets[3], object.breastfeedingHistory);
  writer.writeDateTime(offsets[4], object.createdAt);
  writer.writeString(offsets[5], object.ethnicity);
  writer.writeBool(offsets[6], object.familyHistory);
  writer.writeBool(offsets[7], object.irregularPeriods);
  writer.writeString(offsets[8], object.remoteId);
  writer.writeString(offsets[9], object.riskLevel);
  writer.writeLong(offsets[10], object.riskScore);
  writer.writeBool(offsets[11], object.synced);
}

ReproductiveRiskEntryIsar _reproductiveRiskEntryIsarDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ReproductiveRiskEntryIsar();
  object.age = reader.readLong(offsets[0]);
  object.ageAtFirstChildbirth = reader.readLongOrNull(offsets[1]);
  object.ageAtFirstPeriod = reader.readLong(offsets[2]);
  object.breastfeedingHistory = reader.readString(offsets[3]);
  object.createdAt = reader.readDateTime(offsets[4]);
  object.ethnicity = reader.readString(offsets[5]);
  object.familyHistory = reader.readBool(offsets[6]);
  object.id = id;
  object.irregularPeriods = reader.readBool(offsets[7]);
  object.remoteId = reader.readStringOrNull(offsets[8]);
  object.riskLevel = reader.readString(offsets[9]);
  object.riskScore = reader.readLong(offsets[10]);
  object.synced = reader.readBool(offsets[11]);
  return object;
}

P _reproductiveRiskEntryIsarDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLongOrNull(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _reproductiveRiskEntryIsarGetId(ReproductiveRiskEntryIsar object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _reproductiveRiskEntryIsarGetLinks(
    ReproductiveRiskEntryIsar object) {
  return [];
}

void _reproductiveRiskEntryIsarAttach(
    IsarCollection<dynamic> col, Id id, ReproductiveRiskEntryIsar object) {
  object.id = id;
}

extension ReproductiveRiskEntryIsarQueryWhereSort on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QWhere> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ReproductiveRiskEntryIsarQueryWhere on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QWhereClause> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterWhereClause> idBetween(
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

extension ReproductiveRiskEntryIsarQueryFilter on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QFilterCondition> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'age',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'age',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'age',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'age',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ageAtFirstChildbirth',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ageAtFirstChildbirth',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageAtFirstChildbirth',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ageAtFirstChildbirth',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ageAtFirstChildbirth',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstChildbirthBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ageAtFirstChildbirth',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstPeriodEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageAtFirstPeriod',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstPeriodGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ageAtFirstPeriod',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstPeriodLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ageAtFirstPeriod',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ageAtFirstPeriodBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ageAtFirstPeriod',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'breastfeedingHistory',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      breastfeedingHistoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      breastfeedingHistoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'breastfeedingHistory',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'breastfeedingHistory',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> breastfeedingHistoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'breastfeedingHistory',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ethnicity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      ethnicityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      ethnicityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ethnicity',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ethnicity',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> ethnicityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ethnicity',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> familyHistoryEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'familyHistory',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> idLessThan(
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

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> idBetween(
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

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> irregularPeriodsEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'irregularPeriods',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'remoteId',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'remoteId',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remoteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      remoteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'remoteId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      remoteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'remoteId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> remoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'riskLevel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      riskLevelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
          QAfterFilterCondition>
      riskLevelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'riskLevel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskLevelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskScoreEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskScoreGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'riskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskScoreLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'riskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> riskScoreBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'riskScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterFilterCondition> syncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'synced',
        value: value,
      ));
    });
  }
}

extension ReproductiveRiskEntryIsarQueryObject on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QFilterCondition> {}

extension ReproductiveRiskEntryIsarQueryLinks on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QFilterCondition> {}

extension ReproductiveRiskEntryIsarQuerySortBy on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QSortBy> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAgeAtFirstChildbirthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByAgeAtFirstPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByBreastfeedingHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByBreastfeedingHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByEthnicity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByEthnicityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByFamilyHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByIrregularPeriodsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> sortBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension ReproductiveRiskEntryIsarQuerySortThenBy on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QSortThenBy> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAgeAtFirstChildbirthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByAgeAtFirstPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByBreastfeedingHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByBreastfeedingHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByEthnicity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByEthnicityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByFamilyHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByIrregularPeriodsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar,
      QAfterSortBy> thenBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension ReproductiveRiskEntryIsarQueryWhereDistinct on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct> {
  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'age');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageAtFirstChildbirth');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageAtFirstPeriod');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByBreastfeedingHistory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'breastfeedingHistory',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByEthnicity({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ethnicity', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'familyHistory');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'irregularPeriods');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByRemoteId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByRiskLevel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskLevel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskScore');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QDistinct>
      distinctBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'synced');
    });
  }
}

extension ReproductiveRiskEntryIsarQueryProperty on QueryBuilder<
    ReproductiveRiskEntryIsar, ReproductiveRiskEntryIsar, QQueryProperty> {
  QueryBuilder<ReproductiveRiskEntryIsar, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, int, QQueryOperations> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'age');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, int?, QQueryOperations>
      ageAtFirstChildbirthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageAtFirstChildbirth');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, int, QQueryOperations>
      ageAtFirstPeriodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageAtFirstPeriod');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, String, QQueryOperations>
      breastfeedingHistoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'breastfeedingHistory');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, String, QQueryOperations>
      ethnicityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ethnicity');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, bool, QQueryOperations>
      familyHistoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'familyHistory');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, bool, QQueryOperations>
      irregularPeriodsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'irregularPeriods');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, String?, QQueryOperations>
      remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, String, QQueryOperations>
      riskLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskLevel');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, int, QQueryOperations>
      riskScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskScore');
    });
  }

  QueryBuilder<ReproductiveRiskEntryIsar, bool, QQueryOperations>
      syncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'synced');
    });
  }
}
