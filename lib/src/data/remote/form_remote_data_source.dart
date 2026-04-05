import 'dart:convert';
import 'dart:io';

import 'package:tanuh_poc/src/config/app_config.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';

class FormRemoteDataSource {
  FormRemoteDataSource({
    this.baseUrl = AppConfig.apiBaseUrl,
    HttpClient? httpClient,
  }) : _httpClient = httpClient ?? HttpClient();

  final String baseUrl;
  final HttpClient _httpClient;

  Future<FormEntry> createFormEntry(FormEntry entry) async {
    switch (entry.formType) {
      case 'form1':
        return _createHabitEntry(entry);
      case 'form2':
        return _createReproductiveEntry(entry);
      case 'form3':
        return _createPhq9Entry(entry);
      default:
        throw UnsupportedError('Unsupported form type: ${entry.formType}');
    }
  }

  Future<FormEntry> _createHabitEntry(FormEntry entry) async {
    final body = {
      'RequestInfo': _requestInfo(),
      'HabitScreeningApplications': [
        {
          'id': _stringId(entry.id),
          'tenantId': _tenantId(entry),
          'applicationNumber': _applicationNumber(entry),
          'name': entry.name,
          'age': entry.age,
          'gender': entry.gender.name,
          'state': entry.state,
          'district': entry.district,
          'habitHistory': _habitHistory(entry),
          'alcoholFrequency': entry.alcoholFrequency?.toString() ?? '0',
          'photoFileIds': entry.imagePaths,
          'riskLevel': entry.riskLevel ?? 'Low',
          'riskScore': entry.riskScore ?? 0,
          'auditDetails': _auditDetails(entry),
        },
      ],
    };
    final response = await _postJson(
      '/three-forms/health-screening/habit/v1/_create',
      body,
    );
    final items = (response['HabitScreeningApplications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry.copyWith(synced: true);
    }
    return _mapHabitResponse(
      items.first as Map<String, dynamic>,
      fallback: entry,
    );
  }

  Future<FormEntry> _createReproductiveEntry(FormEntry entry) async {
    final body = {
      'RequestInfo': _requestInfo(),
      'ReproductiveRiskApplications': [
        {
          'id': _stringId(entry.id),
          'tenantId': _tenantId(entry),
          'applicationNumber': _applicationNumber(entry),
          'age': entry.age,
          'ageAtFirstPeriod': entry.ageAtFirstPeriod ?? 0,
          'irregularPeriods': entry.irregularPeriods ?? false,
          'ageAtFirstChildbirth': entry.ageAtFirstChildbirth ?? 0,
          'breastfeedingHistory': entry.breastfeedingHistory ?? '',
          'familyHistory': (entry.familyHistory ?? false).toString(),
          'ethnicity': entry.ethnicity ?? '',
          'riskScore': entry.riskScore ?? 0,
          'auditDetails': _auditDetails(entry),
        },
      ],
    };
    final response = await _postJson(
      '/three-forms/health-screening/reproductive/v1/_create',
      body,
    );
    final items =
        (response['ReproductiveRiskApplications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry.copyWith(synced: true);
    }
    return _mapReproductiveResponse(
      items.first as Map<String, dynamic>,
      fallback: entry,
    );
  }

  Future<FormEntry> _createPhq9Entry(FormEntry entry) async {
    final body = {
      'RequestInfo': _requestInfo(),
      'Phq9Applications': [
        {
          'id': _stringId(entry.id),
          'tenantId': _tenantId(entry),
          'applicationNumber': _applicationNumber(entry),
          'scores': entry.phq9Answers,
          'totalScore': entry.phq9TotalScore ?? 0,
          'auditDetails': _auditDetails(entry),
        },
      ],
    };
    final response = await _postJson(
      '/three-forms/health-screening/phq9/v1/_create',
      body,
    );
    final items = (response['Phq9Applications'] as List?) ?? const [];
    if (items.isEmpty) {
      return entry.copyWith(synced: true);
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
    request.add(utf8.encode(jsonEncode(body)));
    final response = await request.close();
    final responseText = await response.transform(utf8.decoder).join();
    if (response.statusCode < 200 || response.statusCode >= 300) {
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

  Map<String, dynamic> _requestInfo() {
    final now = DateTime.now().millisecondsSinceEpoch;
    return {
      'apiId': 'tanuh-flutter',
      'ver': '1.0',
      'ts': now,
      'msgId': 'msg-$now',
      'correlationId': 'corr-$now',
    };
  }

  Map<String, dynamic> _auditDetails(FormEntry entry) {
    final ts = entry.createdAt.millisecondsSinceEpoch;
    return {
      'createdBy': 'mobile-user',
      'lastModifiedBy': 'mobile-user',
      'createdTime': ts,
      'lastModifiedTime': ts,
    };
  }

  List<String> _habitHistory(FormEntry entry) {
    final history = <String>[];
    if (entry.cigaretteBidi != HabitStatus.never) history.add('cigaretteBidi');
    if (entry.smokelessTobacco != HabitStatus.never) {
      history.add('smokelessTobacco');
    }
    if (entry.arecaNut != HabitStatus.never) history.add('arecaNut');
    if (entry.alcohol != HabitStatus.never) history.add('alcohol');
    return history;
  }

  String _tenantId(FormEntry entry) {
    final sanitizedState =
        entry.state.toLowerCase().replaceAll(RegExp(r'\s+'), '-');
    return 'in.$sanitizedState';
  }

  String _applicationNumber(FormEntry entry) {
    return 'APP-${entry.formType.toUpperCase()}-${entry.createdAt.millisecondsSinceEpoch}';
  }

  String _stringId(int? value) => value?.toString() ?? '';

  FormEntry _mapHabitResponse(
    Map<String, dynamic> payload, {
    required FormEntry fallback,
  }) {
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
      synced: true,
    );
  }

  FormEntry _mapReproductiveResponse(
    Map<String, dynamic> payload, {
    required FormEntry fallback,
  }) {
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
          _asBool(payload['familyHistory']) ?? fallback.familyHistory,
      ethnicity: _asString(payload['ethnicity']) ?? fallback.ethnicity,
      riskScore: _asInt(payload['riskScore']) ?? fallback.riskScore,
      synced: true,
    );
  }

  FormEntry _mapPhq9Response(
    Map<String, dynamic> payload, {
    required FormEntry fallback,
  }) {
    return fallback.copyWith(
      phq9Answers: _asIntList(payload['scores']) ?? fallback.phq9Answers,
      phq9TotalScore: _asInt(payload['totalScore']) ?? fallback.phq9TotalScore,
      synced: true,
    );
  }

  int? _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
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
