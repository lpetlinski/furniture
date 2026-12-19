# Wiatrołap, siedzisko: specyfikacja (faza analizy)

Mebel w wiatrołapie przy ścianie z drzwiami do garażu. Wszystkie wymiary w cm.

Status fazy: **w toku**. Otoczenie jest zebrane, układ mebla to pierwsza propozycja (sekcja 3) z otwartymi pytaniami (sekcja 4). Szkic: [`spec/szkic.html`](./spec/szkic.html), generator `spec/szkic.py` (skill `szkic-mebla`), podgląd [`spec/preview.png`](./spec/preview.png).

Konwencja: na ścianie głównej X liczymy od lewego narożnika, tak jak widzi ją osoba stojąca w wiatrołapie. Na ścianie lewej podajemy odległość od narożnika ze ścianą główną. Z to wysokość od podłogi.

Oznaczenia: **[ustalone]** potwierdzone przez użytkownika; **[założenie]** przyjęte do szkicu, do potwierdzenia; **[propozycja]** z analizy, niepotwierdzona; **[do decyzji]** otwarte.

## 1. Otoczenie

### Ściana główna (z drzwiami do garażu)

- Szerokość 350, wysokość (do sufitu) 275. Po obu stronach narożniki. **[ustalone]**
- Drzwi do garażu: od 224 do 311 od lewego narożnika, szer. 87, wys. 207, **otwierane do garażu**. Na prawo od nich zostaje 39 ściany do narożnika. **[ustalone]**
- Zabudowa w lewym górnym narożniku: szer. 22, głęb. 18, wys. 18, czyli od 257 do sufitu. **[ustalone]**
- **W ścianie idzie dużo rur i kabli, nie można w niej swobodnie wiercić.** **[ustalone]**

### Ściana lewa (prostopadła do głównej, narożnik 90°)

- Drzwi wejściowe 41 od narożnika: szer. 140 (od 41 do 181), wys. 219, **otwierane na zewnątrz**. **[ustalone]**
- Osprzęt w pasie między narożnikiem a drzwiami (0–41):

| Element | Od narożnika | Od podłogi | Wymiary (szer. × wys.) |
|---|---|---|---|
| Gniazdko | 15,5 | 24 | 8 × 8 **[założenie: wymiar ramki]** |
| 3 włączniki jeden pod drugim | 23 | 103 | 8 × 24 łącznie **[założenie: wymiar ramek]** |
| Szafka elektryczna (rozdzielnica) | 0 (w samym narożniku) | 103 | 18,5 × 20, podtynkowa, drzwiczki otwierane na prawo **[ustalone]** |
| Panel alarmu | 4 | 138 | 12 × 11 **[ustalone]** |

Odległości „od narożnika” i „od podłogi” są do najbliższej krawędzi elementu (bliższej narożnika i dolnej). **[ustalone, pomiar 2026-12-19]** Rozmiar gniazdka i włączników przyjęty jako typowa ramka 8 × 8.

### Reszta wiatrołapu

- To ten sam wiatrołap co [`szafa_wiatrolap/`](../szafa_wiatrolap/szafa_wiatrolap.md). Wnęka z szafą jest naprzeciw ściany głównej i ma wspólną ścianę ze ścianą lewą (z drzwiami wejściowymi). **[ustalone]**
- Podłoga: płytki z **ogrzewaniem podłogowym**, więc meble stoją na nóżkach ok. 10 cm, 2 cm od ściany (cyrkulacja ciepłego powietrza; patrz `.ai/lessons/ogrzewanie-podlogowe-nozki-i-szczelina-za-tylem.md`). **[ustalone: podłoga; nóżki i szczelina to propozycja]**
- Głębokość wiatrołapu (od ściany głównej do frontu szafy) nie jest znana. **[do ustalenia]**

## 2. Założenia użytkownika

1. W narożniku słupek, w którym schowają się rozdzielnica i panel alarmu. **[ustalone]**
2. Obok dwa siedziska po ok. 80: jedno dla dorosłych, drugie dla dzieci, oba z miejscem na buty pod spodem. **[ustalone]**
3. Na ścianie głównej (garażowej) miejsce na wieszaki i otwarta półka na szaliki, czapki itp. **[ustalone]**
4. Haczyków nie da się przykręcić bezpośrednio do ściany (rury, kable). Na ścianę idzie płyta laminowana 18 mm, a do niej haczyki i półka. **[ustalone]**

## 3. Propozycja układu (pierwsza iteracja)

Wszystko stoi wzdłuż ściany głównej, od lewego narożnika: **słupek 22 | siedzisko dorośli 80 | siedzisko dzieci 80 | 42 wolnego do drzwi garażu**. **[propozycja]**

### Słupek w narożniku

