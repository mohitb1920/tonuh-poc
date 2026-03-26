// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_entry.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetFormEntryIsarCollection on Isar {
  IsarCollection<FormEntryIsar> get formEntryIsars => this.collection();
}

const FormEntryIsarSchema = CollectionSchema(
  name: r'FormEntryIsar',
  id: 3753202844977852577,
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
    r'alcohol': PropertySchema(
      id: 3,
      name: r'alcohol',
      type: IsarType.string,
    ),
    r'alcoholFrequency': PropertySchema(
      id: 4,
      name: r'alcoholFrequency',
      type: IsarType.long,
    ),
    r'arecaNut': PropertySchema(
      id: 5,
      name: r'arecaNut',
      type: IsarType.string,
    ),
    r'breastfeedingHistory': PropertySchema(
      id: 6,
      name: r'breastfeedingHistory',
      type: IsarType.string,
    ),
    r'cigaretteBidi': PropertySchema(
      id: 7,
      name: r'cigaretteBidi',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 8,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'district': PropertySchema(
      id: 9,
      name: r'district',
      type: IsarType.string,
    ),
    r'ethnicity': PropertySchema(
      id: 10,
      name: r'ethnicity',
      type: IsarType.string,
    ),
    r'familyHistory': PropertySchema(
      id: 11,
      name: r'familyHistory',
      type: IsarType.bool,
    ),
    r'formType': PropertySchema(
      id: 12,
      name: r'formType',
      type: IsarType.string,
    ),
    r'gender': PropertySchema(
      id: 13,
      name: r'gender',
      type: IsarType.string,
    ),
    r'imagePaths': PropertySchema(
      id: 14,
      name: r'imagePaths',
      type: IsarType.stringList,
    ),
    r'irregularPeriods': PropertySchema(
      id: 15,
      name: r'irregularPeriods',
      type: IsarType.bool,
    ),
    r'name': PropertySchema(
      id: 16,
      name: r'name',
      type: IsarType.string,
    ),
    r'phq9Answers': PropertySchema(
      id: 17,
      name: r'phq9Answers',
      type: IsarType.longList,
    ),
    r'phq9Severity': PropertySchema(
      id: 18,
      name: r'phq9Severity',
      type: IsarType.string,
    ),
    r'phq9TotalScore': PropertySchema(
      id: 19,
      name: r'phq9TotalScore',
      type: IsarType.long,
    ),
    r'riskLevel': PropertySchema(
      id: 20,
      name: r'riskLevel',
      type: IsarType.string,
    ),
    r'riskScore': PropertySchema(
      id: 21,
      name: r'riskScore',
      type: IsarType.long,
    ),
    r'smokelessTobacco': PropertySchema(
      id: 22,
      name: r'smokelessTobacco',
      type: IsarType.string,
    ),
    r'state': PropertySchema(
      id: 23,
      name: r'state',
      type: IsarType.string,
    ),
    r'synced': PropertySchema(
      id: 24,
      name: r'synced',
      type: IsarType.bool,
    )
  },
  estimateSize: _formEntryIsarEstimateSize,
  serialize: _formEntryIsarSerialize,
  deserialize: _formEntryIsarDeserialize,
  deserializeProp: _formEntryIsarDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _formEntryIsarGetId,
  getLinks: _formEntryIsarGetLinks,
  attach: _formEntryIsarAttach,
  version: '3.1.0+1',
);

