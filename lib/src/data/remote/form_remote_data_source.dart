import 'dart:convert';
import 'dart:io';

import 'package:tanuh_poc/src/config/app_config.dart';
import 'package:tanuh_poc/src/data/models/form_enums.dart';
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';

class FormRemoteDataSource {
  FormRemoteDataSource({
    this.baseUrl = AppConfig.apiBaseUrl,
    HttpClient? httpClient,
  }) : _httpClient = httpClient ?? HttpClient();

  final String baseUrl;
  final HttpClient _httpClient;

  Future<HabitScreeningEntry> createHabitEntry(HabitScreeningEntry entry) async {
    final body = {
      'RequestInfo': AppConfig.habitRequestInfo,
      'HabitScreeningApplications': [
        {
          'id': 'HS-APP-001',
          'tenantId': 'ap.health',
          'applicationNumber': 'APP-2026-0001',
          'name': entry.name,
          'age': entry.age,
          'gender': _genderApi(entry.gender),
          'state': entry.state,
          'district': entry.district,
          'habitHistory': _habitHistory(entry),
          'alcoholFrequency': _alcoholFrequencyLabel(entry),
          'photoFileIds': entry.imagePaths,
          'riskLevel': entry.riskLevel ?? 'Low',
          'riskScore': entry.riskScore ?? 0,
          'auditDetails': {
            'createdBy': 'pavan.k',
            'lastModifiedBy': 'pavan.k',
            'createdTime': 1712150400000,
            'lastModifiedTime': 1712150400000,
          },
        },
      ],
    };
    final response = await _postJson(
      '/health-screening-service/habit/v1/_create',
      body,
    );
    final items = (response['HabitScreeningApplications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry;
    }
    return _mapHabitResponse(
      items.first as Map<String, dynamic>,
      fallback: entry,
    );
  }

  Future<ReproductiveRiskEntry> createReproductiveEntry(
    ReproductiveRiskEntry entry,
  ) async {
    final body = {
      'RequestInfo': AppConfig.reproductiveRequestInfo,
      'ReproductiveRiskApplications': [
        {
          'id': 'rr-001',
          'tenantId': 'ap.health',
          'applicationNumber': 'RR-2026-0001',
          'age': entry.age,
          'ageAtFirstPeriod': entry.ageAtFirstPeriod,
          'irregularPeriods': entry.irregularPeriods,
          'ageAtFirstChildbirth': entry.ageAtFirstChildbirth ?? 0,
          'breastfeedingHistory': entry.breastfeedingHistory,
          'familyHistory': _familyHistoryApiText(entry),
          'ethnicity': entry.ethnicity,
          'riskScore': entry.riskScore,
          'auditDetails': {
            'createdBy': 'pavan.kumar',
            'lastModifiedBy': 'pavan.kumar',
            'createdTime': 1712234567890,
            'lastModifiedTime': 1712234567890,
          },
        },
      ],
    };
    final response = await _postJson(
      '/health-screening-service/reproductive/v1/_create',
      body,
    );
    final items =
        (response['ReproductiveRiskApplications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry;
    }
    return _mapReproductiveResponse(
      items.first as Map<String, dynamic>,
      fallback: entry,
    );
  }

  Future<Phq9Entry> createPhq9Entry(Phq9Entry entry) async {
    final body = {
      'RequestInfo': AppConfig.phq9RequestInfo,
      'Phq9Applications': [
        {
          'id': 'phq9-001',
          'tenantId': 'ap.health',
          'applicationNumber': 'PHQ9-2026-0001',
          'scores': entry.scores,
          'totalScore': entry.totalScore,
          'auditDetails': {
            'createdBy': 'pavan123',
            'lastModifiedBy': 'pavan123',
            'createdTime': 1712158200000,
            'lastModifiedTime': 1712158300000,
          },
        },
      ],
    };
    final response = await _postJson(
      '/health-screening-service/phq9/v1/_create',
      body,
    );
    final items = (response['Phq9Applications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry;
    }
    return _mapPhq9Response(
      items.first as Map<String, dynamic>,
      fallback: entry,
    );
  }

  Future<Map<String, dynamic>> _postJson(
    String path,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$baseUrl$path');
    final request = await _httpClient.postUrl(uri);
    request.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
    request.headers.set(HttpHeaders.acceptHeader, '*/*');
    request.add(utf8.encode(jsonEncode(body)));
    final response = await request.close();
    final responseText = await response.transform(utf8.decoder).join();
    if (response.statusCode != 200) {
      throw HttpException(
        'API request failed for $path (${response.statusCode}): $responseText',
      );
    }
    if (responseText.trim().isEmpty) {
      return <String, dynamic>{};
    }
    final parsed = jsonDecode(responseText);
    if (parsed is! Map<String, dynamic>) {
      return <String, dynamic>{};
    }
    return parsed;
  }

  List<String> _habitHistory(HabitScreeningEntry entry) {
    final history = <String>[];
    if (entry.cigaretteBidi != HabitStatus.never ||
        entry.smokelessTobacco != HabitStatus.never) {
      history.add('Smoking');
    }
    if (entry.arecaNut != HabitStatus.never) {
      history.add('Areca nut');
    }
    if (entry.alcohol != HabitStatus.never) {
      history.add('Alcohol');
    }
    return history;
  }

  String _familyHistoryApiText(ReproductiveRiskEntry entry) {
    if (entry.familyHistory) {
      return 'Mother had breast cancer';
    }
    return 'No family history indicated';
  }

  String _genderApi(Gender g) {
    switch (g) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
      case Gender.other:
        return 'Other';
    }
  }

  String _alcoholFrequencyLabel(HabitScreeningEntry entry) {
    if (entry.alcohol == HabitStatus.never) {
      return 'None';
    }
    final d = entry.alcoholFrequency ?? 0;
    if (d <= 0) {
      return 'Occasionally';
    }
    if (d >= 7) {
      return 'Daily';
    }
    return '$d days/week';
  }

  HabitScreeningEntry _mapHabitResponse(
    Map<String, dynamic> payload, {
    required HabitScreeningEntry fallback,
  }) {
    final rid = _asString(payload['id']);
    if (rid == null || rid.isEmpty) {
      return fallback;
    }
    return fallback.copyWith(
      name: _asString(payload['name']) ?? fallback.name,
      age: _asInt(payload['age']) ?? fallback.age,
      state: _asString(payload['state']) ?? fallback.state,
      district: _asString(payload['district']) ?? fallback.district,
      riskLevel: _asString(payload['riskLevel']) ?? fallback.riskLevel,
      riskScore: _asInt(payload['riskScore']) ?? fallback.riskScore,
      imagePaths: ((payload['photoFileIds'] as List?) ?? fallback.imagePaths)
          .map((item) => item.toString())
          .toList(),
      remoteId: rid,
      synced: true,
    );
  }

  ReproductiveRiskEntry _mapReproductiveResponse(
    Map<String, dynamic> payload, {
    required ReproductiveRiskEntry fallback,
  }) {
    final rid = _asString(payload['id']);
    if (rid == null || rid.isEmpty) {
      return fallback;
    }
    return fallback.copyWith(
      age: _asInt(payload['age']) ?? fallback.age,
      ageAtFirstPeriod:
          _asInt(payload['ageAtFirstPeriod']) ?? fallback.ageAtFirstPeriod,
      irregularPeriods:
          _asBool(payload['irregularPeriods']) ?? fallback.irregularPeriods,
      ageAtFirstChildbirth: _asInt(payload['ageAtFirstChildbirth']) ??
          fallback.ageAtFirstChildbirth,
      breastfeedingHistory: _asString(payload['breastfeedingHistory']) ??
          fallback.breastfeedingHistory,
      familyHistory:
          _familyHistoryFromPayload(payload['familyHistory']) ??
              fallback.familyHistory,
      ethnicity: _asString(payload['ethnicity']) ?? fallback.ethnicity,
      riskScore: _asInt(payload['riskScore']) ?? fallback.riskScore,
      riskLevel: _asString(payload['riskLevel']) ?? fallback.riskLevel,
      remoteId: rid,
      synced: true,
    );
  }

  bool? _familyHistoryFromPayload(dynamic value) {
    if (value is bool) return value;
    if (value is String) {
      final l = value.toLowerCase();
      if (l.contains('mother') || l.contains('breast')) return true;
      if (l.contains('no family') || l.contains('none')) return false;
    }
    return null;
  }

  Phq9Entry _mapPhq9Response(
    Map<String, dynamic> payload, {
    required Phq9Entry fallback,
  }) {
    final rid = _asString(payload['id']);
    if (rid == null || rid.isEmpty) {
      return fallback;
    }
    return fallback.copyWith(
      scores: _asIntList(payload['scores']) ?? fallback.scores,
      totalScore: _asInt(payload['totalScore']) ?? fallback.totalScore,
      severity: _asString(payload['severity']) ?? fallback.severity,
      remoteId: rid,
      synced: true,
    );
  }

  int? _asInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.round();
    if (value is num) return value.round();
    if (value is String) return int.tryParse(value);
    return null;
  }

  String? _asString(dynamic value) {
    if (value == null) return null;
    return value.toString();
  }

  bool? _asBool(dynamic value) {
    if (value is bool) return value;
    if (value is String) {
      final lowered = value.toLowerCase();
      if (lowered == 'true' || lowered == 'yes') return true;
      if (lowered == 'false' || lowered == 'no') return false;
    }
    return null;
  }

  List<int>? _asIntList(dynamic value) {
    if (value is! List) {
      return null;
    }
    final parsed = <int>[];
    for (final item in value) {
      final intValue = _asInt(item);
      if (intValue != null) {
        parsed.add(intValue);
      }
    }
    return parsed;
  }
}
