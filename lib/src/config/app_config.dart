class AppConfig {
  static const String apiBaseUrl = 'https://dfsdev.beehyv.com';

  /// Habit create — `RequestInfo` matches shared Postman/curl (everything hardcoded).
  static final Map<String, dynamic> habitRequestInfo = {
    'apiId': 'habit-service',
    'ver': '1.0',
    'ts': 1712150400000,
    'action': 'CREATE',
    'did': 'device-123',
    'key': 'abc123key',
    'msgId': 'msg-001',
    'authToken': 'token-xyz',
    'correlationId': 'corr-001',
    'plainAccessRequest': {
      'recordId': 'HS-REC-001',
      'plainRequestFields': ['name', 'age', 'habitHistory'],
    },
    'userInfo': {
      'id': 101,
      'userName': 'pavan.k',
      'name': 'Pavan Kumar',
      'type': 'EMPLOYEE',
      'mobileNumber': '9876543210',
      'emailId': 'pavan@example.com',
      'roles': [
        {
          'id': 1,
          'name': 'Health Worker',
          'code': 'HW',
          'tenantId': 'ap.health',
        },
      ],
      'tenantId': 'ap.health',
      'uuid': '550e8400-e29b-41d4-a716-446655440000',
    },
  };

  /// Reproductive create — `RequestInfo` matches shared Postman/curl.
  static final Map<String, dynamic> reproductiveRequestInfo = {
    'apiId': 'health-service',
    'ver': '1.0',
    'ts': 1712234567890,
    'action': 'CREATE',
    'did': 'device-12345',
    'key': 'api-key-xyz',
    'msgId': 'msg-001',
    'authToken': 'token-abc-123',
    'correlationId': 'corr-789',
    'plainAccessRequest': {
      'recordId': 'rec-456',
      'plainRequestFields': ['name', 'age', 'riskScore'],
    },
    'userInfo': {
      'id': 101,
      'userName': 'pavan.kumar',
      'name': 'Pavan Kumar',
      'type': 'EMPLOYEE',
      'mobileNumber': '9876543210',
      'emailId': 'pavan.kumar@example.com',
      'roles': [
        {
          'id': 1,
          'name': 'Health Admin',
          'code': 'HEALTH_ADMIN',
          'tenantId': 'ap.health',
        },
      ],
      'tenantId': 'ap.health',
      'uuid': '550e8400-e29b-41d4-a716-446655440000',
    },
  };

  /// PHQ-9 create — `RequestInfo` matches shared Postman/curl.
  static final Map<String, dynamic> phq9RequestInfo = {
    'apiId': 'health-service',
    'ver': '1.0',
    'ts': 1712158200000,
    'action': 'CREATE',
    'did': 'device-123',
    'key': 'abcd1234',
    'msgId': 'msg-001',
    'authToken': 'token-xyz',
    'correlationId': 'corr-001',
    'plainAccessRequest': {
      'recordId': 'rec-789',
      'plainRequestFields': ['name', 'age', 'scores'],
    },
    'userInfo': {
      'id': 101,
      'userName': 'pavan123',
      'name': 'Pavan Kumar',
      'type': 'EMPLOYEE',
      'mobileNumber': '9876543210',
      'emailId': 'pavan.kumar@example.com',
      'roles': [
        {
          'id': 1,
          'name': 'Health Officer',
          'code': 'HO',
          'tenantId': 'ap.health',
        },
      ],
      'tenantId': 'ap.health',
      'uuid': '550e8400-e29b-41d4-a716-446655440000',
    },
  };
}
