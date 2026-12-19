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
- Podłoga: płytki z **ogrzewaniem podłogowym**. Meble są od spodu otwarte (bez wieńca dolnego i cokołu), więc ciepłe powietrze krąży, a buty schną na ciepłych płytkach. Siedziska stoją 2 cm od ściany (patrz `.ai/lessons/ogrzewanie-podlogowe-nozki-i-szczelina-za-tylem.md`). **[ustalone: podłoga; szczelina to propozycja]**
- Głębokość wiatrołapu od ściany głównej do frontu szafy naprzeciw: **prawie 200**. Przed siedziskami (40 + 2) zostaje ok. 158 przejścia. **[ustalone 2026-12-19]**

## 2. Założenia użytkownika

1. W narożniku słupek, w którym schowają się rozdzielnica i panel alarmu. **[ustalone]**
2. Obok dwa siedziska po ok. 80: jedno dla dorosłych, drugie dla dzieci, oba z miejscem na buty pod spodem. **[ustalone]**
3. Na ścianie głównej (garażowej) miejsce na wieszaki i otwarta półka na szaliki, czapki itp. **[ustalone]**
4. Haczyków nie da się przykręcić bezpośrednio do ściany (rury, kable). Na ścianę idzie płyta laminowana 18 mm, a do niej haczyki i półka. **[ustalone]**

## 3. Układ (druga iteracja)

Wszystko stoi wzdłuż ściany głównej, od lewego narożnika: **słupek 22 | siedzisko dorośli 80 | siedzisko dzieci 80 | 42 wolnego do drzwi garażu**. Kolejność i szerokości siedzisk są ustalone. **[ustalone 2026-12-19]**

### Słupek w narożniku

- **Dół i góra otwarte (półki), zamknięta tylko część z rozdzielnicą i alarmem, drzwiczkami narożnymi.** Drzwiczki mają kształt litery L: front i prawy bok otwierają się jednocześnie. **[ustalone 2026-12-19]**
- Rzut 22 × 22:
  - 22 wzdłuż ściany głównej, w linii zabudowy pod sufitem;
  - 22 wzdłuż ściany lewej: co najmniej ok. 20,3 (rozdzielnica 18,5 + drzwiczki 1,8), najwyżej ok. 22,5, bo włączniki zaczynają się 23 od rogu.

  **Słupek sięga do samego sufitu i chowa zabudowę.** **[ustalone 2026-12-19]**
  - Korpus idzie od płytek do 257 (pod zabudowę). Wyżej stoi osobna **maskownica 257–275**: front i prawy bok z płyty 18 mm, docięte do sufitu na miejscu. Zakrywa zabudowę (22 × 18 × 18), a od frontu jest w licu z drzwiami słupka.
  - Dlaczego dwie części: słupek w jednym kawałku do ok. 274,5 ma przekątną boku 275,4, więc nie da się go postawić pod sufitem 275 (patrz `.ai/lessons/korpus-pod-sufit-przekatna-przy-stawianiu.md`). Korpus do 257 ma przekątną 257,9, więc staje bez problemu. Plecy i tak nie mogą wejść wyżej, bo przy ścianie głównej na 257–275 jest zabudowa.
  - Maskownica stoi na wieńcu górnym i jest do niego przykręcona od spodu. Jeśli w zabudowie jest rewizja albo coś, do czego trzeba mieć dostęp, maskownica powinna być zdejmowana (na wkręty od spodu albo magnesy). **[do potwierdzenia]**
- **Konstrukcja (pomysł użytkownika, 2026-12-19): plecy z płyty 18 mm zamiast HDF, bez prawego boku.** **[ustalone kierunkowo]**
  - **Plecy 18 mm na całą wysokość (0–257) i na całą szerokość słupka (22), przy ścianie głównej.** To kręgosłup słupka. Do nich przykręcone są półki i wieńce, a na nich wiszą drzwi L.
  - **Bok lewy 18 mm tylko w dole (0–90, z otworem na gniazdko) i w górze (175–257).** W środku jest rozdzielnica i alarm. Półki trzymają się pleców i boku lewego, czyli z dwóch stron.
  - **Bez prawego boku**, więc otwarte półki w dole i w górze są dostępne od frontu i z prawej. W dole z prawej i tak stoi siedzisko (do 42).
  - Słupek stoi na płytkach bez wieńca dolnego. Ma wieniec górny na 257.
  - Słupek jest wysoki (257) i płytki (22), więc **musi mieć zabezpieczenie przed przewróceniem.** Wystarczą 1–2 wkręty u góry pleców w miejscu sprawdzonym wykrywaczem, albo skręcenie z siedziskiem dla dorosłych. **[do ustalenia z wykonawcą]**
