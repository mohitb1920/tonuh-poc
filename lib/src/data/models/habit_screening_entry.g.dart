// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_screening_entry.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetHabitScreeningEntryIsarCollection on Isar {
  IsarCollection<HabitScreeningEntryIsar> get habitScreeningEntryIsars =>
      this.collection();
}

const HabitScreeningEntryIsarSchema = CollectionSchema(
  name: r'HabitScreeningEntryIsar',
  id: 3232253868562362783,
  properties: {
    r'age': PropertySchema(
      id: 0,
      name: r'age',
      type: IsarType.long,
    ),
    r'alcohol': PropertySchema(
      id: 1,
      name: r'alcohol',
      type: IsarType.string,
    ),
    r'alcoholFrequency': PropertySchema(
      id: 2,
      name: r'alcoholFrequency',
      type: IsarType.long,
    ),
    r'arecaNut': PropertySchema(
      id: 3,
      name: r'arecaNut',
      type: IsarType.string,
    ),
    r'cigaretteBidi': PropertySchema(
      id: 4,
      name: r'cigaretteBidi',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 5,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'district': PropertySchema(
      id: 6,
      name: r'district',
      type: IsarType.string,
    ),
    r'gender': PropertySchema(
      id: 7,
      name: r'gender',
      type: IsarType.string,
    ),
    r'imagePaths': PropertySchema(
      id: 8,
      name: r'imagePaths',
      type: IsarType.stringList,
    ),
    r'name': PropertySchema(
      id: 9,
      name: r'name',
      type: IsarType.string,
    ),
    r'remoteId': PropertySchema(
      id: 10,
      name: r'remoteId',
      type: IsarType.string,
    ),
    r'riskLevel': PropertySchema(
      id: 11,
      name: r'riskLevel',
      type: IsarType.string,
    ),
    r'riskScore': PropertySchema(
      id: 12,
      name: r'riskScore',
      type: IsarType.long,
    ),
    r'smokelessTobacco': PropertySchema(
      id: 13,
      name: r'smokelessTobacco',
      type: IsarType.string,
    ),
    r'state': PropertySchema(
      id: 14,
      name: r'state',
      type: IsarType.string,
    ),
    r'synced': PropertySchema(
      id: 15,
      name: r'synced',
      type: IsarType.bool,
    )
  },
  estimateSize: _habitScreeningEntryIsarEstimateSize,
  serialize: _habitScreeningEntryIsarSerialize,
  deserialize: _habitScreeningEntryIsarDeserialize,
  deserializeProp: _habitScreeningEntryIsarDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _habitScreeningEntryIsarGetId,
  getLinks: _habitScreeningEntryIsarGetLinks,
  attach: _habitScreeningEntryIsarAttach,
  version: '3.1.0+1',
);

int _habitScreeningEntryIsarEstimateSize(
  HabitScreeningEntryIsar object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alcohol.length * 3;
  bytesCount += 3 + object.arecaNut.length * 3;
  bytesCount += 3 + object.cigaretteBidi.length * 3;
  bytesCount += 3 + object.district.length * 3;
  bytesCount += 3 + object.gender.length * 3;
  bytesCount += 3 + object.imagePaths.length * 3;
  {
    for (var i = 0; i < object.imagePaths.length; i++) {
      final value = object.imagePaths[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  {
    final value = object.remoteId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.riskLevel;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.smokelessTobacco.length * 3;
  bytesCount += 3 + object.state.length * 3;
  return bytesCount;
}

void _habitScreeningEntryIsarSerialize(
  HabitScreeningEntryIsar object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.age);
  writer.writeString(offsets[1], object.alcohol);
  writer.writeLong(offsets[2], object.alcoholFrequency);
  writer.writeString(offsets[3], object.arecaNut);
  writer.writeString(offsets[4], object.cigaretteBidi);
  writer.writeDateTime(offsets[5], object.createdAt);
  writer.writeString(offsets[6], object.district);
  writer.writeString(offsets[7], object.gender);
  writer.writeStringList(offsets[8], object.imagePaths);
  writer.writeString(offsets[9], object.name);
  writer.writeString(offsets[10], object.remoteId);
  writer.writeString(offsets[11], object.riskLevel);
  writer.writeLong(offsets[12], object.riskScore);
  writer.writeString(offsets[13], object.smokelessTobacco);
  writer.writeString(offsets[14], object.state);
  writer.writeBool(offsets[15], object.synced);
}

HabitScreeningEntryIsar _habitScreeningEntryIsarDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = HabitScreeningEntryIsar();
  object.age = reader.readLong(offsets[0]);
  object.alcohol = reader.readString(offsets[1]);
  object.alcoholFrequency = reader.readLongOrNull(offsets[2]);
  object.arecaNut = reader.readString(offsets[3]);
  object.cigaretteBidi = reader.readString(offsets[4]);
  object.createdAt = reader.readDateTime(offsets[5]);
  object.district = reader.readString(offsets[6]);
  object.gender = reader.readString(offsets[7]);
  object.id = id;
  object.imagePaths = reader.readStringList(offsets[8]) ?? [];
  object.name = reader.readString(offsets[9]);
  object.remoteId = reader.readStringOrNull(offsets[10]);
  object.riskLevel = reader.readStringOrNull(offsets[11]);
  object.riskScore = reader.readLongOrNull(offsets[12]);
  object.smokelessTobacco = reader.readString(offsets[13]);
  object.state = reader.readString(offsets[14]);
  object.synced = reader.readBool(offsets[15]);
  return object;
}

P _habitScreeningEntryIsarDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readStringList(offset) ?? []) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readLongOrNull(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _habitScreeningEntryIsarGetId(HabitScreeningEntryIsar object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _habitScreeningEntryIsarGetLinks(
    HabitScreeningEntryIsar object) {
  return [];
}

void _habitScreeningEntryIsarAttach(
    IsarCollection<dynamic> col, Id id, HabitScreeningEntryIsar object) {
  object.id = id;
}

extension HabitScreeningEntryIsarQueryWhereSort
    on QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QWhere> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension HabitScreeningEntryIsarQueryWhere on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QWhereClause> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterWhereClause> idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterWhereClause> idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

extension HabitScreeningEntryIsarQueryFilter on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QFilterCondition> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> ageEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'age',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'alcohol',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      alcoholContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      alcoholMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'alcohol',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcohol',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'alcohol',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'alcoholFrequency',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'alcoholFrequency',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcoholFrequency',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'alcoholFrequency',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'alcoholFrequency',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> alcoholFrequencyBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'alcoholFrequency',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'arecaNut',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      arecaNutContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      arecaNutMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'arecaNut',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'arecaNut',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> arecaNutIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'arecaNut',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cigaretteBidi',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      cigaretteBidiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      cigaretteBidiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cigaretteBidi',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cigaretteBidi',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> cigaretteBidiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cigaretteBidi',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'district',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      districtContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      districtMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'district',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'district',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> districtIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'district',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'gender',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      genderContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      genderMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'gender',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gender',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> genderIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'gender',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'imagePaths',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      imagePathsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      imagePathsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'imagePaths',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imagePaths',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'imagePaths',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> imagePathsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'imagePaths',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      nameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> remoteIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'remoteId',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> remoteIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'remoteId',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> remoteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> remoteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'remoteId',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'riskLevel',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'riskLevel',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelEqualTo(
    String? value, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelGreaterThan(
    String? value, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelLessThan(
    String? value, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskLevelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'riskScore',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'riskScore',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreGreaterThan(
    int? value, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreLessThan(
    int? value, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> riskScoreBetween(
    int? lower,
    int? upper, {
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

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'smokelessTobacco',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      smokelessTobaccoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      smokelessTobaccoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'smokelessTobacco',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'smokelessTobacco',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> smokelessTobaccoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'smokelessTobacco',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'state',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      stateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
          QAfterFilterCondition>
      stateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'state',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'state',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> stateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'state',
        value: '',
      ));
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar,
      QAfterFilterCondition> syncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'synced',
        value: value,
      ));
    });
  }
}

extension HabitScreeningEntryIsarQueryObject on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QFilterCondition> {}

extension HabitScreeningEntryIsarQueryLinks on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QFilterCondition> {}

extension HabitScreeningEntryIsarQuerySortBy
    on QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QSortBy> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByAlcoholFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByArecaNut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByArecaNutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByCigaretteBidi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByCigaretteBidiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByDistrict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByDistrictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByGender() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByGenderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortBySmokelessTobacco() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortBySmokelessTobaccoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortByStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      sortBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension HabitScreeningEntryIsarQuerySortThenBy on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QSortThenBy> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByAlcoholFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByArecaNut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByArecaNutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByCigaretteBidi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByCigaretteBidiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByDistrict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByDistrictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByGender() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByGenderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRemoteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRemoteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remoteId', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenBySmokelessTobacco() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenBySmokelessTobaccoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenByStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.desc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QAfterSortBy>
      thenBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension HabitScreeningEntryIsarQueryWhereDistinct on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct> {
  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'age');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByAlcohol({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alcohol', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alcoholFrequency');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByArecaNut({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'arecaNut', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByCigaretteBidi({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cigaretteBidi',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByDistrict({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'district', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByGender({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'gender', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByImagePaths() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'imagePaths');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByRemoteId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remoteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByRiskLevel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskLevel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskScore');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctBySmokelessTobacco({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'smokelessTobacco',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctByState({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'state', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, HabitScreeningEntryIsar, QDistinct>
      distinctBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'synced');
    });
  }
}

extension HabitScreeningEntryIsarQueryProperty on QueryBuilder<
    HabitScreeningEntryIsar, HabitScreeningEntryIsar, QQueryProperty> {
  QueryBuilder<HabitScreeningEntryIsar, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, int, QQueryOperations> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'age');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      alcoholProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alcohol');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, int?, QQueryOperations>
      alcoholFrequencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alcoholFrequency');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      arecaNutProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'arecaNut');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      cigaretteBidiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cigaretteBidi');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      districtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'district');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      genderProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'gender');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, List<String>, QQueryOperations>
      imagePathsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'imagePaths');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String?, QQueryOperations>
      remoteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remoteId');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String?, QQueryOperations>
      riskLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskLevel');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, int?, QQueryOperations>
      riskScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskScore');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      smokelessTobaccoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'smokelessTobacco');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, String, QQueryOperations>
      stateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'state');
    });
  }

  QueryBuilder<HabitScreeningEntryIsar, bool, QQueryOperations>
      syncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'synced');
    });
  }
}
