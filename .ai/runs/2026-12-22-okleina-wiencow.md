# Okleina wieńców: krawędzie stykające się z widoczną

- Cel: doprecyzować standard okleiny wieńców (oklejone też krawędzie stykające się z widoczną; tył wieńca górnego, gdy jego wierzch jest widoczny i HDF go nie zakrywa) i poprawić okleiny w `szafa_wiatrolap`, `polki_pokoj`, `wiatrolap_siedzisko`, `wneka_pod_schodami`.
- Specyfikacje: [szafa_wiatrolap](../../szafa_wiatrolap/szafa_wiatrolap.md), [polki_pokoj](../../polki_pokoj/polki_pokoj.md), [wiatrolap_siedzisko](../../wiatrolap_siedzisko/wiatrolap_siedzisko.md), [wneka_pod_schodami](../../wneka_pod_schodami/wneka_pod_schodami.md)
- Status: done

## 2026-12-22
- AGENTS.md, „Standardy okleiny”, nowy pkt 7 (wieńce i płyty w ich roli: blat, siedzisko, listwa zawiasowa, płyta stała); pkt 2 odsyła do wyjątku. Okleiny wieńców poprawione w czterech meblach, formatki i koszty wygenerowane ponownie.
- Decyzje: tył blatu modułu 3 w `polki_pokoj` bez okleiny (HDF we frezie dochodzi do wierzchu blatu i zasłania krawędź); siedziska w `wiatrolap_siedzisko` oklejone na obwodzie (wierzch widoczny, brak HDF); w `polki_pokoj` usunięty parametr `okl_x` (wszystkie wieńce mają teraz przód i oba końce). Krawędź docinana na miejscu zostaje bez okleiny.

## 2026-12-22 (2)
- Formatki w cm zamiast mm: `formatki_mebla.py` zapisuje długość i szerokość w cm (do 0,05 cm), grubość dalej w mm (jak w nazwie materiału); wewnętrznie liczy w mm (grupowanie, kontrola arkusza). `libs/koszty/koszty_mebla.py` czyta kolumny `[cm]`. SKILL.md zaktualizowany.
- Formatki i koszty czterech mebli wygenerowane ponownie; koszty bez zmian (kontrola przeliczenia). Ręczne tabele poglądowe w `szafa_wiatrolap/formatki.md` i `wiatrolap_siedzisko/formatki.md` też przeliczone na cm.

## 2026-12-22 (3)
- `duza_garderoba`: pierwsza lista formatek (`formatki.csv`, `formatki.md`, w cm). Poprawiona literówka materiału `"biala"` → `"biała"` (2 płyty trafiały do osobnej tabeli). Brak `POKAZ_OTOCZENIE` w pliku, ale ściany nie idą przez `plyta()`, więc lista jest czysta; brak pliku okuć, więc bez sekcji kosztów.
