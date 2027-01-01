# Energetics Monitor

Épületenergetika, hőveszteség-számítás és rezsikövetés Home Assistantban,
a [karolyia79/energetics-monitor](https://github.com/karolyia79/energetics-monitor)
v0.5.1 verziója alapján.

- A Home Assistant kapcsolat Supervisor tokennel megy, tokent nem kell
  megadni, és nem tárolódik adatbázisban.
- A felület a HA oldalsávjában nyílik „Energetika” néven.
- Első indításkor saját admin fiókot kell létrehozni a felületén,
  a recovery keyt mentsd el.
- A beépített terminál ki van kapcsolva, az önfrissítő helyett az
  add-on frissítése rögzített verzióval történik.
- Az adatok az add-on saját tárhelyén vannak, a HA mentés része.
