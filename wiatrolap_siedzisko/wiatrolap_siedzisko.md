# Wiatrołap, siedzisko: specyfikacja (faza analizy)

Mebel w wiatrołapie przy ścianie z drzwiami do garażu. Wszystkie wymiary w cm.

Status fazy: **zamknięta** (2026-12-19). Następny krok to model OpenSCAD. Szkic: [`spec/szkic.html`](./spec/szkic.html), generator `spec/szkic.py` (skill `szkic-mebla`), podgląd [`spec/preview.png`](./spec/preview.png).

Konwencja: na ścianie głównej X liczymy od lewego narożnika, tak jak widzi ją osoba stojąca w wiatrołapie. Na ścianie lewej podajemy odległość od narożnika ze ścianą główną. Z to wysokość od podłogi.

Oznaczenia: **[ustalone]** potwierdzone przez użytkownika; **[założenie]** przyjęte do szkicu, do potwierdzenia; **[propozycja]** z analizy, niepotwierdzona; **[do decyzji]** otwarte.

## 1. Otoczenie

### Ściana główna (z drzwiami do garażu)

- Szerokość 350, wysokość (do sufitu) 275. Po obu stronach narożniki. **[ustalone]**
- Drzwi do garażu: od 224 do 311 od lewego narożnika, szer. 87, wys. 207, **otwierane do garażu**. Na prawo od nich zostaje 39 ściany do narożnika. **[ustalone]**
- Zabudowa w lewym górnym narożniku: szer. 21,5, głęb. 16, wys. 19, czyli od 256 do sufitu. **[ustalone, pomiar 2026-12-20]**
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
- Podłoga: płytki z **ogrzewaniem podłogowym**. Meble są od spodu otwarte (bez wieńca dolnego i cokołu), więc ciepłe powietrze krąży, a buty schną na ciepłych płytkach. Siedziska stoją przed płytą na ścianie (1,8 + 0,2 luzu), a pod nimi i przed nimi podłoga jest odsłonięta (por. `.ai/lessons/ogrzewanie-podlogowe-nozki-i-szczelina-za-tylem.md`). **[ustalone]**
- Głębokość wiatrołapu od ściany głównej do frontu szafy naprzeciw: **prawie 200**. Przed siedziskami (35 + 2) zostaje ok. 163 przejścia. **[ustalone 2026-12-19]**

## 2. Założenia użytkownika

1. W narożniku słupek, w którym schowają się rozdzielnica i panel alarmu. **[ustalone]**
2. Obok dwa siedziska po ok. 80: jedno dla dorosłych, drugie dla dzieci, oba z miejscem na buty pod spodem. **[ustalone]**
3. Na ścianie głównej (garażowej) miejsce na wieszaki i otwarta półka na szaliki, czapki itp. **[ustalone]**
4. Haczyków nie da się przykręcić bezpośrednio do ściany (rury, kable). Na ścianę idzie płyta laminowana 18 mm, a do niej haczyki i półka. **[ustalone]**

## 3. Układ (ustalony)

Wszystko stoi wzdłuż ściany głównej, od lewego narożnika: **słupek 24 | siedzisko dorośli 80 | siedzisko dzieci 80 | 40 wolnego do drzwi garażu**. Kolejność i szerokości siedzisk są ustalone. **[ustalone 2026-12-19]**

### Słupek w narożniku

- **Dół i góra otwarte (półki), zamknięta tylko część z rozdzielnicą i alarmem, drzwiczkami narożnymi.** Drzwiczki mają kształt litery L: front i prawy bok otwierają się jednocześnie. **[ustalone 2026-12-19]**
- Rzut 24 × 22:
  - 24 wzdłuż ściany głównej: maskownica musi zmieścić w środku zabudowę 21,5, więc 21,5 + 0,7 luzu + bok 1,8 = 24 (zmiana 2026-12-20, wcześniej 22 – bok maskownicy wchodził w zabudowę);
  - 22 wzdłuż ściany lewej: co najmniej ok. 20,3 (rozdzielnica 18,5 + drzwiczki 1,8), najwyżej ok. 22,5, bo włączniki zaczynają się 23 od rogu.

  **Słupek sięga do samego sufitu i chowa zabudowę.** **[ustalone 2026-12-19]**
  - Korpus idzie od płytek do 256 (pod zabudowę). Wyżej stoi osobna **maskownica 256–275**: front i prawy bok z płyty 18 mm, docięte do sufitu na miejscu. Zakrywa zabudowę (21,5 × 16 × 19, luz 0,7 z boku i 4,2 od frontu), a od frontu jest w licu z drzwiami słupka.
  - Dlaczego dwie części: słupek w jednym kawałku do ok. 274,5 ma przekątną boku 275,4, więc nie da się go postawić pod sufitem 275 (patrz `.ai/lessons/korpus-pod-sufit-przekatna-przy-stawianiu.md`). Korpus do 256 ma przekątną ok. 257, więc staje bez problemu. Plecy i tak nie mogą wejść wyżej, bo przy ścianie głównej na 256–275 jest zabudowa.
  - Maskownica stoi na wieńcu górnym, jest do niego przykręcona od spodu i sklejona w narożniku. Montaż na stałe, bo w zabudowie nie ma nic, do czego trzeba mieć dostęp. **[ustalone 2026-12-19]**
