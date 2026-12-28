# Wiatrołap, siedzisko: specyfikacja (faza analizy)

Mebel w wiatrołapie przy ścianie z drzwiami do garażu. Wszystkie wymiary w cm.

Status fazy: **zamknięta** (2026-12-19; słupek zmieniony 2026-12-28: klapa nad rozdzielnicą zamiast drzwi L, potem dopasowana do rozdzielnicy). Szkic: [`spec/szkic.html`](./spec/szkic.html), generator `spec/szkic.py` (skill `szkic-mebla`), podgląd [`spec/preview.png`](./spec/preview.png).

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

- **Słupek bez drzwi: same otwarte półki, a bok lewy to jeden panel na ścianie lewej. W panelu jest klapa opadająca nad rozdzielnicą i otwór na panel alarmu.** Drzwi L odpadły (zmiana 2026-12-28): klejony narożnik trudno zrobić estetycznie, a alarm ma być dostępny bez otwierania czegokolwiek. **[ustalone 2026-12-28]**
- Rzut 24 × 22:
  - 24 wzdłuż ściany głównej: maskownica musi zmieścić w środku zabudowę 21,5, więc 21,5 + 0,7 luzu + bok 1,8 = 24 (zmiana 2026-12-20, wcześniej 22 – bok maskownicy wchodził w zabudowę);
  - 22 wzdłuż ściany lewej: zakrywa rozdzielnicę (18,5), najwyżej ok. 22,5, bo włączniki zaczynają się 23 od rogu.

  **Słupek sięga do samego sufitu i chowa zabudowę.** **[ustalone 2026-12-19]**
  - Korpus idzie od płytek do 256 (pod zabudowę). Wyżej stoi osobna **maskownica 256–275**: front i prawy bok z płyty 18 mm, docięte do sufitu na miejscu. Zakrywa zabudowę (21,5 × 16 × 19, luz 0,7 z boku i 4,2 od frontu), a od frontu jest w licu z wolną krawędzią słupka.
  - Dlaczego dwie części: słupek w jednym kawałku do ok. 274,5 ma przekątną boku 275,4, więc nie da się go postawić pod sufitem 275 (patrz `.ai/lessons/korpus-pod-sufit-przekatna-przy-stawianiu.md`). Korpus do 256 ma przekątną ok. 257, więc staje bez problemu. Plecy i tak nie mogą wejść wyżej, bo przy ścianie głównej na 256–275 jest zabudowa.
  - Maskownica stoi na wieńcu górnym, jest do niego przykręcona od spodu i sklejona w narożniku. Montaż na stałe, bo w zabudowie nie ma nic, do czego trzeba mieć dostęp. **[ustalone 2026-12-19]**
- **Konstrukcja (pomysł użytkownika, 2026-12-19): plecy z płyty 18 mm zamiast HDF, bez prawego boku.** **[ustalone 2026-12-19]**
  - **Plecy 18 mm na całą wysokość (0–256) i na całą szerokość słupka (24), przy ścianie głównej.** To kręgosłup słupka. Do nich przykręcone są półki, wieniec i bok lewy.
  - **Bok lewy 18 mm na całą wysokość, jako panel na ścianie lewej (od pleców do 22 od rogu):** dół 0–98,4 z otworem na gniazdko, góra 125,8–254,2 z otworem na alarm. Między nimi jest klapa nad rozdzielnicą. Półki trzymają się pleców i boku lewego, czyli z dwóch stron. **[ustalone 2026-12-28]**
  - **Bez prawego boku i bez frontu**, więc wszystkie półki są dostępne od frontu i z prawej. W dole z prawej i tak stoi siedzisko (do wysokości 42).
  - Słupek stoi na płytkach bez wieńca dolnego. Ma wieniec górny na 256.
  - Słupek jest wysoki (256) i płytki (22), więc **musi mieć zabezpieczenie przed przewróceniem.** Wystarczą 1–2 wkręty u góry pleców w miejscu sprawdzonym wykrywaczem, albo skręcenie z siedziskiem dla dorosłych. **[do ustalenia z wykonawcą]**