- Część zamknięta 90–175 (rozdzielnica 103–123, alarm 138–149). Nad nią i pod nią półka. **[ustalone 2026-12-19]**
- Części otwarte:
  - dół 0–90 z półką na ok. 50,
  - góra 175–257 z półką na ok. 216.

  **[ustalone 2026-12-19]**
- **Gniazdko (15,5–23,5 od rogu, 24–32 od podłogi) jest w otwartym dole, więc kolizja znika.** Warunek: żadna półka nie może wypaść na wysokości 24–32. **[ustalone przez zmianę koncepcji]**
- Rozdzielnica jest podtynkowa. Jej drzwiczki (18,5) otwierane na prawo, z zawiasem ok. 2,1 od narożnika, kładą się przy otwarciu wzdłuż ściany głównej, tuż przed plecami słupka.
- **Drzwiczki narożne otwierane w prawo:**
  - **drzwi nie wystają poza plecy** (ustalone 2026-12-19). Skrzydło boczne (20,2) jest wpuszczone przed plecy. Opiera się o ich lico, a jego zewnętrzna powierzchnia jest w jednej linii z prawą krawędzią pleców (22 od narożnika). Z boku plecy i drzwi tworzą jedną płaszczyznę;
  - zawiasy puszkowe do drzwi wpuszczanych, 110° (np. Blum Clip top, wersja wpuszczana, z cichym domykiem), 3 sztuki. Prowadniki są przykręcone do lica pleców;
  - skrzydło frontowe (20,2) jest sklejone ze skrzydłem bocznym pod kątem 90°, np. na wpust i klej albo z narożnikowym profilem aluminiowym. Drzwi ważą ok. 4–5 kg;
  - drzwi obracają się przed licem pleców, więc płyta na ścianie może dochodzić do pleców bez luzu.
  - Otwarcie w lewo odpada, bo otwarte drzwiczki zasłoniłyby włączniki (23 od rogu, 103–127), a przy wejściu wieczorem włącza się światło i rozbraja alarm naraz.
  - Otwarte o 90° drzwiczki zajmują pas do ok. 40 od narożnika nad siedziskiem dla dorosłych. **Dlatego pierwszy haczyk dla dorosłych jest dopiero na ok. 50.**
  - Drzwiczki rozdzielnicy kontra plecy: zawias rozdzielnicy jest ok. 2,1 od narożnika, a plecy mają 1,8. Drzwiczki otworzą się do ok. 90° z luzem ok. 3 mm, **bez wycinania pleców**. Szerzej niż 90° się nie otworzą, bo oprą się o plecy, ale do przełączania bezpieczników to wystarczy. **[ustalone 2026-12-19, pomiar 2,1]**

  **[ustalone 2026-12-19; typ zawiasów i klejenie drzwi L do potwierdzenia z wykonawcą]**
- Wcześniej rozważane warianty (bok prawy w całości, listwa 5 cm z zawiasami; artefakt `wiatrolap_siedzisko-slupek-warianty.html`) zastąpił pomysł z plecami 18 mm. Plecy na całą wysokość dają sztywność i pełną powierzchnię pod zawiasy bez prawego boku.
- Alarm za drzwiczkami: przy wejściu trzeba je otworzyć, zanim minie czas na rozbrojenie. **[do potwierdzenia]**

### Siedziska z miejscem na buty

- Dwa osobne korpusy 80 szer. Dorośli przy słupku, dzieci bliżej garażu. **[ustalone 2026-12-19]**
- **Bez HDF z tyłu: siedziska przykręcone kątownikami do płyty na ścianie**, która je usztywnia. Stoją tuż przed płytą (0,2 luzu). **[ustalone 2026-12-19]**
- Głębokość 40 od płyty (licząc od ściany 42). **[do decyzji: użytkownik zastanawia się nad mniejszą]** Za i przeciw:
  - Buty: najdłuższe buty dorosłych (rozmiar 45–46, kozaki) mają ok. 31–33. Minimum to ok. 35.
  - Kurtki: na haczykach na 170 wiszą kurtki do ok. 90–100 od podłogi i mają 10–15 cm grubości. Przy siedzeniu część głębokości zajmują plecy oparte o kurtki, więc przy 35 zostaje ok. 20–25 cm siedziska.
  - Przejście: przy ok. 158 przed siedziskami 5 cm mniej czy więcej nie ma znaczenia.
  - Wniosek: 40 to bezpieczna głębokość pod wieszakami. 35–36 to minimum, przy którym wszystkie buty jeszcze się mieszczą.
