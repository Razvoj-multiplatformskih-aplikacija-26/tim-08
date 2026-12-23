import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

final baseUrl = Platform.environment['API_BASE_URL'] ?? 'http://localhost:8080';

Future<({int status, String body})> _send(
  String method,
  String path, {
  String? token,
  String? idempotencyKey,
  Map<String, Object?>? jsonBody,
}) async {
  final client = HttpClient();
  try {
    final uri = Uri.parse('$baseUrl$path');
    final request = await client.openUrl(method, uri);
    if (token != null) {
      request.headers.set('Authorization', 'Bearer $token');
    }
    if (idempotencyKey != null) {
      request.headers.set('Idempotency-Key', idempotencyKey);
    }
    if (jsonBody != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(jsonBody));
    }
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    return (status: response.statusCode, body: body);
  } finally {
    client.close();
  }
}

void main() {
  // Postavi ove vrednosti preko environment promenljivih ili zameni sa seed podacima
  final tokenHost = Platform.environment['TEST_HOST_TOKEN'] ?? '';
  final tokenUserA = Platform.environment['TEST_USER_A_TOKEN'] ?? '';
  final tokenUserB = Platform.environment['TEST_USER_B_TOKEN'] ?? '';

  group('KT3 Stavka 3 - Sukob i ista namera', () {
    test('Ista namera: dva otkazivanja iste prijave daju isti ishod (204)', () async {
      final regId = Platform.environment['TEST_CANCEL_REG_ID'];
      if (tokenUserA.isEmpty || regId == null) {
        markTestSkipped('Postavi TEST_USER_A_TOKEN i TEST_CANCEL_REG_ID');
        return;
      }

      final key = 'cancel-test-${DateTime.now().microsecondsSinceEpoch}';

      final r1 = await _send(
        'DELETE',
        '/api/v1/registrations/$regId',
        token: tokenUserA,
        idempotencyKey: key,
      );
      expect(r1.status, 204);

      final r2 = await _send(
        'DELETE',
        '/api/v1/registrations/$regId',
        token: tokenUserA,
        idempotencyKey: key,
      );
      expect(r2.status, 204);
    });

    test('Sukob (first-writer-wins): dupla recenzija vraća 409', () async {
      final eventId = Platform.environment['TEST_COMPLETED_EVENT_ID'];
      if (tokenUserA.isEmpty || eventId == null) {
        markTestSkipped('Postavi TEST_USER_A_TOKEN i TEST_COMPLETED_EVENT_ID');
        return;
      }

      final now = DateTime.now().microsecondsSinceEpoch;
      final r1 = await _send(
        'POST',
        '/api/v1/events/$eventId/reviews',
        token: tokenUserA,
        idempotencyKey: 'review-k1-$now',
        jsonBody: {'rating': 5, 'comment': 'Odličan događaj, sve preporuke!'},
      );
      expect(r1.status, 201);

      final r2 = await _send(
        'POST',
        '/api/v1/events/$eventId/reviews',
        token: tokenUserA,
        idempotencyKey: 'review-k2-$now',
        jsonBody: {'rating': 3, 'comment': 'Drugi pokušaj sa novim ključem.'},
      );
      expect(r2.status, 409);
      expect(r2.body, contains('DUPLICATE_REVIEW'));
    });

    test('Idempotency konflikt: isti ključ sa različitim telom vraća 409', () async {
      final eventId = Platform.environment['TEST_COMPLETED_EVENT_ID_2'];
      if (tokenUserB.isEmpty || eventId == null) {
        markTestSkipped('Postavi TEST_USER_B_TOKEN i TEST_COMPLETED_EVENT_ID_2');
        return;
      }

      final key = 'review-conflict-${DateTime.now().microsecondsSinceEpoch}';
      final originalBody = {'rating': 5, 'comment': 'Prva verzija recenzije.'};
      final results = await Future.wait([
        for (var i = 0; i < 2; i++)
          _send(
            'POST',
            '/api/v1/events/$eventId/reviews',
            token: tokenUserB,
            idempotencyKey: key,
            jsonBody: originalBody,
          ),
      ]);
      expect(results[0].status, 201);
      expect(results[1].status, 201);
      expect(results[1].body, results[0].body);

      final r2 = await _send(
        'POST',
        '/api/v1/events/$eventId/reviews',
        token: tokenUserB,
        idempotencyKey: key,
        jsonBody: {'rating': 1, 'comment': 'Izmenjeno telo sa istim ključem.'},
      );
      expect(r2.status, 409);
      expect(r2.body, contains('IDEMPOTENCY_CONFLICT'));
    });

    test('Sukob: smanjenje kapaciteta ispod aktivnih prijava vraća 409', () async {
      final eventId = Platform.environment['TEST_CAPACITY_EVENT_ID'];
      if (tokenHost.isEmpty || eventId == null) {
        markTestSkipped('Postavi TEST_HOST_TOKEN i TEST_CAPACITY_EVENT_ID');
        return;
      }

      final r = await _send(
        'PATCH',
        '/api/v1/events/$eventId/capacity',
        token: tokenHost,
        jsonBody: {'capacity': 1},
      );
      expect(r.status, 409);
    });
  });
}
