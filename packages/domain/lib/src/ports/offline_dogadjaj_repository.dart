import '../models/dogadjaj.dart';
import '../models/id_types.dart';
import '../models/prijava.dart';
import '../models/recenzija.dart';

enum StatusVeze { online, offline, greskaOsvezavanja }

final class SyncMeta {
  final StatusVeze status;
  final DateTime? poslednjeUspeh;
  final String? razlogGreske;

  const SyncMeta({
    required this.status,
    this.poslednjeUspeh,
    this.razlogGreske,
  });
}

enum OutboxStanje { naCekanju, uSlanju, odbijeno }

final class OutboxStavka {
  final int id;
  final KorisnikId vlasnikId;
  final String idempotencyKey;
  final String tipOperacije; // CANCEL_REGISTRATION | CREATE_REVIEW
  final String metod; // POST | DELETE
  final String putanja;
  final String payloadJson;
  final String payloadHash;
  final OutboxStanje stanje;
  final int brojPokusaja;
  final DateTime? sledeciPokusaj;
  final String? kodGreske;
  final String? razlogOdbijanja;
  final DateTime kreirano;

  const OutboxStavka({
    required this.id,
    required this.vlasnikId,
    required this.idempotencyKey,
    required this.tipOperacije,
    required this.metod,
    required this.putanja,
    required this.payloadJson,
    required this.payloadHash,
    required this.stanje,
    required this.brojPokusaja,
    required this.sledeciPokusaj,
    required this.kodGreske,
    required this.razlogOdbijanja,
    required this.kreirano,
  });
}

final class OdbijenaOperacija {
  final int id;
  final KorisnikId vlasnikId;
  final String idempotencyKey;
  final String tipOperacije;
  final String kodGreske;
  final String razlog;
  final DateTime odbijeno;
  final bool potvrdjeno;

  const OdbijenaOperacija({
    required this.id,
    required this.vlasnikId,
    required this.idempotencyKey,
    required this.tipOperacije,
    required this.kodGreske,
    required this.razlog,
    required this.odbijeno,
    required this.potvrdjeno,
  });
}

abstract interface class OfflineDogadjajRepository {
  Stream<List<Dogadjaj>> pratiDogadjaje(KorisnikId korisnikId);
  Stream<List<Prijava>> pratiMojePrijave(KorisnikId korisnikId);
  Stream<List<Recenzija>> pratiRecenzije(KorisnikId korisnikId);
  Stream<SyncMeta> pratiSyncMeta(KorisnikId korisnikId);
  Stream<List<OutboxStavka>> pratiOutbox(KorisnikId korisnikId);

  Future<void> sacuvajSnapshot({
    required KorisnikId korisnikId,
    required List<Dogadjaj> dogadjaji,
    required List<Prijava> mojePrijave,
    required List<Recenzija> recenzije,
    required DateTime syncedAt,
  });

  Future<void> oznaciGreskuSynca(KorisnikId korisnikId, String razlog);

  /// Briše keš prijave i podataka, ali NE dira outbox tabelu.
  Future<void> obrisiKesKorisnika(KorisnikId korisnikId);

  Future<void> otkaziPrijavuOffline({
    required KorisnikId korisnikId,
    required PrijavaId prijavaId,
    required String idempotencyKey,
    required String payloadJson,
    required String payloadHash,
  });

  Future<List<OutboxStavka>> spremneStavkeZaSlanje(
    KorisnikId korisnikId, {
    required DateTime sada,
  });

  Future<void> oznaciUSlanju(int stavkaId);
  Future<void> obrisiPoslatuStavku(int stavkaId);

  Future<void> zakaziPonovniPokusaj({
    required int stavkaId,
    required int brojPokusaja,
    required DateTime sledeciPokusaj,
    required String kodGreske,
  });

  Future<void> oznaciOdbijenu({
    required int stavkaId,
    required String kodGreske,
    required String razlog,
  });

  Future<void> zabeleziOdbijenuOperaciju({
    required OutboxStavka stavka,
    required String kodGreske,
    required String razlog
  });

  Stream<List<OdbijenaOperacija>> pratiOdbijeneOperacije(KorisnikId korisnikId);
  Future<void> potvrdiOdbijenuOperaciju(int id);
}