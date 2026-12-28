# Wiatrołap – siedzisko

Cel: zaprojektować mebel (siedzisko) w wiatrołapie przy ścianie 350 × 275 z drzwiami do garażu; ściana lewa z drzwiami wejściowymi i osprzętem elektrycznym.

Specyfikacja: [`wiatrolap_siedzisko/wiatrolap_siedzisko.md`](../../wiatrolap_siedzisko/wiatrolap_siedzisko.md)

Status: in-progress

## Wpisy

### 2026-12-18

Faza analizy, start: zapisano otoczenie (ściana główna, drzwi do garażu, zabudowa w narożniku, ściana lewa z drzwiami wejściowymi i osprzętem). Szkic `spec/szkic.py` rysuje rozwinięcie obu ścian (ściana lewa na lewo od narożnika, tak jak widzi ją obserwator) i rzut z góry. Wymiary gniazdka/włączników przyjęte jako ramki 8 × 8, odległości do najbliższej krawędzi – do potwierdzenia. Do zrobienia: odpowiedzi na pytania o otoczenie (sekcja 2 spec) i opis mebla od użytkownika.

### 2026-12-18 (2)

Odpowiedzi o otoczeniu: drzwi otwierane na zewnątrz, narożnik za drzwiami garażu, płytki z ogrzewaniem podłogowym, wnęka z `szafa_wiatrolap` naprzeciw ściany głównej. Założenia użytkownika: słupek w narożniku (rozdzielnica + alarm), 2 siedziska po 80 z butami, płyta 18 mm na ścianie pod haczyki i półkę (w ścianie rury). Pierwsza propozycja w spec i szkicu: słupek 22 × 22 do 257 (pod zabudową), siedziska 45/33 na nóżkach 10, płyta 160 × 150 z półką 30 na 195. Pułapki: drzwiczki słupka nad 90 muszą mieć zawiasy z prawej (włączniki), dolne z lewej (siedzisko); słupek 22 zachodzi na gniazdko (20 od rogu). Do zrobienia: odpowiedzi na pytania z sekcji 4.

### 2026-12-19

Ponowny pomiar: gniazdko 15,5 od rogu i 24 od podłogi, rozdzielnica na 103, podtynkowa, drzwiczki na prawo. Wszystkie wymiary są do krawędzi. Spec i szkic zaktualizowane. Głębokość słupka może wynosić tylko od 20,3 (rozdzielnica + drzwiczki) do 22,5 (włączniki 23), a gniazdko zajmuje 15,5–23,5, więc front zawsze je przecina. Do decyzji: przeniesienie gniazdka, pogłębiony dół słupka albo wycięcie w drzwiczkach.

### 2026-12-19 (2)

Nowa koncepcja słupka od użytkownika: dół i góra otwarte, zamknięta tylko część 90–175 (rozdzielnica + alarm) drzwiczkami narożnymi (L). Gniazdko w otwartym dole, więc kolizja zniknęła. Drzwiczki L otwierane w prawo (w lewo zasłoniłyby włączniki), dlatego pierwszy haczyk dla dorosłych na ~50. Siedziska: dorośli przy słupku, 80 zostaje, bez wieńca dolnego (boki na płytkach), 2 poziomy na buty (20,7 / 14,7). Półka bez rantu. Słupek też bez nóżek. Do zrobienia: wysokości siedzisk/płyty/haczyków, głębokość wiatrołapu.

### 2026-12-19 (3)

Poduszki na obu siedziskach, dzieci ok. 5 lat. Płyty siedzisk obniżone o grubość poduszek: 42 + 5 = 47 (dorośli), 30 + 3 = 33 (dzieci), poziomy na buty 19,2 / 13,2. Płyta na wieszaki od 42. Głębokość wiatrołapu prawie 200, przejście ok. 158. Płyta, haczyki i półka „na razie ok”. Do zrobienia: podział słupka (użytkownik przemyśli), potem zamknięcie fazy analizy.

### 2026-12-19 (4)

