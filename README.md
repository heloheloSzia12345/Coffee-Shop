# Fekete Macska Kávézó (Coffee-Shop)

Ruby on Rails alapú webalkalmazás a Fekete Macska Kávézó törzsvendég-rendszeréhez és online rendelésfelvételéhez.

## Főbb funkciók

* **Felhasználókezelés:** Regisztráció validációval, sózott SHA1 jelszótitkosítás, munkamenet (session) alapú be- és kijelentkezés, valamint személyes profil megtekintése.
* **Ajánlatok és keresés:** Kávék és péksütemények listázása, valós idejű keresés és szűrés terméknév alapján.
* **Kosár és rendeléskezelés:** Termékek kosárba helyezése, darabszám módosítása (`+` / `-`), fizetési mód (készpénz vagy bankkártya) és megjegyzés megadása, majd rendelési visszaigazolás generálása.
* **Hűségpont-rendszer:** Minden leadott rendelés után +1 hűségpont jóváírása; 10 összegyűjtött pont esetén 500 Ft kedvezmény beváltható a kosárban.
* **Beállítások és lokalizáció:** Kapcsolható sötét mód (`Dark mode`) és háromnyelvű felhasználói felület (**Magyar**, **English**, **Deutsch**).

## Adatmodellek

* **User:** Felhasználói adatok, titkosított jelszó (`salt`, `encrypted_password`) és hűségpontok (`points`).
* **Product:** Megvásárolható termékek neve, ára és kategóriája.
* **Order:** Kosár (`status: "cart"`) és véglegesített rendelések (`status: "completed"`), kedvezmények, fizetési mód.
* **OrderItem:** A rendelésekhez tartozó tételek mennyiséggel és egységárral.

## Telepítés és indítás

Az alkalmazás **MySQL** adatbázist használ (`root` felhasználóval, üres jelszóval).

1. Függőségek telepítése:
```bash
bundle install
