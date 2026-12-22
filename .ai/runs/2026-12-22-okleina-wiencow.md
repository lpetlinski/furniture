# Okleina wieńców: krawędzie stykające się z widoczną

- Cel: doprecyzować standard okleiny wieńców (oklejone też krawędzie stykające się z widoczną; tył wieńca górnego, gdy jego wierzch jest widoczny i HDF go nie zakrywa) i poprawić okleiny w `szafa_wiatrolap`, `polki_pokoj`, `wiatrolap_siedzisko`, `wneka_pod_schodami`.
- Specyfikacje: [szafa_wiatrolap](../../szafa_wiatrolap/szafa_wiatrolap.md), [polki_pokoj](../../polki_pokoj/polki_pokoj.md), [wiatrolap_siedzisko](../../wiatrolap_siedzisko/wiatrolap_siedzisko.md), [wneka_pod_schodami](../../wneka_pod_schodami/wneka_pod_schodami.md)
- Status: done

## 2026-12-22
- AGENTS.md, „Standardy okleiny”, nowy pkt 7 (wieńce i płyty w ich roli: blat, siedzisko, listwa zawiasowa, płyta stała); pkt 2 odsyła do wyjątku. Okleiny wieńców poprawione w czterech meblach, formatki i koszty wygenerowane ponownie.
- Decyzje: tył blatu modułu 3 w `polki_pokoj` bez okleiny (HDF we frezie dochodzi do wierzchu blatu i zasłania krawędź); siedziska w `wiatrolap_siedzisko` oklejone na obwodzie (wierzch widoczny, brak HDF); w `polki_pokoj` usunięty parametr `okl_x` (wszystkie wieńce mają teraz przód i oba końce). Krawędź docinana na miejscu zostaje bez okleiny.