- Rzut: 22 wzdłuż ściany głównej (w linii zabudowy pod sufitem) × 22 wzdłuż ściany lewej (rozdzielnica 18,5 + drzwiczki). Wysokość od nóżek do 257, czyli pod samą zabudowę. Słupek wygląda wtedy jak jej przedłużenie do podłogi. **[propozycja]**
- Bez lewego boku: lewą ścianką jest ściana z rozdzielnicą i alarmem, tyłem ściana główna. Korpus to bok prawy, wieniec dolny i górny.
- Fronty od strony wiatrołapu, trzy drzwiczki szer. 22: dolne 10–90 (schowek), środkowe 90–175 (rozdzielnica 103–123 i alarm 138–149), górne 175–257 (schowek). **[propozycja]**
- Kierunek otwierania wynika z otoczenia:
  - Środkowe i górne drzwiczki muszą mieć **zawiasy z prawej** (od siedzisk). Otwierane w lewo uderzyłyby we włączniki 23 od rogu, 103–127.
  - Dolne muszą mieć **zawiasy z lewej**. Otwierane w prawo uderzyłyby w siedzisko, które wystaje 20 przed front słupka.
- Rozdzielnica jest podtynkowa, więc nie zabiera miejsca w głąb słupka. Jej drzwiczki (18,5) otwierane na prawo, czyli z zawiasem od narożnika, kładą się przy otwarciu wzdłuż ściany głównej. Mieszczą się w środku słupka (światło ok. 20,2).
- Głębokość słupka ma ograniczenia z obu stron. Musi mieć co najmniej ok. 20,3 (rozdzielnica 18,5 + drzwiczki 1,8). Może mieć najwyżej ok. 22,5, bo włączniki zaczynają się 23 od rogu.
- **Kolizja z gniazdkiem (pomiar 2026-12-19: 15,5 od rogu, 24 od podłogi, czyli do 23,5).** Przy każdej możliwej głębokości słupka front przecina gniazdko. Do wyboru:
  - przenieść gniazdko,
  - pogłębić dół słupka (do ok. 90) do ok. 25 i schować gniazdko w dolnym schowku; góra zostaje 22 przez włączniki,
  - drzwiczki z wycięciem na gniazdko.

  **[do decyzji]**
- Alarm za drzwiczkami: przy wejściu trzeba je otworzyć, zanim minie czas na rozbrojenie. **[do potwierdzenia]**

### Siedziska z miejscem na buty

- Dwa osobne korpusy 80 × 40 (głębokość z HDF) na nóżkach 10, 2 cm od ściany. **[propozycja]**
- Dorośli: siedzisko na wys. 45, pod nim **2 poziomy na buty po ok. 14,8** w świetle (półbuty, adidasy). **[propozycja]**
- Dzieci: siedzisko na wys. 33, pod nim **1 poziom po ok. 19,4**. **[propozycja]**
- Wieniec dolny to pierwszy poziom na buty, 10 cm nad płytkami. Ogrzewanie podłogowe pomaga suszyć buty.
- Kolejność: dorośli przy słupku, dzieci bliżej garażu. **[do decyzji]**

### Płyta na wieszaki i półka

- Płyta 18 mm na ścianie nad siedziskami: od 22 do 182 (160 szer.), od 45 (siedzisko dorosłych) do 195. Jedna formatka ok. 160 × 150. **[propozycja]**
- Mocowanie płyty:
  - z lewej przykręcona do boku słupka,
  - dołem oparta na siedziskach,
  - do ściany tylko kilka kołków w miejscach sprawdzonych wykrywaczem albo według zdjęć instalacji.

  Ciężar wiszących kurtek przejmuje wtedy głównie słupek i siedziska. **[propozycja, do potwierdzenia z wykonawcą]**
- Haczyki: rząd dla dorosłych na 170 (co ok. 20, na całej szerokości) i rząd dla dzieci na 115 (nad siedziskiem dla dzieci). **[propozycja]**
- Półka otwarta na szaliki i czapki: głęb. 30, wierzch na 195, na całą szerokość płyty, przykręcona do płyty (wsporniki) i do boku słupka. **[propozycja]**

## 4. Otwarte pytania

1. Jak rozwiązać kolizję słupka z gniazdkiem (sekcja 3)?
2. Słupek do samej zabudowy (257) czy niższy? Czy zostają trzy drzwiczki?
3. Siedzisko dla dorosłych: 2 niskie poziomy na buty czy 1 wysoki (np. na kozaki)? Wysokość siedzisk: ile lat mają dzieci? Poduszki na siedziskach?
4. Kolejność siedzisk: dorośli przy słupku, a dzieci przy garażu, czy odwrotnie? Czy siedziska mają mieć 80, czy np. po 90 (wtedy do drzwi garażu zostaje 22)?
5. Płyta na wieszaki: zakres (od siedziska do 195?), wysokość haczyków, wysokość półki. Czy półka ma mieć boki albo rant, żeby rzeczy nie spadały?
6. Głębokość wiatrołapu: ile zostaje przejścia między siedziskami (40 + 2) a szafą naprzeciw?
