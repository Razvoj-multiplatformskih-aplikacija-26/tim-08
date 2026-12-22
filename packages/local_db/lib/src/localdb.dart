import 'package:drift/drift.dart';
import 'package:domain/domain.dart';

part 'localdb.g.dart';

class CachedEvents extends Table {
  IntColumn get ownerUserId => integer()();
  IntColumn get eventId => integer()();
  IntColumn get hostId => integer()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get stateCode => text()();
  IntColumn get capacity => integer()();
  RealColumn get hostReputation => real()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {ownerUserId, eventId};
}

class CachedRegistrations extends Table {
  IntColumn get ownerUserId => integer()();
  IntColumn get registrationId => integer()();
  IntColumn get eventId => integer()();
  IntColumn get userId => integer()();
  TextColumn get statusCode => text()(); // ACTIVE | CANCELLED

  @override
  Set<Column> get primaryKey => {ownerUserId, registrationId};
}

class CachedReviews extends Table {
  IntColumn get ownerUserId => integer()();
  IntColumn get reviewId => integer()();
  IntColumn get eventId => integer()();
  IntColumn get authorId => integer()();
  IntColumn get rating => integer()();
  TextColumn get comment => text()();

  @override
  Set<Column> get primaryKey => {ownerUserId, reviewId};
}

class SyncState extends Table {
  IntColumn get ownerUserId => integer()();
  TextColumn get connectionStatus => text()(); // ONLINE | OFFLINE | ERROR
  DateTimeColumn get lastSuccessAt => dateTime().nullable()();
  TextColumn get lastErrorReason => text().nullable()();

  @override
  Set<Column> get primaryKey => {ownerUserId};
}

class OutboxQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ownerUserId => integer()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get operationType => text()(); // CANCEL_REGISTRATION | CREATE_REVIEW
  TextColumn get method => text()(); // POST | DELETE
  TextColumn get path => text()();
  TextColumn get payloadJson => text()();
  TextColumn get payloadHash => text()();
  TextColumn get status => text().withDefault(const Constant('PENDING'))();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()();
  TextColumn get lastErrorCode => text().nullable()();
  TextColumn get rejectedReason => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

class RejectedOperations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get ownerUserId => integer()();
  TextColumn get idempotencyKey => text().unique()();
  TextColumn get operationType => text()();
  TextColumn get errorCode => text()();
  TextColumn get reason => text()();
  DateTimeColumn get rejectedAt => dateTime()();
  BoolColumn get acknowledged => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(
  tables: [
    CachedEvents,
    CachedRegistrations,
    CachedReviews,
    SyncState,
    OutboxQueue,
    RejectedOperations,
  ],
)
class AppLocalDb extends _$AppLocalDb implements OfflineDogadjajRepository {
  AppLocalDb(super.e);

  @override
  int get schemaVersion => 2;

  @override
  Stream<List<Dogadjaj>> pratiDogadjaje(KorisnikId korisnikId) {
    final query = (select(cachedEvents)
          ..where((t) => t.ownerUserId.equals(korisnikId.value))
          ..orderBy([(t) => OrderingTerm.asc(t.eventId)]))
        .watch();
    return query.map(
      (rows) => rows
          .map(
            (r) => Dogadjaj(
              id: DogadjajId(r.eventId),
              hostId: KorisnikId(r.hostId),
              naziv: r.title,
              opis: r.description,
              stanje: _stanjeIzKoda(r.stateCode),
              kapacitet: r.capacity,
              hostReputacija: r.hostReputation,
            ),
          )
          .toList(),
    );
  }

