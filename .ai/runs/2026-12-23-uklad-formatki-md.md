# Układ pliku formatki.md

- Cel: ustalić stały układ `formatki.md` (wzór: `szafa_wiatrolap/formatki.md`) i dopasować do niego skill `formatki-mebla` oraz `libs/koszty/koszty_mebla.py`.
- Specyfikacja: nie dotyczy (narzędzia); przykład: [`szafa_wiatrolap/formatki.md`](../../szafa_wiatrolap/formatki.md)
- Status: done

## 2026-12-23
- Układ: tytuł → „Pozostałe elementy (nie formatki)” (ręcznie) → „Lista dla hurtowni” (bez opisu źródła i metody) → „Koszt orientacyjny” (najpierw tabele, potem założenia). Opis w SKILL.md i AGENTS.md (standard nazewnictwa pkt 5).
- `formatki_mebla.py`: nagłówek bez „(wygenerowana z …)”, bez akapitu wstępnego; nowy plik dostaje szablon „Pozostałe elementy”. `koszty_mebla.py`: założenia pod tabelami, bez zdania o skrypcie.
- `szafa_wiatrolap/formatki.md`: usunięte ręczne tabele i opisy (są w specyfikacji), wygenerowane od nowa. CSV bez zmian; koszt spadł z 4960 do 4910 zł, bo stara wycena nie była odświeżona po ostatniej zmianie formatek.
- Do zrobienia (opcjonalnie): ten sam układ w pozostałych meblach (`duza_garderoba`, `polki_pokoj`, `wiatrolap_siedzisko`, `wneka_pod_schodami`).

## 2026-12-23 (2)
- Koszt orientacyjny: z założeń usunięty wstęp o źródle cen i punkt o okuciach, zostały same ceny jednostkowe (skrypt + SKILL.md).
- `szafa_wiatrolap/formatki.md`: do „Pozostałych elementów” dopisane nóżki kuchenne (10 szt.) z klipsami cokołu — były w specyfikacji, brakowało ich na liście. W wycenie nadal ich nie ma.

## 2026-12-23 (3)
- Nowy układ w pozostałych meblach z formatkami: `duza_garderoba`, `polki_pokoj`, `wiatrolap_siedzisko`, `wneka_pod_schodami`. Listy „Pozostałe elementy” zebrane ze specyfikacji, `ECHO: "OKUCIE"` i `libs/koszty/okucia/*.json` (duza_garderoba nie ma specyfikacji — drążek z modelu).
- wiatrolap_siedzisko: usunięte ręczne tabele formatek; zostały okucia, dopisany profil narożny i obrzeże do ręcznego oklejenia wycięcia na gniazdko.
- Wszystkie CSV bez zmian; wycena wneki 3190 → 3270 zł (stara nie była odświeżona po zmianie formatek).
