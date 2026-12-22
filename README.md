Sistem za zakazivanje događaja


Trenutni Nalozi:

Korisnik marko@example.com marko12345
Korisnik jelena@example.com jelena12345
Host ana@example.com ana12345
Host dragan@example.com dragan12345
Moderator moderator@example.com moderator12345


**Aplikacija za planiranje događaja, koja koristi sistem reputacije za host i za goste da proceni stvarnu dolaznost unapred kao i kvalitet događaja.**



Tim:

Viktor Marković 104/24 SI

Ognjen Brkušanin 128/24 SI


Uloge:

Korisnik – Pregleda događaje, ozančava da će ići na događaje, ostavlja recenzije

Host – Pravi događaje i određuje pravila

Admin – Upravlja nalozima, nadgleda sadržaje i sprečava prevare


Stanja:

Tipičan događaj prolazi kroz sledeća stanja:

Preliminarni događaj → Pušten u javnost → Održava se → Održan

I poseduje dodatno stanje: Otkazan



Pravila:

- Nije moguće otkazati događaj ako se održava

- Nije moguće praviti događaje ukoliko reputacija postane previše mala

- Nije moguće prijaviti se na događaje koji se dešavaju u isto vreme

- Ukoliko host postavi pravilo za striktan kapacitet, nije moguće više korisnika da se prijavi nego što ima kapaciteta



Rad bez Mreze:

Korisnik bez mreže može da vidi događaje na koje se već prijavio.

Izmene se čuvaju lokalno i ažuriraju se kada se veza ponovo uspostavi




Posao za osoblje:

Administratori imaju ulogu moderatora i oni mogu pomoću desktop aplikacije da:

- Pregledaju naloge

- Pregledaju događaje

- Banuju naloge

- Ukidaju događaje

- Menjaju reputaciju naloga korisnika i hostova




Javni sadrzaj:

Bez prijave na sistem posetiocima je dostupam:

- Pregled javnih događaja

- Pregled reputacija hostova i korisnika

## KT3 – Rad bez mreže i nativni plugin

### 1. Izabrani klijent i rad bez mreže
-**Klijent:** Mobilna aplikacija (Flutter, Android).
-**Podržane offline akcije:** pregled poslednje keširane liste događaja i otkazivanje prijave (*Outbox* red u lokalnoj Drift bazi *AppLocalDb*).
-**Status mreže i sinhronizacije:** Na vrhu ekrana *ListaDogadjajaScreen* prikazuje se banner (*Na mreži* / *Bez mreže* / *Greška*), vreme poslednjeg uspešnog osvežavanja (*SyncMeta*) i broj operacija na čekanju.

### 2. Outbox i politika ponovnih pokušaja
-Operacije upisane bez mreže izvršavaju se automatski preko *OutboxSyncRunner* (*flushForUser*) po povratku mreže.
-Svaka mutacija nosi *Idempotency-Key* kako ponovljeno slanje ne bi izazvalo duple promene.
-Pri odjavi korisnik dobija upozorenje ukoliko postoje neposlate operacije, a lokalni keš se bezbedno briše.

### 3. Rešavanje sukoba i idempotencija (server)
-**First-writer-wins (*409 Conflict*):** dupla recenzija (*DUPLICATE_REVIEW*) i smanjenje kapaciteta ispod broja aktivnih prijava.
-**Ista namera:** ponovljeno otkazivanje iste prijave sa istim *Idempotency-Key* vraća isti ishod (*204*).
-**Idempotency konflikt (*409 Conflict*):** isti ključ uz različito telo zahteva.
-Pokriveno testovima u *apps/server/test/conflict_and_idempotency_test.dart*.
-Testovi se pokrecu tako sto se rade sledeće komande na terminalu:
    **cd apps/server**
      TEST_HOST_TOKEN="..." \
      TEST_USER_A_TOKEN="..." \
      TEST_USER_B_TOKEN="..." \
      TEST_CANCEL_REG_ID="..." \
      TEST_COMPLETED_EVENT_ID="..." \
      TEST_COMPLETED_EVENT_ID_2="..." \
      TEST_CAPACITY_EVENT_ID="..." \ (u ... staju parametri sa lokalne Postgres baze)
    **dart test test/conflict_and_idempotency_test.dart**

### 4. Sopstveni nativni plugin (`plugins/device_capabilities_plugin`)
-Implementiran u **Kotlin-u** za Android preko `MethodChannel`-a (`com.tim08/device_capabilities`).
-Apstrahovan preko porta `DeviceCapabilitiesPort` u `packages/domain`.
-Prikazuje model uređaja, verziju OS-a i nivo baterije (dugme `i` u `AppBar`-u).
-Na ostalim platformama (iOS, web, desktop) uredno hvata `MissingPluginException` i prikazuje fallback poruku.

