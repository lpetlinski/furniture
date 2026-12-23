---
name: openscad-intersection-w-podgladzie-render
description: Płyta przycięta intersection() (np. front pod skos) w podglądzie OpenSCAD wygląda jak pełny prostokąt; owiń ją w render()
metadata:
  type: lessons
---

Front nad regałem w `wneka_pod_schodami` to `plyta()` (prostokątny obrys, żeby trafił na listę formatek) przycięta `intersection()` z graniastosłupem trapezu. W zwykłym podglądzie (OpenCSG, z którego korzysta skill `render-mebla`) cały prostokąt był narysowany razem z linią skosu, więc wyglądało to, jakby front wchodził w sufit. Tryb `--render` (CGAL) pokazywał poprawny trapez.

Co robić: płytę przyciętą do nieprostokątnego kształtu owiń w `render() intersection() { plyta(...); kształt; }`. Podgląd liczy wtedy tę część w CGAL, a kolor nadany z zewnątrz zostaje. W nazwie formatki opisz kształt (np. wysokości trapezu), bo `plyta()` wypisuje tylko prostokątny obrys.