- Półki (od dołu): 50, **98,4 (pod klapą)**, **124 (nad klapą, na wierzchu miejsce na klucze)**, 175, 216, wieniec 256. Obie półki przy klapie wynikają z rozdzielnicy (103–123): dolna leży tak, by otwarta klapa była 1 cm pod drzwiczkami rozdzielnicy, górna 1 cm nad rozdzielnicą. Półki 98,4 i 124 idą na całą szerokość słupka, także nad i pod klapą. Pozostałe leżą między bokiem lewym a wolną prawą krawędzią. **[ustalone 2026-12-28, półki przy klapie przesunięte 2026-12-28]**
- Przegródki: 0–50 i 51,8–98,4 otwarte (w dole gniazdko), 100,2–124 to klapa, 125,8–175 to wnęka z alarmem na lewej ściance, 176,8–216 i 217,8–254,2 otwarte.
- **Gniazdko (15,5–23,5 od rogu, 24–32 od podłogi) jest w otwartym dole, za wycięciem w boku lewym.** Warunek: żadna półka nie może wypaść na wysokości 24–32. **[ustalone przez zmianę koncepcji]**
- Rozdzielnica jest podtynkowa. Jej drzwiczki (18,5) otwierane na prawo, z zawiasem ok. 2,1 od narożnika, kładą się przy otwarciu wzdłuż ściany głównej, tuż przed plecami słupka. Otworzą się do ok. 90° z luzem ok. 3 mm, **bez wycinania pleców**. **[ustalone 2026-12-19, pomiar 2,1]**
- **Klapa opadająca nad rozdzielnicą** (pomysł użytkownika, 2026-12-28): **[ustalone 2026-12-28]**
  - **dopasowana do rozdzielnicy (zmiana 2026-12-28):** płyta 18 mm, 20,2 × 23,6 (100,2–123,8 od podłogi, od pleców, czyli 1,8 od rogu, do 22), wpuszczona w bok lewy między półki 98,4 i 124, w licu panelu. Zakrywa rozdzielnicę (103–123, 0–18,5) z zapasem;
  - **bez szczelin do pleców i półki pod klapą**: zawias jest u dołu, a oś obrotu jest równoległa do pleców, więc te krawędzie się nie przesuwają. Zostaje tylko luz 2 mm pod półką nad klapą, bo górna zewnętrzna krawędź przy obrocie wychodzi ok. 0,7 mm wyżej (sprawdza `assert`). To odstępstwo od szczeliny 4 mm ze standardu frontów;
  - zawiasy do klap opadających (np. Blum albo GTV) u dołu, z prowadnikami na półce 98,4, 2 sztuki;
  - u góry 2 zatrzaski magnetyczne pod półką 124 i frez pod palec w górnej krawędzi;
  - otwiera się w stronę wnętrza słupka i kładzie się na półce 98,4 (filcowa podkładka), **bez podpórki**. Wystaje wtedy ok. 7 cm poza słupek, wysoko nad siedziskiem. Waży poniżej 1 kg;
  - otwarta klapa leży na 100,2–102, a rozdzielnica zaczyna się na 103, więc drzwiczki rozdzielnicy otwierają się nad klapą do pełnych 90° z zapasem 1 cm (sprawdza `assert` w modelu);
  - kolejność: najpierw klapa, potem drzwiczki rozdzielnicy (przy zamykaniu odwrotnie). **Przegródka 100,2–124 musi zostać pusta**, bo klapa zatacza w niej łuk i leży potem na półce 98,4.
  - Wcześniej rozważane (artefakty `wiatrolap_siedzisko-slupek-a-b.html`, `wiatrolap_siedzisko-slupek-panel.html`): drzwi L, stały front z klapką z boku, panel naklejony na drzwiczki rozdzielnicy. Odrzucona została też klapa na zawiasach od rogu, bo kładłaby się tam, gdzie drzwiczki rozdzielnicy, i te otworzyłyby się tylko do ok. 46°.
