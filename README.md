# dolgozoi_ertekeles_rendszere

Telepítés menete:

1.	A Github repo-ból ZIP formátumban letöltött, vagy a ’4. Melléklet’-ben lévő programot kikell csomagolni. Ezután a kicsomagolt program mappáját megkell nyitni terminálban (’jobb klikk’ és ’megnyitás a terminálban’).
2.	A háttérben elkell indítani a Docker alkalmazást.
3.	A megnyitott terminálban a ’docker compose up –build’ parancs beírása után elkezd települni a program.
4.	A ’docker logs -f hr_backend’ paranccsal ellenőrizhető, az admin felhasználó létrejötte. Amennyiben nem sikerült a 3. lépés megismétlésével újrapróbálható.
5. Az első futásnál az alkalmazás automatikusan létrehoz egy alapértelmezett minden szerepkörrel egy felhasználót az alábbi adatokkal:

Emailcím        Jelszó     Szerepkör
admin@hr.test	  Admin123	 admin
hr@hr.test      HrUser123	 hr
leader@hr.test  Leader123	 leader
user@hr.test    User123	   user

Első futtatás és tesztelés:

Sikeres belépés után az ’1. Melléklet’ strukturált excel minta adatait az ’Excel-feltöltés’ funkcióval feltölthetjük és tesztelhetjük a programot. Nagyon fontos, hogy az excel kitöltésénél semmilyen cellaformázás ne menjen végbe. 
