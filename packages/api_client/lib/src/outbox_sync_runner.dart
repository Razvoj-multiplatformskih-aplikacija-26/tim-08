import 'package:domain/domain.dart';

import 'api_http_client.dart';

final class OutboxSyncRunner {
  OutboxSyncRunner({
    required this.client,
    required this.store,
    required this.policy,
    this.onRejected,
    this.onAfterRejections,
  });

  final ApiClient client;
  final OfflineDogadjajRepository store;
  final OutboxRetryPolicy policy;
  final void Function(OutboxStavka stavka, String razlog)? onRejected;
  final Future<void> Function(KorisnikId vlasnikId)? onAfterRejections;

  bool _running = false;

  Future<void> flushForUser(KorisnikId vlasnikId, {DateTime? now}) async {
    if (_running || !client.hasSession) return;
    _running = true;
    final clock = (now ?? DateTime.now()).toUtc();
    var hadRejection = false;

    try {
      final batch = await store.spremneStavkeZaSlanje(vlasnikId, sada: clock);
      for (final item in batch) {
        await store.oznaciUSlanju(item.id);
        try {
          await client.sendIdempotent(
            method: item.metod,
            path: item.putanja,
            idempotencyKey: item.idempotencyKey,
            bodyJson: item.payloadJson.isEmpty ? null : item.payloadJson,
          );
          await store.obrisiPoslatuStavku(item.id);
        } on ApiHttpException catch (err) {
          final status = err.error.details['status'] as int?;
          final isNetworkOrServer = err.error.code == 'SERVER_UNAVAILABLE' ||
              (status != null && status >= 500);
          final nextAttempt = item.brojPokusaja + 1;

          if (policy.shouldRetry(
            attemptCount: nextAttempt,
            isNetworkOrServerError: isNetworkOrServer,
            httpStatus: status,
          )) {
            await store.zakaziPonovniPokusaj(
              stavkaId: item.id,
              brojPokusaja: nextAttempt,
              sledeciPokusaj: clock.add(policy.delayForAttempt(nextAttempt)),
              kodGreske: err.error.code,
            );
          } else {
            hadRejection = true;
            final razlog = err.error.code;
            await store.oznaciOdbijenu(
              stavkaId: item.id,
              kodGreske: err.error.code,
              razlog: razlog,
            );
            await store.zabeleziOdbijenuOperaciju(
              stavka: item,
              kodGreske: err.error.code,
              razlog: razlog,
            );
            onRejected?.call(item, razlog);
          }
        }
      }

      if (hadRejection && onAfterRejections != null) {
        await onAfterRejections!(vlasnikId);
      }
    } finally {
      _running = false;
    }
  }
}