- **Alarm z dostępem bezpośrednim:** w boku lewym jest otwór 12,6 × 11,6 (luz 3 mm wokół panelu alarmu, 138–149, 4–16 od rogu), a alarm jest w nim mniej więcej w licu płyty. Widać go od wejścia przez otwarty front wnęki 129,8–175. **[ustalone 2026-12-28]**
- **Do sprawdzenia na miejscu:** grubość panelu alarmu (przy mniej niż ok. 1,8 cm schowa się w otworze), czy z drzwiczek rozdzielnicy nie wystaje zamek (wtedy klapę trzeba od spodu podfrezować) i czy dolna krawędź drzwiczek rozdzielnicy nie jest niżej niż 103. **[do sprawdzenia]**
- Pierwszy haczyk dla dorosłych jest na ok. 50 od narożnika. Kiedyś wynikało to z zasięgu drzwi L, teraz klapa nie zajmuje miejsca nad siedziskiem. Rząd zostaje bez zmian. **[ustalone 2026-12-19]**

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
  - rząd dla dorosłych na 170, co ok. 20, od ok. 50 od narożnika do końca płyty – 7 haczyków;
  - rząd dla dzieci na 115, nad siedziskiem dla dzieci – 4 haczyki.

  **[ustalone wstępnie 2026-12-19: „na razie ok”]**
- Półka otwarta na szaliki i czapki: głęb. 20, wierzch na 190, na całą szerokość płyty, **bez rantu i boków**, przykręcona do płyty na wspornikach (słupek nie ma prawego boku, więc z lewej nie ma się czego trzymać). **[ustalone 2026-12-19; obniżona o 5 cm i zwężona z 30 do 20 2026-12-21]**

## 4. Kolorystyka (ustalona 2026-12-28)

Otoczenie: ściany Flügger Dawn 01 (ciepły jasny beż), podłoga z płytek w kolorze i fakturze dębu. Szafa naprzeciw ([`szafa_wiatrolap`](../szafa_wiatrolap/szafa_wiatrolap.md)) ma białe fronty. **[ustalone]**

- **Dekor dębu (płyta laminowana 18 mm ze strukturą):** słupek (plecy, boki, półki, wieniec, maskownica, klapa), siedziska (boki, półki na buty, blat) i półka na szaliki. Słupek i siedziska tworzą drewnianą ramę w kształcie litery L, a półka zamyka ją od góry. Dąb ze strukturą kryje kurz, piasek i ślady butów lepiej niż biel i beż. **[ustalone 2026-12-28]**
- **Biała płyta laminowana 18 mm:** tylko płyta na ścianie pod haczyki. Nawiązuje do białej szafy, a laminat w kolorze ściany i tak nie trafiłby idealnie w farbę. **[ustalone 2026-12-28]**
- Dekor dębu trzeba wybrać z płytką z podłogi w ręce. Ma być wyraźnie jaśniejszy albo cieplejszy od niej, a nie prawie taki sam. Propozycje: Egger H1145 Dąb Bardolino naturalny, H1180 Dąb Halifax naturalny (kody do sprawdzenia w ofercie forplyt.pl). **[do wyboru na próbkach]**
- **Słoje:** w elementach pionowych słupka (plecy, boki, klapa) słoje idą pionowo. Boki lewe słupka i klapę trzeba wyciąć z jednego pasa płyty, żeby wzór przechodził przez klapę. To trzeba zaznaczyć w zamówieniu (kierunek słojów na długości). **[ustalone 2026-12-28]**
  - Na liście formatek dąb ma pierwszy wymiar wzdłuż słojów, a drugi w poprzek (`slojenie` w `plyta()`). Pionowo (wzdłuż wysokości): plecy, boki lewe, klapa, maskownica (front i bok), boki siedzisk. Wzdłuż ściany: półki słupka, wieniec, siedziska, półki na buty, półka na szaliki. Biała płyta jest bez kierunku. **[ustalone 2026-12-28]**
- Otwór na alarm w dębowym boku: krawędzie oklejone obrzeżem w dekorze dębu (ręcznie) albo cienka czarna ramka wokół panelu. **[do wyboru z wykonawcą]**
- Obrzeża ABS w dekorze płyty. Haczyki czarne matowe. Poduszki ciemniejsze (np. oliwka albo szarobrązowy), z pokrowcami do prania. **[propozycja]**
- Biała płyta to jedna formatka 190 × 160 z całego arkusza. Resztę arkusza warto wykorzystać przy innym meblu z białej płyty (np. przy zamówieniu korpusu szafy), bo inaczej koszt białej płyty będzie wyższy niż w wycenie.

## 5. Otwarte pytania

Brak. Do ustalenia z wykonawcą w fazie 2/3:
- typ zawiasów do klapy opadającej i zatrzasków magnetycznych;
- zabezpieczenie słupka przed przewróceniem;
- mocowanie płyty na ścianie w miejscach bez rur i kabli.
