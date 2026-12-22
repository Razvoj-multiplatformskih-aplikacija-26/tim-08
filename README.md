Sistem za zakazivanje događaja


Trenutni Nalozi:

Korisnik marko@example.com marko12345
Korisnik jelena@example.com jelena12345
Host ana@example.com ana12345
Host dragan@example.com dragan12345
Moderator moderator@example.com moderator12345

**Koji klijent radi bez mreže?**

**Mobilna aplikacija** je bila izabrana kao offline client jer korisnik unosi plan dogadjaja i svoje prijave na teren ili lokaciju sa slabim signalom. Desktop Backoffice nije izabran zato što adminske funkcije, kao što su menjanje reputacije dogadjaja, banovanje naloga i ukidanje događaja nad centralnim stanjem, bi trebalo da budu obavljene u bilo kom trenutku, uz obzir da je backoffice aplikacije stalno povezan na internet.

Korisnik, tj posetilac dogadjaja, je tipično taj koji će jako često biti u nekoj lokaciji bez/sa vrlo slabim signalom u trajanju do nekoliko sati.

Korisnik, dok je u offline "režimu", bi trebalo da vidi keširane dogadjaje i njihove detalje.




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

