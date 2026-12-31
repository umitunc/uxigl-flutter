# uxiGL Flutter — Proje Gereksinim Kılavuzu (PRD)

## 1. Yönetici Özeti & Problem Tanımı

Her yeni Flutter projesinde tasarım sistemini, renk paletlerini, cam/derinlik (glassmorphism) efektlerini, tipografi ölçeklerini ve temel UI bileşenlerini sıfırdan kurgulamak ciddi zaman kaybına ve ürünler arası görsel tutarsızlığa yol açmaktadır. Web/React ekosisteminde [uxigl.truncgil.com](https://uxigl.truncgil.com/) ile tanımlanan **uxiGL (Liquid Glass × Dinamik Tonal)** tasarım standardı ve **OSGL** gibi tematik şablonlar, şu an Flutter tarafında doğrudan kullanılabilir resmi bir paket olarak bulunmamaktadır.

Bu projenin amacı; `uxiGL` tasarım standardını, genişletilebilir tema preset mimarisini (başta **OSGL** olmak üzere farklı ürün temaları oluşturmaya imkan tanıyan yapıyı), etkileşimli dokümantasyon/landing page uygulamasını ve açık kaynak `pub.dev` paketini (`truncgil_uxigl`) Flutter ekosistemine kazandırmaktır. Böylece geliştiriciler her projede tekrar tasarım sorunu yaşamadan tek bir `pubspec.yaml` bağımlılığı ile tutarlı, modern ve yüksek performanslı Flutter uygulamaları geliştirebilecektir.

---

## 2. Hedef Kitle & Değer Önerisi

- **Truncgil Ürün & Stajyer Ekipleri:** Web (`uxigl.truncgil.com`) ile Flutter (mobil, masaüstü, web) projeleri arasında birebir görsel dil ve token uyumu.
- **Açık Kaynak Flutter Geliştiricileri (`pub.dev`):** Material 3 uyumlu, `ThemeExtension` tabanlı, hem standart kurumsal uygulamalar hem de OSGL tarzı zengin masaüstü/panel arayüzleri için hazır Liquid Glass bileşen kütüphanesi.
- **Tasarımcılar & Ürün Yöneticileri:** Canlı **Landing Page + Playground** üzerinden `seedPalette`, koyu/açık mod, cam yoğunluğu ve OSGL şablonlarını kod yazmadan deneyimleyebilme.

---

## 3. MVP Kapsamı (8 Hafta)

### Kapsam İçi (In Scope)

- [ ] **`truncgil_uxigl` Paket Çekirdeği:** Dart 3 & Flutter 3.24+ uyumlu, Android, iOS, Web, Windows, macOS ve Linux hedeflerini destekleyen modüler paket mimarisi.
- [ ] **uxiGL Design Tokens & Dinamik Tonal Motor:** `uxigl.truncgil.com` standardına uyumlu renk, yüzey, kenarlık, tipografi, radius, spacing ve animasyon süre token'ları; `seedPalette` üzerinden otomatik Light/Dark/System tonal palet üretimi.
- [ ] **Liquid Glass Yüzey Katmanı (`UxiGlassSurface`):** Blur yarıçapı, opasite, kenar parlaklığı (specular border) ve performans seviyesi (`high`, `balanced`, `reduced`) destekleyen, düşük donanımda veya erişilebilirlik "reduce transparency" modunda güvenli fallback sunan cam katmanı.
- [ ] **Çekirdek Erişilebilir Bileşen Seti (25+ Widget):**
  - Eylem & Girdi: `UxiButton`, `UxiIconButton`, `UxiTextField`, `UxiSelect`, `UxiSwitch`, `UxiCheckbox`, `UxiRadio`, `UxiSlider`
  - Yüzey & Veri: `UxiCard`, `UxiBadge`, `UxiChip`, `UxiAvatar`, `UxiDivider`, `UxiListTile`, `UxiAccordion`, `UxiDataTable`
  - Geri Bildirim & Katman: `UxiDialog`, `UxiBottomSheet`, `UxiToast`, `UxiTooltip`, `UxiProgress`, `UxiSkeleton`
  - Navigasyon & Yerleşim: `UxiAppBar`, `UxiNavigationRail`, `UxiBottomNav`, `UxiTabs`, `UxiDrawer`, `UxiScaffold`
- [ ] **Tema Preset Mimarisi & OSGL Teması:** `UxiThemePreset` arayüzü ile özel tema/şablon oluşturma altyapısı; referans uygulama olarak **OSGL Teması** (`OsglThemePreset`, `OsglWindow`, `OsglDock`, `OsglTopBar`, `OsglWorkspaceShell`).
- [ ] **Landing Page, Canlı Playground & Dokümantasyon:** `example/` projesi üzerinden Flutter Web olarak yayınlanabilir etkileşimli dokümantasyon sitesi (Hero/Landing, canlı tema & `seedPalette` seçici, OSGL canlı önizleme, bileşen kataloğu ve kopyalanabilir Dart kod blokları).
- [ ] **`pub.dev` Yayın Hazırlığı & Otomasyon:** Eksiksiz `README.md`, `CHANGELOG.md`, MIT `LICENSE`, tüm public API'ler için `dartdoc` açıklamaları, `dart pub publish --dry-run` sıfır hata doğrulaması ve `pana` kalite kontrolü.

### Kapsam Dışı (Out of Scope)

- `SheetGL` (tam fonksiyonlu Excel/formül motorlu tablo paketi) — v2 ayrı eklenti paketi (`truncgil_sheetgl`).
- `FileManGL` (sanal dosya sistemi yöneticisi) — v2 ayrı eklenti paketi (`truncgil_filemangl`).
- Özel 3D WebGL/GLSL sıvı kırılma (refraction) görsel shader editörü.
- Figma Tokens Studio çift yönlü otomatik senkronizasyon CLI aracı.

---

## 4. Fonksiyonel Gereksinimler

| Kod | Modül | Açıklama | Öncelik |
| --- | --- | --- | --- |
| FR-01 | Token & Tonal Motor | Tek bir `seedPalette` ve `Brightness` girdisinden tutarlı yüzey, metin, vurgu ve cam katman renkleri üretilmelidir. | Kritik |
| FR-02 | ThemeExtension Entegrasyonu | `Theme.of(context).extension<UxiThemeData>()` ve `context.uxi` kısayolu ile tüm alt widget'lardan tip güvenli erişim sağlanmalıdır. | Kritik |
| FR-03 | Liquid Glass Katmanı | `UxiGlassSurface`, blur/tint/border token'larını uygulamalı; `UxiPerformanceTier.reduced` modunda `BackdropFilter` maliyetini kapatıp opak tonal fallback'e geçmelidir. | Kritik |
| FR-04 | Çekirdek Bileşenler | 25+ temel widget, hover/focus/pressed/disabled durumlarını, klavye navigasyonunu ve ekran okuyucu (`Semantics`) etiketlerini eksiksiz desteklemelidir. | Kritik |
| FR-05 | Tema Preset Motoru | Geliştiriciler `UxiThemePreset` sözleşmesini implement ederek kendi marka/ürün temalarını (renk, radius, glass yoğunluğu, tipografi) pakete kolayca tanımlayabilmelidir. | Yüksek |
| FR-06 | OSGL Tema & Şablonları | OSGL preset'i ile masaüstü/tablet çalışma alanı şablonu (`OsglWorkspaceShell`, cam pencere başlığı, dock, üst durum çubuğu) hazır kullanılabilir olmalıdır. | Yüksek |
| FR-07 | Responsive & Çoklu Platform | Tüm şablonlar ve bileşenler mobil, tablet, masaüstü ve web kırılım noktalarında (`UxiBreakpoints`) taşma olmadan uyarlanmalıdır. | Yüksek |
| FR-08 | Etkileşimli Landing Page | Flutter Web tabanlı dokümantasyon ve landing page; kurulum adımlarını, canlı tema/OSGL önizlemesini ve her bileşenin kod örneğini sunmalıdır. | Yüksek |
| FR-09 | Tema Kalıcılığı (Opsiyonel Adapter) | Tema tercihlerini (`mode`, `seedPalette`, `presetId`, `performanceTier`) saklamak için soyut bir `UxiThemeStorage` arayüzü sunulmalıdır. | Orta |
| FR-10 | pub.dev Uyumluluğu | Paket `dart analyze`, `dart format`, `dart doc` ve `dart pub publish --dry-run` kontrollerinden 0 hata / 0 uyarı ile geçmelidir. | Kritik |

---

## 5. Teknik Mimari & Veri Akışı

Aşağıdaki dikey mimari diyagramı; tüketici Flutter uygulamaları ve Landing Page'in `truncgil_uxigl` paket katmanlarıyla, tema preset'leriyle (OSGL dahil) ve yayın/CI hattıyla etkileşimini gösterir.

```mermaid
flowchart TD
    APP["Tüketici Flutter Uygulaması & Landing Page (Web/Mobile/Desktop)"]
    PROVIDER["UxiThemeProvider & UxiThemeController (Application)"]
    PRESET["UxiThemePreset Sözleşmesi (Default / OSGL / Custom Presets)"]
    TOKENS["Design Tokens & Dinamik Tonal Motor (Domain)"]
    GLASS["UxiGlassSurface & Performance Fallback Engine (Infrastructure)"]
    WIDGETS["Çekirdek Bileşen Kütüphanesi (25+ Erişilebilir Widget)"]
    OSGL["OSGL Şablon Katmanı (WorkspaceShell, Window, Dock, TopBar)"]
    STORAGE["UxiThemeStorage Arayüzü (Memory / Local Adapter)"]
    CI["GitHub Actions CI (Analyze, Unit/Widget/Golden Tests, pana)"]
    PUB["pub.dev Paket Kaydı & Web Docs Deploy"]

    APP --> PROVIDER
    PROVIDER --> PRESET
    PROVIDER --> STORAGE
    PRESET --> TOKENS
    TOKENS --> GLASS
    TOKENS --> WIDGETS
    GLASS --> WIDGETS
    WIDGETS --> OSGL
    OSGL --> APP
    WIDGETS --> APP
    APP --> CI
    CI --> PUB
```

### Paket Klasör Yapısı (Önerilen)

```text
truncgil_uxigl/
├── lib/
│   ├── truncgil_uxigl.dart           # Ana barrel export
│   ├── osgl.dart                     # OSGL tema & şablon barrel export
│   └── src/
│       ├── domain/                   # Token modelleri, preset sözleşmeleri, tonal hesaplayıcı
│       ├── application/              # UxiThemeController, UxiThemeProvider
│       ├── infrastructure/           # Glass performans politikası, storage adaptörleri
│       ├── presentation/
│       │   ├── foundation/           # UxiGlassSurface, UxiFocusRing, UxiBreakpoints
│       │   ├── components/           # Her bileşen kendi klasöründe (button/, input/, card/...)
│       │   └── themes/
│       │       └── osgl/             # OsglThemePreset, OsglWorkspaceShell, OsglDock, OsglWindow
├── example/                          # Etkileşimli Landing Page + Playground (Flutter Web)
├── test/                             # Unit, Widget ve Golden testleri
├── doc/                              # Tasarım rehberi, göç ve tema yazım dokümanları
└── pubspec.yaml
```

---

## 6. Ekip Rolleri & Sprint Yol Haritası

| Sprint | Süre | Hedef & Teslimatlar | Sorumlu Roller |
| --- | --- | --- | --- |
| **Sprint 1** | Hafta 1–2 | Paket iskeleti, CI/CD, `uxiGL` design token modelleri, dinamik tonal renk üreticisi, `UxiThemeProvider` ve `UxiGlassSurface` (+ fallback). | Architecture Engineer + UI Engineer |
| **Sprint 2** | Hafta 3–4 | İlk 15 temel bileşen (form, buton, kart, dialog, snackbar, navigasyon), `Semantics` erişilebilirliği ve temel widget testleri. | UI Engineer (2) + QA Engineer |
| **Sprint 3** | Hafta 5–6 | Kalan 10+ bileşen (`UxiDataTable`, `UxiAccordion`, `UxiSkeleton` vb.), `UxiThemePreset` motoru ve **OSGL Tema + Workspace şablonları** (`OsglWindow`, `OsglDock`, `OsglTopBar`). | Architecture Engineer (2) + UI Engineer |
| **Sprint 4** | Hafta 7–8 | Flutter Web **Landing Page + Canlı Playground**, Golden test regresyon paketi, `dartdoc` tamamlama, `pana` / `pub.dev --dry-run` optimizasyonu ve v0.1.0 yayın adayı. | Docs/Landing/QA Engineer + Tüm Ekip |

---

## 7. Mimari İlkeler, Kod Kalitesi & Test Planı (Zorunlu)

### SOLID Prensipleri (Projeye Özel Uygulama)

- **S — Single Responsibility Principle (Tek Sorumluluk):** Tonal renk hesaplama (`UxiTonalPaletteGenerator`), cam yüzey çizimi (`UxiGlassSurface`), tema durum yönetimi (`UxiThemeController`) ve bileşen sunumu ayrı sınıflarda tutulur; bir widget kendi içinde renk matematiği veya storage I/O yapmaz.
- **O — Open/Closed Principle (Açık/Kapalı):** Yeni bir ürün teması (ör. OSGL sonrası `MinimalGL` veya marka teması) eklemek için çekirdek tema motoru değiştirilmez; `UxiThemePreset` soyut sınıfı genişletilerek sisteme kayıt edilir.
- **L — Liskov Substitution Principle (Liskov Yerine Geçebilirlik):** Tüm `UxiThemePreset` ve `UxiThemeStorage` implementasyonları, `UxiThemeProvider` içinde birbirinin yerine sorunsuz çalışır; eksik token veya null crash üretmez.
- **I — Interface Segregation Principle (Arayüz Ayrımı):** Token arayüzleri tek bir dev sınıf yerine `UxiColorTokens`, `UxiTypographyTokens`, `UxiGlassTokens`, `UxiSpacingTokens` ve `UxiMotionTokens` olarak ayrılır; bir bileşen yalnızca ihtiyaç duyduğu token grubuna bağımlı olur.
- **D — Dependency Inversion Principle (Bağımlılık Tersine Çevirme):** `UxiThemeController`, `SharedPreferences` gibi somut paketlere değil soyut `UxiThemeStorage` arayüzüne bağımlıdır; çekirdek paket gereksiz üçüncü parti bağımlılık taşımaz.

### Clean Architecture Katman Kuralları

Bağımlılık yönü daima dıştan içe doğrudur (`Presentation → Application → Domain`; `Infrastructure → Domain`):

1. **Domain (`lib/src/domain/`):** Saf Dart sınıfları; `UxiThemePreset`, token value object'leri, tonal palet algoritması, `UxiThemeStorage` arayüzü. Harici paket bağımlılığı yok.
2. **Application (`lib/src/application/`):** `UxiThemeController` (`ChangeNotifier` / `ValueNotifier` tabanlı hafif durum yönetimi) ve `UxiThemeProvider` (`InheritedNotifier`).
3. **Infrastructure (`lib/src/infrastructure/`):** Platform performans/blur fallback stratejisi, bellek içi (`InMemoryUxiThemeStorage`) varsayılan storage adaptörü.
4. **Presentation (`lib/src/presentation/`):** `UxiGlassSurface`, çekirdek widget'lar ve `osgl/` şablon bileşenleri.

### Modülerlik & Dosya Boyutu Kuralları

- **God-file yasağı:** Tek bir dosyada birden fazla karmaşık widget veya tüm token tanımları biriktirilmez.
- **İdeal dosya boyutu:** Dosya başına **200–300 satır** sınırı hedeflenir; 350 satırı aşan widget veya controller alt parçalara (ör. `uxi_button.dart`, `uxi_button_style.dart`, `uxi_button_tokens.dart`) bölünür.
- **Dışa aktarım disiplini:** `lib/src/` içi doğrudan import edilmez; tüketici yalnızca `package:truncgil_uxigl/truncgil_uxigl.dart` ve isteğe bağlı `package:truncgil_uxigl/osgl.dart` barrel dosyalarını kullanır.

### Test Stratejisi & Kapsama Hedefleri

- **Unit Testler (Hedef: %90+ kapsama):** Dinamik tonal palet üretimi, kontrast/erişilebilirlik oranları, `UxiThemePreset` merge/copyWith davranışları, `UxiThemeController` durum geçişleri ve performans fallback kararları.
- **Widget Testleri (Hedef: %80+ kapsama):** Her 25+ çekirdek bileşen ve OSGL bileşeni için render, etkileşim (tap/hover/focus), disabled durumu ve `Semantics` doğrulamaları.
- **Golden Testler (Görsel Regresyon):** Light/Dark modda ve OSGL preset'inde kritik bileşenler (`UxiButton`, `UxiCard`, `UxiGlassSurface`, `OsglWindow`) için referans ekran görüntüsü karşılaştırmaları.
- **Integration / E2E Testleri (`example/`):** Landing Page & Playground üzerinde tema değiştirme, `seedPalette` seçimi ve OSGL görünümüne geçiş akışlarının `integration_test` ile doğrulanması.

---

## 8. Başarı Kriterleri (Definition of Done)

- [ ] `dart analyze` ve `dart format --output=none --set-exit-if-changed .` tüm repoda 0 hata / 0 uyarı ile geçer.
- [ ] Unit, Widget ve Golden testlerin tamamı GitHub Actions CI üzerinde yeşil geçer; kapsama hedefleri sağlanır.
- [ ] Tüm public sınıf, metod ve parametreler `dartdoc` ile belgelenir; `dart pub publish --dry-run` 0 uyarı ile tamamlanır ve `pana` skoru ≥ 140/160 olur.
- [ ] `example/` altındaki Flutter Web Landing Page & Playground canlı olarak derlenip erişilebilir hale getirilir; `uxiGL` tasarım standardı ve **OSGL** teması canlı olarak deneyimlenebilir.
- [ ] Tüm PR'lar en az 1 ekip üyesi tarafından SOLID, Clean Architecture, modülerlik ve dosya boyutu sınırları açısından incelenip onaylanır.