int _formEntryIsarEstimateSize(
  FormEntryIsar object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.alcohol.length * 3;
  bytesCount += 3 + object.arecaNut.length * 3;
  {
    final value = object.breastfeedingHistory;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.cigaretteBidi.length * 3;
  bytesCount += 3 + object.district.length * 3;
  {
    final value = object.ethnicity;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.formType.length * 3;
  bytesCount += 3 + object.gender.length * 3;
  bytesCount += 3 + object.imagePaths.length * 3;
  {
    for (var i = 0; i < object.imagePaths.length; i++) {
      final value = object.imagePaths[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.phq9Answers.length * 8;
  {
    final value = object.phq9Severity;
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

void _formEntryIsarSerialize(
  FormEntryIsar object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.age);
  writer.writeLong(offsets[1], object.ageAtFirstChildbirth);
  writer.writeLong(offsets[2], object.ageAtFirstPeriod);
  writer.writeString(offsets[3], object.alcohol);
  writer.writeLong(offsets[4], object.alcoholFrequency);
  writer.writeString(offsets[5], object.arecaNut);
  writer.writeString(offsets[6], object.breastfeedingHistory);
  writer.writeString(offsets[7], object.cigaretteBidi);
  writer.writeDateTime(offsets[8], object.createdAt);
  writer.writeString(offsets[9], object.district);
  writer.writeString(offsets[10], object.ethnicity);
  writer.writeBool(offsets[11], object.familyHistory);
  writer.writeString(offsets[12], object.formType);
  writer.writeString(offsets[13], object.gender);
  writer.writeStringList(offsets[14], object.imagePaths);
  writer.writeBool(offsets[15], object.irregularPeriods);
  writer.writeString(offsets[16], object.name);
  writer.writeLongList(offsets[17], object.phq9Answers);
  writer.writeString(offsets[18], object.phq9Severity);
  writer.writeLong(offsets[19], object.phq9TotalScore);
  writer.writeString(offsets[20], object.riskLevel);
  writer.writeLong(offsets[21], object.riskScore);
  writer.writeString(offsets[22], object.smokelessTobacco);
  writer.writeString(offsets[23], object.state);
  writer.writeBool(offsets[24], object.synced);
}

FormEntryIsar _formEntryIsarDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = FormEntryIsar();
  object.age = reader.readLong(offsets[0]);
  object.ageAtFirstChildbirth = reader.readLongOrNull(offsets[1]);
  object.ageAtFirstPeriod = reader.readLongOrNull(offsets[2]);
  object.alcohol = reader.readString(offsets[3]);
  object.alcoholFrequency = reader.readLongOrNull(offsets[4]);
  object.arecaNut = reader.readString(offsets[5]);
  object.breastfeedingHistory = reader.readStringOrNull(offsets[6]);
  object.cigaretteBidi = reader.readString(offsets[7]);
  object.createdAt = reader.readDateTime(offsets[8]);
  object.district = reader.readString(offsets[9]);
  object.ethnicity = reader.readStringOrNull(offsets[10]);
  object.familyHistory = reader.readBoolOrNull(offsets[11]);
  object.formType = reader.readString(offsets[12]);
  object.gender = reader.readString(offsets[13]);
  object.id = id;
  object.imagePaths = reader.readStringList(offsets[14]) ?? [];
  object.irregularPeriods = reader.readBoolOrNull(offsets[15]);
  object.name = reader.readString(offsets[16]);
  object.phq9Answers = reader.readLongList(offsets[17]) ?? [];
  object.phq9Severity = reader.readStringOrNull(offsets[18]);
  object.phq9TotalScore = reader.readLongOrNull(offsets[19]);
  object.riskLevel = reader.readStringOrNull(offsets[20]);
  object.riskScore = reader.readLongOrNull(offsets[21]);
  object.smokelessTobacco = reader.readString(offsets[22]);
  object.state = reader.readString(offsets[23]);
  object.synced = reader.readBool(offsets[24]);
  return object;
}

P _formEntryIsarDeserializeProp<P>(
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
      return (reader.readLongOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLongOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readBoolOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readStringList(offset) ?? []) as P;
    case 15:
      return (reader.readBoolOrNull(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readLongList(offset) ?? []) as P;
    case 18:
      return (reader.readStringOrNull(offset)) as P;
    case 19:
      return (reader.readLongOrNull(offset)) as P;
    case 20:
      return (reader.readStringOrNull(offset)) as P;
    case 21:
      return (reader.readLongOrNull(offset)) as P;
    case 22:
      return (reader.readString(offset)) as P;
    case 23:
      return (reader.readString(offset)) as P;
    case 24:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _formEntryIsarGetId(FormEntryIsar object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _formEntryIsarGetLinks(FormEntryIsar object) {
  return [];
}

void _formEntryIsarAttach(
    IsarCollection<dynamic> col, Id id, FormEntryIsar object) {
  object.id = id;
}

extension FormEntryIsarQueryWhereSort
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QWhere> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension FormEntryIsarQueryWhere
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QWhereClause> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterWhereClause> idBetween(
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

extension FormEntryIsarQueryFilter
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QFilterCondition> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> ageEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'age',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> ageLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> ageBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ageAtFirstChildbirth',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ageAtFirstChildbirth',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageAtFirstChildbirth',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstChildbirthBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ageAtFirstPeriod',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ageAtFirstPeriod',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageAtFirstPeriod',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodGreaterThan(
    int? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodLessThan(
    int? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ageAtFirstPeriodBetween(
    int? lower,
    int? upper, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'alcohol',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'alcohol',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcohol',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'alcohol',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'alcoholFrequency',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'alcoholFrequency',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'alcoholFrequency',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      alcoholFrequencyBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'arecaNut',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'arecaNut',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'arecaNut',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      arecaNutIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'arecaNut',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'breastfeedingHistory',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'breastfeedingHistory',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryEqualTo(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryGreaterThan(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryLessThan(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'breastfeedingHistory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'breastfeedingHistory',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'breastfeedingHistory',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      breastfeedingHistoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'breastfeedingHistory',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cigaretteBidi',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cigaretteBidi',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cigaretteBidi',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      cigaretteBidiIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cigaretteBidi',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      createdAtGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      createdAtLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      createdAtBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'district',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'district',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'district',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      districtIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'district',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ethnicity',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ethnicity',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityEqualTo(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityGreaterThan(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityLessThan(
    String? value, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityBetween(
    String? lower,
    String? upper, {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'ethnicity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'ethnicity',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ethnicity',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      ethnicityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'ethnicity',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      familyHistoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'familyHistory',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      familyHistoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'familyHistory',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      familyHistoryEqualTo(bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'familyHistory',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'formType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'formType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'formType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formType',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      formTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'formType',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'gender',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'gender',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'gender',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      genderIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'gender',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      idGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> idBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'imagePaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'imagePaths',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'imagePaths',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'imagePaths',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsLengthEqualTo(int length) {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsIsEmpty() {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsIsNotEmpty() {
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsLengthLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsLengthGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      imagePathsLengthBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      irregularPeriodsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'irregularPeriods',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      irregularPeriodsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'irregularPeriods',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      irregularPeriodsEqualTo(bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'irregularPeriods',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> nameEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> nameBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phq9Answers',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'phq9Answers',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'phq9Answers',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'phq9Answers',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9AnswersLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'phq9Answers',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'phq9Severity',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'phq9Severity',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'phq9Severity',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'phq9Severity',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'phq9Severity',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phq9Severity',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9SeverityIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'phq9Severity',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'phq9TotalScore',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'phq9TotalScore',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'phq9TotalScore',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'phq9TotalScore',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'phq9TotalScore',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      phq9TotalScoreBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'phq9TotalScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'riskLevel',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'riskLevel',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'riskLevel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'riskLevel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskLevelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'riskLevel',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'riskScore',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'riskScore',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'riskScore',
        value: value,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      riskScoreBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'smokelessTobacco',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'smokelessTobacco',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'smokelessTobacco',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      smokelessTobaccoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'smokelessTobacco',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateEqualTo(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateGreaterThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateLessThan(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateBetween(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateStartsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateEndsWith(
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

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'state',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'state',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'state',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      stateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'state',
        value: '',
      ));
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterFilterCondition>
      syncedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'synced',
        value: value,
      ));
    });
  }
}

extension FormEntryIsarQueryObject
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QFilterCondition> {}

extension FormEntryIsarQueryLinks
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QFilterCondition> {}

extension FormEntryIsarQuerySortBy
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QSortBy> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAgeAtFirstChildbirthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAgeAtFirstPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByAlcoholFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByArecaNut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByArecaNutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByBreastfeedingHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByBreastfeedingHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByCigaretteBidi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByCigaretteBidiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByDistrict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByDistrictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByEthnicity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByEthnicityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByFamilyHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByFormType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formType', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByFormTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formType', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByGender() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByGenderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByIrregularPeriodsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByPhq9Severity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9Severity', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByPhq9SeverityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9Severity', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByPhq9TotalScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9TotalScore', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByPhq9TotalScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9TotalScore', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortBySmokelessTobacco() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      sortBySmokelessTobaccoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortByStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> sortBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension FormEntryIsarQuerySortThenBy
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QSortThenBy> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByAgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'age', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAgeAtFirstChildbirthDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstChildbirth', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAgeAtFirstPeriodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageAtFirstPeriod', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByAlcohol() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByAlcoholDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcohol', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByAlcoholFrequencyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'alcoholFrequency', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByArecaNut() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByArecaNutDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'arecaNut', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByBreastfeedingHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByBreastfeedingHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'breastfeedingHistory', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByCigaretteBidi() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByCigaretteBidiDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'cigaretteBidi', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByDistrict() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByDistrictDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'district', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByEthnicity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByEthnicityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ethnicity', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByFamilyHistoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'familyHistory', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByFormType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formType', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByFormTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formType', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByGender() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByGenderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'gender', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByIrregularPeriodsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'irregularPeriods', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByPhq9Severity() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9Severity', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByPhq9SeverityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9Severity', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByPhq9TotalScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9TotalScore', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByPhq9TotalScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'phq9TotalScore', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByRiskLevel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByRiskLevelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskLevel', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenByRiskScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'riskScore', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenBySmokelessTobacco() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy>
      thenBySmokelessTobaccoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'smokelessTobacco', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByState() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenByStateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'state', Sort.desc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.asc);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QAfterSortBy> thenBySyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'synced', Sort.desc);
    });
  }
}

extension FormEntryIsarQueryWhereDistinct
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> {
  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByAge() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'age');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByAgeAtFirstChildbirth() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageAtFirstChildbirth');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByAgeAtFirstPeriod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageAtFirstPeriod');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByAlcohol(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alcohol', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByAlcoholFrequency() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'alcoholFrequency');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByArecaNut(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'arecaNut', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByBreastfeedingHistory({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'breastfeedingHistory',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByCigaretteBidi(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cigaretteBidi',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByDistrict(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'district', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByEthnicity(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ethnicity', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByFamilyHistory() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'familyHistory');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByFormType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByGender(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'gender', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByImagePaths() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'imagePaths');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByIrregularPeriods() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'irregularPeriods');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByPhq9Answers() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'phq9Answers');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByPhq9Severity(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'phq9Severity', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctByPhq9TotalScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'phq9TotalScore');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByRiskLevel(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskLevel', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByRiskScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'riskScore');
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct>
      distinctBySmokelessTobacco({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'smokelessTobacco',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctByState(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'state', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<FormEntryIsar, FormEntryIsar, QDistinct> distinctBySynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'synced');
    });
  }
}

extension FormEntryIsarQueryProperty
    on QueryBuilder<FormEntryIsar, FormEntryIsar, QQueryProperty> {
  QueryBuilder<FormEntryIsar, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<FormEntryIsar, int, QQueryOperations> ageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'age');
    });
  }

  QueryBuilder<FormEntryIsar, int?, QQueryOperations>
      ageAtFirstChildbirthProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageAtFirstChildbirth');
    });
  }

  QueryBuilder<FormEntryIsar, int?, QQueryOperations>
      ageAtFirstPeriodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageAtFirstPeriod');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> alcoholProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alcohol');
    });
  }

  QueryBuilder<FormEntryIsar, int?, QQueryOperations>
      alcoholFrequencyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'alcoholFrequency');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> arecaNutProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'arecaNut');
    });
  }

  QueryBuilder<FormEntryIsar, String?, QQueryOperations>
      breastfeedingHistoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'breastfeedingHistory');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations>
      cigaretteBidiProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cigaretteBidi');
    });
  }

  QueryBuilder<FormEntryIsar, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> districtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'district');
    });
  }

  QueryBuilder<FormEntryIsar, String?, QQueryOperations> ethnicityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ethnicity');
    });
  }

  QueryBuilder<FormEntryIsar, bool?, QQueryOperations> familyHistoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'familyHistory');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> formTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formType');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> genderProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'gender');
    });
  }

  QueryBuilder<FormEntryIsar, List<String>, QQueryOperations>
      imagePathsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'imagePaths');
    });
  }

  QueryBuilder<FormEntryIsar, bool?, QQueryOperations>
      irregularPeriodsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'irregularPeriods');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<FormEntryIsar, List<int>, QQueryOperations>
      phq9AnswersProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'phq9Answers');
    });
  }

  QueryBuilder<FormEntryIsar, String?, QQueryOperations>
      phq9SeverityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'phq9Severity');
    });
  }

  QueryBuilder<FormEntryIsar, int?, QQueryOperations> phq9TotalScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'phq9TotalScore');
    });
  }

  QueryBuilder<FormEntryIsar, String?, QQueryOperations> riskLevelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskLevel');
    });
  }

  QueryBuilder<FormEntryIsar, int?, QQueryOperations> riskScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'riskScore');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations>
      smokelessTobaccoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'smokelessTobacco');
    });
  }

  QueryBuilder<FormEntryIsar, String, QQueryOperations> stateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'state');
    });
  }

  QueryBuilder<FormEntryIsar, bool, QQueryOperations> syncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'synced');
    });
  }
}