- **Bez wieńca dolnego: boki stoją bezpośrednio na płytkach, siedzisko leży na bokach.** Dolny poziom butów to sama podłoga, a między podłogą a siedziskiem jest jedna półka. Daje to **2 poziomy na buty**. **[ustalone 2026-12-19]**
  - Dorośli: płyta siedziska na 42, poziomy po ok. **19,2** w świetle. **[propozycja]**
  - Dzieci: płyta siedziska na 30, poziomy po ok. **13,2** (buty 5-latka, trampki i sandały; zimowe buty dzieci mogą stać w wyższym dole siedziska dla dorosłych). **[propozycja]**
- **Poduszki na obu siedziskach.** **[ustalone 2026-12-19]**
  - Dorośli: ok. 5 cm, siedzenie z poduszką na ok. 47.
  - Dzieci: ok. 3 cm, siedzenie z poduszką na ok. 33.

  Dzieci mają ok. 5 lat, a krzesło dla tego wzrostu ma ok. 31 (PN-EN 1729, rozmiar 2), więc 33 jest lekko na wyrost. Wysokości płyt są obniżone o grubość poduszek względem pierwszej propozycji (45 / 33 bez poduszek). **[propozycja]**
- Jak to wygląda: od frontu widać tylko dwa boki 18 mm do samej podłogi, siedzisko na górze i półkę w środku. Nie ma cokołu ani szczeliny pod spodem. Buty na dole stoją na ciepłych płytkach, więc szybko schną.
- Na co uważać bez wieńca:
  - Dolne krawędzie boków stoją na płytkach, na które spływa woda i błoto z butów. Trzeba je okleić obrzeżem ABS 2 mm i podłożyć stopki (filcowe albo plastikowe), żeby płyta nie ciągnęła wody.
  - Sztywność korpusu zapewniają siedzisko, półka i HDF z tyłu. Ewentualnie można dodać listwę u dołu z tyłu, która też zatrzyma buty przed wpadaniem w szczelinę przy ścianie.
  - Płytki mogą być nierówne. Bez nóżek nie ma regulacji, więc ewentualnie trzeba podkleić podkładki pod boki.

  **[do potwierdzenia z wykonawcą]**

### Płyta na wieszaki i półka

- **Płyta 18 mm na ścianie od podłogi do 195, od pleców słupka (22) do 182 (160 szer.).** Jedna formatka 160 × 195 (mieści się w arkuszu 2800 × 2100). Plecy słupka i płyta tworzą jedną płaszczyznę na ścianie, od narożnika do końca siedzisk. **[ustalone 2026-12-19]**
  - Za siedziskami płyta chroni ścianę przed butami i jest oparciem za poduszkami obu siedzisk.
  - Dolna krawędź stoi na płytkach, na które spływa woda z butów, więc trzeba ją okleić obrzeżem ABS 2 mm albo zostawić ok. 0,5 cm nad podłogą.
  - Siedziska stoją tuż przed płytą (0,2 luzu). Pod siedziskami i przed nimi nic nie zasłania podłogi, więc ciepło z ogrzewania podłogowego swobodnie wychodzi.
  - Siedziska przykręcone do płyty kątownikami, bez HDF z tyłu. **[ustalone 2026-12-19]**
- Mocowanie płyty:
  - z lewej przykręcona do boku słupka,
  - dołem oparta na siedziskach,
  - do ściany tylko kilka kołków w miejscach sprawdzonych wykrywaczem albo według zdjęć instalacji.

  Ciężar wiszących kurtek przejmuje wtedy głównie słupek i siedziska. **[propozycja, do potwierdzenia z wykonawcą]**
- Haczyki:
  - rząd dla dorosłych na 170, co ok. 20, od ok. 50 od narożnika (poza zasięgiem drzwiczek narożnych);
  - rząd dla dzieci na 115, nad siedziskiem dla dzieci.

  **[ustalone wstępnie 2026-12-19: „na razie ok”]**
- Półka otwarta na szaliki i czapki: głęb. 30, wierzch na 195, na całą szerokość płyty, **bez rantu i boków**, przykręcona do płyty (wsporniki) i do boku słupka. **[ustalone: bez rantu; wymiary to propozycja]**

## 4. Otwarte pytania

1. Głębokość siedzisk: zostaje 40, czy np. 35–36? (sekcja 3, „Siedziska”)
2. Czy w zabudowie pod sufitem jest coś, do czego trzeba mieć dostęp (rewizja, zawór)? Od tego zależy, czy maskownica ma być zdejmowana.