Użytkownik nie rozumiał konstrukcji słupka z drzwiami L. Słusznie, bo w środku nie zostało nic nośnego poza listwą. Rozrysowano 2 warianty (artefakt `wiatrolap_siedzisko-slupek-warianty.html`): 1) bok prawy w całości + drzwiczki od frontu, 2) drzwi L na listwie 5 cm, słupek skręcony z siedziskiem i płytą. Opisane w spec; dodano lesson o wypisywaniu ścianek nośnych. Do zrobienia: wybór wariantu.

### 2026-12-19 (5)

Pomysł użytkownika: plecy słupka z płyty 18 mm na całą wysokość (kręgosłup, na nich zawiasy drzwi L), bez prawego boku, bardziej otwarty. Bok lewy tylko w dole (otwór na gniazdko) i w górze. Drzwi L na 3 zawiasach puszkowych 110° na licu pleców, skrzydła sklejone pod 90°. Płyta na haczyki 1 cm od słupka. Do sprawdzenia: zawias rozdzielnicy vs plecy (może być potrzebne wycięcie ok. 2 cm na 103–123), zabezpieczenie słupka przed przewróceniem.

### 2026-12-19 (6)

Płyta na ścianie od podłogi (0–195) i dosunięta do pleców słupka, czyli jedna płaszczyzna od narożnika do 182. Drzwi L nie wystają poza plecy: skrzydło boczne wpuszczone przed plecy, w licu ich krawędzi, zawiasy puszkowe wpuszczane na licu pleców. Plecy na całą szerokość 22, bez luzu do płyty. Propozycja: siedziska przykręcone do płyty kątownikami, bez HDF.

### 2026-12-19 (7)

Zawias rozdzielnicy 2,1 od narożnika, czyli plecy 1,8 nie przeszkadzają, wycięcie zbędne. Słupek do sufitu: korpus do 257 + osobna maskownica 257–275 (front + bok) na zabudowę. W jednym kawałku przekątna 275,4 > 275, nie da się postawić. Podział słupka i wysokości siedzisk ustalone. Siedziska bez HDF, przykręcone do płyty. Otwarte: głębokość siedzisk (40 vs 35–36), dostęp do zabudowy (maskownica zdejmowana?).

### 2026-12-19 (8)

Głębokość siedzisk 35 (przejście ok. 163), maskownica zabudowy na stałe. Usunięto HDF siedzisk ze szkicu, wszystkie punkty spec oznaczone jako ustalone. **Faza analizy zamknięta**, `spec/preview.png` aktualny. Następny krok: model OpenSCAD (`wiatrolap_siedzisko.scad`).

### 2026-12-19 (9)

Faza 2 i 3: model `wiatrolap_siedzisko.scad` (X = W − x_spec, sprawdzone renderem: słupek w lewym narożniku), `render.txt` + 36 rzutów (skill render-mebla), `formatki.md` (21 formatek 18 mm, bez HDF; wymiary z echo `plyta()`). Pułapka: przezroczysta ściana szafy naprzeciw (y=200) zasłaniała mebel w rzucie z przodu, więc zastąpiono ją pasem na podłodze. Haczyki dla dorosłych wyrównane na całą płytę (szkic + spec). Do zrobienia: przegląd rzutów i formatek przez użytkownika.

### 2026-12-20

Nowy pomiar zabudowy: 21,5 × 16 × 19 (od 256). Korpus słupka obniżony do 256, maskownica 256–275. Wykryto błąd obecny od początku: bok maskownicy (20,2–22) wchodził w zabudowę. Słupek poszerzony do 24 (w środku 22,2), siedziska i płyta przesunięte o 2 (do drzwi garażu zostaje 40). Dodano asserty kolizji maskownicy i stawiania korpusu, lesson o świetle wewnętrznym. Spec, szkic, preview, rendery i formatki zaktualizowane.

### 2026-12-21

Płyta na ścianie i półka na szaliki obniżone o 5 cm (wierzch 195 → 190), półka zwężona z 30 do 20 cm. Zmienione parametry `PL_TOP`/`POLKA_D` w `.scad` i `PL_Z1`/`POLKA_D` w `spec/szkic.py`, spec, szkic, preview, 36 rzutów i formatki (płyta 1900 × 1600, półka 1600 × 182; sprawdzone z echo `plyta()`). Haczyki (170) bez zmian, pod półką zostaje 20 cm.