  @override
  Stream<List<Prijava>> pratiMojePrijave(KorisnikId korisnikId) {
    final query = (select(cachedRegistrations)
          ..where((t) => t.ownerUserId.equals(korisnikId.value))
          ..orderBy([(t) => OrderingTerm.asc(t.registrationId)]))
        .watch();
    return query.map(
      (rows) => rows
          .map(
            (r) => Prijava(
              id: PrijavaId(r.registrationId),
              dogadjajId: DogadjajId(r.eventId),
              korisnikId: KorisnikId(r.userId),
              status: r.statusCode == 'CANCELLED'
                  ? StatusPrijave.otkazana
                  : StatusPrijave.aktivna,
            ),
          )
          .toList(),
    );
  }

  @override
  Stream<List<Recenzija>> pratiRecenzije(KorisnikId korisnikId) {
    final query = (select(cachedReviews)
          ..where((t) => t.ownerUserId.equals(korisnikId.value))
          ..orderBy([(t) => OrderingTerm.asc(t.reviewId)]))
        .watch();
    return query.map(
      (rows) => rows
          .map(
            (r) => Recenzija(
              id: RecenzijaId(r.reviewId),
              dogadjajId: DogadjajId(r.eventId),
              autorId: KorisnikId(r.authorId),
              ocena: r.rating,
              komentar: r.comment,
            ),
          )
          .toList(),
    );
  }

  @override
  Stream<SyncMeta> pratiSyncMeta(KorisnikId korisnikId) {
    final query = (select(syncState)
          ..where((t) => t.ownerUserId.equals(korisnikId.value)))
        .watchSingleOrNull();
    return query.map((row) {
      if (row == null) {
        return const SyncMeta(status: StatusVeze.offline);
      }
      final status = switch (row.connectionStatus) {
        'ONLINE' => StatusVeze.online,
        'ERROR' => StatusVeze.greskaOsvezavanja,
        _ => StatusVeze.offline,
      };
      return SyncMeta(
        status: status,
        poslednjeUspeh: row.lastSuccessAt,
        razlogGreske: row.lastErrorReason,
      );
    });
  }

