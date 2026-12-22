import 'package:test/test.dart';

// Pretpostavka: koristiš postojeći test helper koji diže test server / bazu
// i vraća `baseUrl`, `tokenHost`, `tokenUserA`, `tokenUserB`.

void main() {
  group('KT3 Stavka 3 - Sukob i ista namera', () {
    test('Sukob (first-writer-wins): dupla recenzija vraća 409', () async {
      // 1. Korisnik A uspešno šalje recenziju sa ključem K1 -> 201
      // 2. Korisnik A (ili drugi uređaj sa novim ključem K2) ponovo šalje recenziju -> 409 DUPLICATE_REVIEW
      // 3. U bazi ostaje samo prva recenzija.
    });

    test('Sukob: smanjenje kapaciteta ispod aktivnih prijava vraća 409', () async {
      // 1. Događaj ima kapacitet 2, prijave se User A i User B -> 201, 201
      // 2. Host pošalje PATCH /capacity = 1 -> 409
      // 3. Kapacitet u bazi ostaje 2.
    });

    test('Ista namera: dva otkazivanja iste prijave daju isti ishod (204)', () async {
      // 1. User A pošalje DELETE /api/v1/registrations/:id sa ključem K3 -> 204
      // 2. Drugi uređaj pošalje isti DELETE sa istim ključem K3 -> 204
      // 3. Prijava je CANCELLED, nema duple promene ni greške.
    });

    test('Idempotency konflikt: isti ključ sa različitim telom vraća 409', () async {
      // 1. User A pošalje POST .../reviews sa K4 i rating=5 -> 201
      // 2. Ponovi POST .../reviews sa K4 i rating=1 -> 409
    });
  });
}