### 2026-12-28

Drzwi L słupka zastąpione (użytkownik: L trudno zrobić estetycznie, alarm ma być dostępny bez otwierania). Bok lewy = jeden panel na ścianie lewej z otworem na alarm i klapą opadającą nad rozdzielnicą (19,8 × 29,4, zawiasy u dołu na półce 96, magnesy pod półką 128, otwarta leży na półce, 3 cm zapasu do rozdzielnicy – assert). Odrzucone po szkicach: stały front + klapka boczna, panel na drzwiczkach rozdzielnicy, klapa na zawiasach od rogu (rozdzielnica tylko ok. 46°, lesson). Spec, szkic, preview, model, 36 rzutów, formatki i koszt zaktualizowane. Do sprawdzenia na miejscu: grubość panelu alarmu, zamek drzwiczek rozdzielnicy.

### 2026-12-28 (2)

Kolorystyka: słupek, siedziska i półka na szaliki w dekorze dębu, płyta na ścianie biała (warianty w artefaktach `wiatrolap_siedzisko-kolory*.html`; grafit odrzucony, bo widać na nim sól i piasek). W `.scad` materiały `MAT_DAB`/`MAT_BIALA`, więc formatki są w dwóch tabelach. `koszty_mebla.py` bierze teraz cenę po prefiksie nazwy materiału („płyta 18 mm …”). Spec sekcja 4 (dekor do wyboru na próbkach, słoje pionowe, boki i klapa z jednego pasa), szkic, preview, 36 rzutów, formatki i koszt odświeżone. Szafa naprzeciw: fronty białe.

### 2026-12-28 (3)

Kierunek słojów w formatkach dębu: nowy parametr `slojenie` w `plyta()` (oś lokalna, długość formatki = wymiar wzdłuż słojów, nawet gdy krótszy), skill `formatki-mebla` dodaje nagłówek „Długość (wzdłuż słojów)”, kolumnę „Kierunek słojów” w CSV i ostrzega o formatkach dębu bez kierunku. W siedzisku elementy pionowe "Z" (boki siedzisk też), poziome "X". Zmienione wymiary na liście: boki siedzisk 28,2 × 35, maskownica 19 × 22,2 i 19 × 22. Inne meble bez zmian (CSV identyczne). Reguła dopisana w AGENTS.md (Standardy formatek, pkt 3).

### 2026-12-28 (4)

Klapa dopasowana do rozdzielnicy (103–123): półki przy klapie liczone z rozdzielnicy, 98,4 (otwarta klapa 1 cm pod drzwiczkami) i 124 (1 cm nad), wcześniej 96 i 128. Usunięte szczeliny 4 mm klapy do pleców i dolnej półki (zawias u dołu, oś równoległa do pleców, więc te krawędzie się nie ruszają). Zostaje luz 2 mm pod górną półką na obrót (assert). Klapa 23,6 × 20,2 zamiast 29,4 × 19,8. Spec, szkic, preview, 36 rzutów, formatki i koszt odświeżone.

### 2026-12-28 (5)

Korekta użytkownika: półki przy klapie wracają na 96 i 128, a zapas 3 cm pod drzwiczkami rozdzielnicy zostaje. Chodziło tylko o usunięcie szczelin. Klapa ma teraz 30 × 20,2 (97,8–127,8, od pleców do 22) bez szczelin do pleców i dolnej półki, z luzem 2 mm pod górną półką. Spec, szkic, preview, rzuty, formatki i koszt odświeżone, wniosek poprawiony.

### 2026-12-28 (6)

Na prośbę użytkownika klapa dostała 2 mm luzu od pleców (od strony rogu, na wszelki wypadek; `KL_LUZ_ROG`). Klapa ma teraz 30 × 20 (od 2 od rogu do 22). Do dolnej półki nadal bez luzu, pod górną półką 2 mm. Spec, szkic, preview, rzuty, formatki i koszt odświeżone.