- **Konstrukcja (pomysł użytkownika, 2026-12-19): plecy z płyty 18 mm zamiast HDF, bez prawego boku.** **[ustalone 2026-12-19]**
  - **Plecy 18 mm na całą wysokość (0–256) i na całą szerokość słupka (24), przy ścianie głównej.** To kręgosłup słupka. Do nich przykręcone są półki i wieńce, a na nich wiszą drzwi L.
  - **Bok lewy 18 mm tylko w dole (0–90, z otworem na gniazdko) i w górze (175–256).** W środku jest rozdzielnica i alarm. Półki trzymają się pleców i boku lewego, czyli z dwóch stron.
  - **Bez prawego boku**, więc otwarte półki w dole i w górze są dostępne od frontu i z prawej. W dole z prawej i tak stoi siedzisko (do wysokości 42).
  - Słupek stoi na płytkach bez wieńca dolnego. Ma wieniec górny na 256.
  - Słupek jest wysoki (256) i płytki (22), więc **musi mieć zabezpieczenie przed przewróceniem.** Wystarczą 1–2 wkręty u góry pleców w miejscu sprawdzonym wykrywaczem, albo skręcenie z siedziskiem dla dorosłych. **[do ustalenia z wykonawcą]**
- Część zamknięta 90–175 (rozdzielnica 103–123, alarm 138–149). Nad nią i pod nią półka. **[ustalone 2026-12-19]**
- Części otwarte:
  - dół 0–90 z półką na ok. 50,
  - góra 175–256 z półką na ok. 216.

  **[ustalone 2026-12-19]**
- **Gniazdko (15,5–23,5 od rogu, 24–32 od podłogi) jest w otwartym dole, więc kolizja znika.** Warunek: żadna półka nie może wypaść na wysokości 24–32. **[ustalone przez zmianę koncepcji]**
- Rozdzielnica jest podtynkowa. Jej drzwiczki (18,5) otwierane na prawo, z zawiasem ok. 2,1 od narożnika, kładą się przy otwarciu wzdłuż ściany głównej, tuż przed plecami słupka.
- **Drzwiczki narożne otwierane w prawo:**
  - **drzwi nie wystają poza plecy** (ustalone 2026-12-19). Skrzydło boczne (20,2) jest wpuszczone przed plecy. Opiera się o ich lico, a jego zewnętrzna powierzchnia jest w jednej linii z prawą krawędzią pleców (24 od narożnika). Z boku plecy i drzwi tworzą jedną płaszczyznę;
  - zawiasy puszkowe do drzwi wpuszczanych, 110° (np. Blum Clip top, wersja wpuszczana, z cichym domykiem), 3 sztuki. Prowadniki są przykręcone do lica pleców;
  - skrzydło frontowe (ok. 21,7) jest sklejone ze skrzydłem bocznym pod kątem 90°, np. na wpust i klej albo z narożnikowym profilem aluminiowym. Drzwi ważą ok. 4–5 kg;
  - drzwi obracają się przed licem pleców, więc płyta na ścianie może dochodzić do pleców bez luzu.
  - Otwarcie w lewo odpada, bo otwarte drzwiczki zasłoniłyby włączniki (23 od rogu, 103–127), a przy wejściu wieczorem włącza się światło i rozbraja alarm naraz.
  - Otwarte o 90° drzwiczki zajmują pas do ok. 44 od narożnika nad siedziskiem dla dorosłych. **Dlatego pierwszy haczyk dla dorosłych jest dopiero na ok. 50.**
  - Drzwiczki rozdzielnicy kontra plecy: zawias rozdzielnicy jest ok. 2,1 od narożnika, a plecy mają 1,8. Drzwiczki otworzą się do ok. 90° z luzem ok. 3 mm, **bez wycinania pleców**. Szerzej niż 90° się nie otworzą, bo oprą się o plecy, ale do przełączania bezpieczników to wystarczy. **[ustalone 2026-12-19, pomiar 2,1]**

  **[ustalone 2026-12-19; typ zawiasów i klejenie drzwi L do potwierdzenia z wykonawcą]**