  @override
  Stream<List<OutboxStavka>> pratiOutbox(KorisnikId korisnikId) {
    final query = (select(outboxQueue)
          ..where((t) => t.ownerUserId.equals(korisnikId.value))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
    return query.map((rows) => rows.map(_mapOutbox).toList());
  }

  @override
  Future<void> sacuvajSnapshot({
    required KorisnikId korisnikId,
    required List<Dogadjaj> dogadjaji,
    required List<Prijava> mojePrijave,
    required List<Recenzija> recenzije,
    required DateTime syncedAt,
  }) async {
    final uid = korisnikId.value;
    await transaction(() async {
      await (delete(cachedEvents)..where((t) => t.ownerUserId.equals(uid))).go();
      await (delete(cachedRegistrations)
            ..where((t) => t.ownerUserId.equals(uid)))
          .go();
      await (delete(cachedReviews)..where((t) => t.ownerUserId.equals(uid)))
          .go();

      for (final d in dogadjaji) {
        await into(cachedEvents).insert(
          CachedEventsCompanion.insert(
            ownerUserId: uid,
            eventId: d.id.value,
            hostId: d.hostId.value,
            title: d.naziv,
            description: d.opis,
            stateCode: _kodStanja(d.stanje),
            capacity: d.kapacitet,
            hostReputation: d.hostReputacija,
            updatedAt: syncedAt,
          ),
        );
      }

      for (final p in mojePrijave) {
        await into(cachedRegistrations).insert(
          CachedRegistrationsCompanion.insert(
            ownerUserId: uid,
            registrationId: p.id.value,
            eventId: p.dogadjajId.value,
            userId: p.korisnikId.value,
            statusCode: p.status == StatusPrijave.otkazana
                ? 'CANCELLED'
                : 'ACTIVE',
          ),
        );
      }

      for (final r in recenzije) {
        await into(cachedReviews).insert(
          CachedReviewsCompanion.insert(
            ownerUserId: uid,
            reviewId: r.id.value,
            eventId: r.dogadjajId.value,
            authorId: r.autorId.value,
            rating: r.ocena,
            comment: r.komentar,
          ),
        );
      }

      await into(syncState).insertOnConflictUpdate(
        SyncStateCompanion.insert(
          ownerUserId: Value(uid),
          connectionStatus: 'ONLINE',
          lastSuccessAt: Value(syncedAt),
          lastErrorReason: const Value(null),
        ),
      );
    });
  }

  @override
  Future<void> oznaciGreskuSynca(KorisnikId korisnikId, String razlog) async {
    final uid = korisnikId.value;
    final existing = await (select(syncState)
          ..where((t) => t.ownerUserId.equals(uid)))
        .getSingleOrNull();
    await into(syncState).insertOnConflictUpdate(
      SyncStateCompanion.insert(
        ownerUserId: Value(uid),
        connectionStatus: 'ERROR',
        lastSuccessAt: Value(existing?.lastSuccessAt),
        lastErrorReason: Value(razlog),
      ),
    );
  }

  @override
  Future<void> obrisiKesKorisnika(KorisnikId korisnikId) async {
    final uid = korisnikId.value;
    await transaction(() async {
      await (delete(cachedEvents)..where((t) => t.ownerUserId.equals(uid))).go();
      await (delete(cachedRegistrations)
            ..where((t) => t.ownerUserId.equals(uid)))
          .go();
      await (delete(cachedReviews)..where((t) => t.ownerUserId.equals(uid)))
          .go();
      await (delete(syncState)..where((t) => t.ownerUserId.equals(uid))).go();
    });
  }

  @override
  Future<void> otkaziPrijavuOffline({
    required KorisnikId korisnikId,
    required PrijavaId prijavaId,
    required String idempotencyKey,
    required String payloadJson,
    required String payloadHash,
  }) async {
    final uid = korisnikId.value;
    await transaction(() async {
      await into(outboxQueue).insert(
        OutboxQueueCompanion.insert(
          ownerUserId: uid,
          idempotencyKey: idempotencyKey,
          operationType: 'CANCEL_REGISTRATION',
          method: 'DELETE',
          path: '/api/v1/registrations/${prijavaId.value}',
          payloadJson: payloadJson,
          payloadHash: payloadHash,
          status: const Value('PENDING'),
          createdAt: DateTime.now().toUtc(),
        ),
      );

      await (update(cachedRegistrations)
            ..where(
              (t) =>
                  t.ownerUserId.equals(uid) &
                  t.registrationId.equals(prijavaId.value),
            ))
          .write(const CachedRegistrationsCompanion(statusCode: Value('CANCELLED')));
    });
  }

  @override
  Future<List<OutboxStavka>> spremneStavkeZaSlanje(
    KorisnikId korisnikId, {
    required DateTime sada,
  }) async {
    final rows = await (select(outboxQueue)
          ..where(
            (t) =>
                t.ownerUserId.equals(korisnikId.value) &
                t.status.isIn(['PENDING', 'SENDING']) &
                (t.nextAttemptAt.isNull() |
                    t.nextAttemptAt.isSmallerOrEqualValue(sada)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
    return rows.map(_mapOutbox).toList();
  }

  @override
  Future<void> oznaciUSlanju(int stavkaId) async {
    await (update(outboxQueue)..where((t) => t.id.equals(stavkaId))).write(
      const OutboxQueueCompanion(status: Value('SENDING')),
    );
  }

  @override
  Future<void> obrisiPoslatuStavku(int stavkaId) async {
    await (delete(outboxQueue)..where((t) => t.id.equals(stavkaId))).go();
  }

  @override
  Future<void> zakaziPonovniPokusaj({
    required int stavkaId,
    required int brojPokusaja,
    required DateTime sledeciPokusaj,
    required String kodGreske,
  }) async {
    await (update(outboxQueue)..where((t) => t.id.equals(stavkaId))).write(
      OutboxQueueCompanion(
        status: const Value('PENDING'),
        attemptCount: Value(brojPokusaja),
        nextAttemptAt: Value(sledeciPokusaj),
        lastErrorCode: Value(kodGreske),
      ),
    );
  }

  @override
  Future<void> oznaciOdbijenu({
    required int stavkaId,
    required String kodGreske,
    required String razlog,
  }) async {
    await (update(outboxQueue)..where((t) => t.id.equals(stavkaId))).write(
      OutboxQueueCompanion(
        status: const Value('REJECTED'),
        lastErrorCode: Value(kodGreske),
        rejectedReason: Value(razlog),
      ),
    );
  }

  @override
Future<void> zabeleziOdbijenuOperaciju({
  required OutboxStavka stavka,
  required String kodGreske,
  required String razlog,
}) async {
  await into(rejectedOperations).insertOnConflictUpdate(
    RejectedOperationsCompanion.insert(
      ownerUserId: stavka.vlasnikId.value,
      idempotencyKey: stavka.idempotencyKey,
      operationType: stavka.tipOperacije,
      errorCode: kodGreske,
      reason: razlog,
      rejectedAt: DateTime.now().toUtc(),
      acknowledged: const Value(false),
    ),
  );
}

@override
Stream<List<OdbijenaOperacija>> pratiOdbijeneOperacije(KorisnikId korisnikId) {
  final query = (select(rejectedOperations)
        ..where((t) => t.ownerUserId.equals(korisnikId.value))
        ..orderBy([(t) => OrderingTerm.desc(t.rejectedAt)]))
      .watch();
  return query.map(
    (rows) => rows
        .map(
          (r) => OdbijenaOperacija(
            id: r.id,
            vlasnikId: KorisnikId(r.ownerUserId),
            idempotencyKey: r.idempotencyKey,
            tipOperacije: r.operationType,
            kodGreske: r.errorCode,
            razlog: r.reason,
            odbijeno: r.rejectedAt,
            potvrdjeno: r.acknowledged,
          ),
        )
        .toList(),
  );
}

@override
Future<void> potvrdiOdbijenuOperaciju(int id) async {
  await (update(rejectedOperations)..where((t) => t.id.equals(id))).write(
    const RejectedOperationsCompanion(acknowledged: Value(true)),
  );
}

@override
MigrationStrategy get migration => MigrationStrategy(
      onCreate: (m) => m.createAll(),
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          await m.createTable(rejectedOperations);
        }
      },
    );

  OutboxStavka _mapOutbox(OutboxQueueData r) => OutboxStavka(
        id: r.id,
        vlasnikId: KorisnikId(r.ownerUserId),
        idempotencyKey: r.idempotencyKey,
        tipOperacije: r.operationType,
        metod: r.method,
        putanja: r.path,
        payloadJson: r.payloadJson,
        payloadHash: r.payloadHash,
        stanje: switch (r.status) {
          'SENDING' => OutboxStanje.uSlanju,
          'REJECTED' => OutboxStanje.odbijeno,
          _ => OutboxStanje.naCekanju,
        },
        brojPokusaja: r.attemptCount,
        sledeciPokusaj: r.nextAttemptAt,
        kodGreske: r.lastErrorCode,
        razlogOdbijanja: r.rejectedReason,
        kreirano: r.createdAt,
      );

  String _kodStanja(StanjeDogadjaja s) => switch (s) {
        Preliminarni() => 'PRELIMINARY',
        Objavljen() => 'PUBLISHED',
        OdrzavaSe() => 'ONGOING',
        Odrzan() => 'COMPLETED',
        Otkazan() => 'CANCELLED',
      };

  StanjeDogadjaja _stanjeIzKoda(String code) => switch (code) {
        'PRELIMINARY' => const Preliminarni(),
        'PUBLISHED' => const Objavljen(),
        'ONGOING' => const OdrzavaSe(),
        'COMPLETED' => const Odrzan(),
        'CANCELLED' => const Otkazan(),
        _ => const Preliminarni(),
      };
}