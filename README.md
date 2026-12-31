# uxiGL Flutter — Liquid Glass & Dinamik Tonal Tasarım Sistemi Paketi

> https://uxigl.truncgil.com/ adresindeki uxiGL Liquid Glass & Dinamik Tonal tasarım standardının, OSGL benzeri tema preset altyapısı, etkileşimli landing page/playground ve `pub.dev` yayınıyla birlikte Flutter paketi (`truncgil_uxigl`) olarak geliştirilmesi.

- **Portal:** [intern.truncgil.com](https://intern.truncgil.com) (Proje #4)
- **Kanban Board:** [uxiGL Flutter Kanban Board](https://github.com/users/umitunc/projects/5)
- **Gereksinim Kılavuzu (PRD):** [docs/REQUIREMENTS.md](docs/REQUIREMENTS.md)
- **Web Standardı:** [uxigl.truncgil.com](https://uxigl.truncgil.com/)
- **Zorluk / Tahmini Süre:** `intermediate` · 8 hafta (`28.12.2026 – 19.02.2027`)
- **Teknolojiler:** `Flutter 3.24+` · `Dart 3` · `Material 3` · `Flutter Web` · `pub.dev` · `GitHub Actions`

## Proje Ekibi
- **Mehmet Salih Demirci** (`@Salihdemircii47`) — Flutter Developer *(Staj: `28.12.2026 – 02.04.2027`)*

## 8 Haftalık Milestone Programı
| Milestone | Tarih Aralığı | Kapsam |
| :--- | :--- | :--- |
| **M1** | `28.12.2026 – 08.01.2027` | Paket iskeleti, CI, web token eşleme, **6 hazır palet (`const`) + özel `seedPalette` otomatik üretim**, `ThemeExtension` |
| **M2** | `11.01.2027 – 22.01.2027` | `UxiGlassSurface`, performans fallback (`high`/`balanced`/`reduced`), eylem/girdi/seçim/yüzey bileşenleri |
| **M3** | `25.01.2027 – 05.02.2027` | Veri/geri bildirim/yükleme/navigasyon bileşenleri (25+ widget) ve **OSGL** tema paketi |
| **M4** | `08.02.2027 – 19.02.2027` | Flutter Web **Landing Page + Canlı Playground**, Golden/E2E testler, `dartdoc`, `pana >= 140/160` ve `v0.1.0` |

## Çalışma Kuralları (Fork & PR)
1. Bu repoyu kendi GitHub hesabınıza **fork** edin (`https://github.com/umitunc/uxigl-flutter`).
2. [uxiGL Flutter Kanban Board](https://github.com/users/umitunc/projects/5) üzerindeki **M1** görevlerinden başlayarak issue altına `/assign` yazıp üzerinize alın (maks. 2 aktif görev).
3. Her görev için ayrı bir branch açın (`feat/...`), **200–300 satır** dosya sınırı ve SOLID/Clean Architecture ilkelerine uyarak PR açın (`Closes #<issue-no>`).
4. `main` dalına doğrudan push yapılmaz; tüm PR'lar Code Review ve CI kontrolleri sonrasında birleştirilir.