- Wcześniej rozważane warianty (bok prawy w całości, listwa 5 cm z zawiasami; artefakt `wiatrolap_siedzisko-slupek-warianty.html`) zastąpił pomysł z plecami 18 mm. Plecy na całą wysokość dają sztywność i pełną powierzchnię pod zawiasy bez prawego boku.
- Alarm za drzwiczkami: przy wejściu trzeba je otworzyć, zanim minie czas na rozbrojenie. **[do potwierdzenia]**

### Siedziska z miejscem na buty

- Dwa osobne korpusy 80 szer. Dorośli przy słupku, dzieci bliżej garażu. **[ustalone 2026-12-19]**
- **Bez HDF z tyłu: siedziska przykręcone kątownikami do płyty na ścianie**, która je usztywnia. Stoją tuż przed płytą (0,2 luzu). **[ustalone 2026-12-19]**
- **Głębokość 35** od płyty (od ściany 37). Zmieszczą się najdłuższe buty dorosłych (ok. 31–33). **[ustalone 2026-12-19]** Przy kurtkach wiszących za plecami zostaje ok. 20–25 cm siedziska, co wystarcza do zakładania butów. Przejście przed siedziskami ma ok. 163.
- **Bez wieńca dolnego: boki stoją bezpośrednio na płytkach, siedzisko leży na bokach.** Dolny poziom butów to sama podłoga, a między podłogą a siedziskiem jest jedna półka. Daje to **2 poziomy na buty**. **[ustalone 2026-12-19]**
  - Dorośli: płyta siedziska na 42, poziomy po ok. **19,2** w świetle. **[ustalone 2026-12-19]**
  - Dzieci: płyta siedziska na 30, poziomy po ok. **13,2** (buty 5-latka, trampki i sandały; zimowe buty dzieci mogą stać w wyższym dole siedziska dla dorosłych). **[ustalone 2026-12-19]**
- **Poduszki na obu siedziskach.** **[ustalone 2026-12-19]**
  - Dorośli: ok. 5 cm, siedzenie z poduszką na ok. 47.
  - Dzieci: ok. 3 cm, siedzenie z poduszką na ok. 33.

  Dzieci mają ok. 5 lat, a krzesło dla tego wzrostu ma ok. 31 (PN-EN 1729, rozmiar 2), więc 33 jest lekko na wyrost. Wysokości płyt są obniżone o grubość poduszek względem pierwszej propozycji (45 / 33 bez poduszek). **[ustalone 2026-12-19]**
- Jak to wygląda: od frontu widać tylko dwa boki 18 mm do samej podłogi, siedzisko na górze i półkę w środku. Nie ma cokołu ani szczeliny pod spodem. Buty na dole stoją na ciepłych płytkach, więc szybko schną.
- Na co uważać bez wieńca:
  - Dolne krawędzie boków stoją na płytkach, na które spływa woda i błoto z butów. Trzeba je okleić obrzeżem ABS 2 mm i podłożyć stopki (filcowe albo plastikowe), żeby płyta nie ciągnęła wody.
  - Sztywność korpusu zapewniają siedzisko, półka i kątowniki do płyty na ścianie (HDF nie ma). Szczelina przy płycie to tylko 0,2, więc buty w nią nie wpadną.
  - Płytki mogą być nierówne. Bez nóżek nie ma regulacji, więc ewentualnie trzeba podkleić podkładki pod boki.

  **[do potwierdzenia z wykonawcą]**

### Płyta na wieszaki i półka

- **Płyta 18 mm na ścianie od podłogi do 190, od pleców słupka (24) do 184 (160 szer.).** Jedna formatka 160 × 190 (mieści się w arkuszu 2800 × 2100). Plecy słupka i płyta tworzą jedną płaszczyznę na ścianie, od narożnika do końca siedzisk. **[ustalone 2026-12-19, obniżona o 5 cm 2026-12-21]**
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
  - rząd dla dorosłych na 170, co ok. 20, od ok. 50 od narożnika (poza zasięgiem drzwiczek narożnych) do końca płyty – 7 haczyków;
  - rząd dla dzieci na 115, nad siedziskiem dla dzieci – 4 haczyki.

  **[ustalone wstępnie 2026-12-19: „na razie ok”]**
- Półka otwarta na szaliki i czapki: głęb. 20, wierzch na 190, na całą szerokość płyty, **bez rantu i boków**, przykręcona do płyty na wspornikach (słupek nie ma prawego boku, więc z lewej nie ma się czego trzymać). **[ustalone 2026-12-19; obniżona o 5 cm i zwężona z 30 do 20 2026-12-21]**

## 4. Otwarte pytania

Brak. Do ustalenia z wykonawcą w fazie 2/3:
- typ zawiasów do drzwi L i sposób sklejenia skrzydeł;
- zabezpieczenie słupka przed przewróceniem;
- mocowanie płyty na ścianie w miejscach bez rur i kabli.
