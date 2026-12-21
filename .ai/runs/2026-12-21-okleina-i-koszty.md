# Okleina, formatki i koszt orientacyjny czterech mebli

- Cel: zdefiniować w plikach `.scad` okleinę krawędzi (`plyta(okleina=...)`) zgodnie z zasadami, wygenerować listy formatek (skill `formatki-mebla`) i podliczyć orientacyjny koszt (płyty forplyt, cięcie, okleina, okucia Blum) dla: `polki_pokoj`, `szafa_wiatrolap`, `wiatrolap_siedzisko`, `wneka_pod_schodami`. Okleiny sprawdzone subagentem aż do braku błędów.
- Specyfikacje: [polki_pokoj](../../polki_pokoj/polki_pokoj.md), [szafa_wiatrolap](../../szafa_wiatrolap/szafa_wiatrolap.md), [wiatrolap_siedzisko](../../wiatrolap_siedzisko/wiatrolap_siedzisko.md), [wneka_pod_schodami](../../wneka_pod_schodami/wneka_pod_schodami.md)
- Status: done

## 2026-12-21
- `okleina=`, `nazwa=` (i `material=` dla frontów MDF) w każdym `plyta()` czterech mebli; nowa sekcja „Standardy okleiny” w AGENTS.md (widoczne oklejone, przy ścianie/płycie/stałym froncie nie, fronty laminowane na obwodzie, MDF lakierowany bez okleiny, strefa mokra: dolne krawędzie na podłodze). Wygenerowane `formatki.csv`/`formatki.md` i sekcja „Koszt orientacyjny”.
- Decyzje/pułapki: fronty frezowane wnęki pod schodami przyjęte jako MDF lakierowany (frez wymaga MDF, dopisane w spec jako założenie); w siedzisku `plyta_s` „+X” = lewa krawędź. Weryfikacja subagentem: runda 1 znalazła brak okleiny końca wieńca górnego kolumny przed płytszą szafką 4a (poprawione, lesson), runda 2 bez błędów.
- Ceny: brak dostępu do sieci w sesji (WebSearch/WebFetch zablokowane), więc stawki to szacunek z typowych cen, do potwierdzenia w cenniku forplyt i u dostawcy Blum.
- Do zrobienia (poza zadaniem): blat modułu 3 w `polki_pokoj` leży na Y 0,5–40 zamiast do lica frontów; HDF regału koliduje z płytą stałą we wnęce; skrzynki szuflad do przeliczenia pod Blum Tandem.

## 2026-12-21 (2)
- Poprawki znalezione przy weryfikacji: `polki_pokoj` — blat modułu 3 od HDF do lica frontów (Y 2,3–41,8, zgodnie ze spec), listwa maskująca 2 cm w kanale (nie nachodzi na HDF), fronty na `front_zakres()` (4 mm) zamiast 3 mm; spec, szkic.py/szkic.html/preview.png zaktualizowane.
- `wneka_pod_schodami` — płyta stała pod regałem od X = 0,3 (HDF regału nie wchodzi w nią), front regału 4 mm nad frontem skrzyni 2 (wcześniej 2 mm); spec zaktualizowana.
- Formatki i koszty obu mebli wygenerowane ponownie. Zostaje: skrzynki szuflad do przeliczenia pod Blum Tandem (wymaga katalogu).

## 2026-12-21 (3)
- Poprzedni wpis błędnie podawał, że koszty zostały odświeżone: skrypt kosztów był w katalogu tymczasowym sesji i zniknął. Teraz skrypt jest w repo (`libs/koszty/koszty_mebla.py`, okucia w `libs/koszty/okucia/<mebel>.json`), a sekcje kosztów wszystkich czterech mebli są wygenerowane ponownie (zmiany o pojedyncze złote).
