# Leopard 2 / Strv 122 istasyonları (kendi cümlelerimizle özet)

Kaynak: Steel Beasts Strv 122 kılavuzu (yalnızca referans; metin ve görseller repoda yok). Aşağıdaki, gerçek araçtaki
kumanda mantığının bizim ekranlara nasıl çevrildiğidir.

## Nişancı
- **GPS alt satırı:** `F196A` = ateşe hazır (F) / menzil ÷ 10 (196 → 1960 m) / mermi (A = APFSDS, b = HE-T, d = MG). Ekranda 7 segment, nişangâh plakasında da aynı satır.
- **Kontrol ünitesi LED sırası:** Ber (hazır), Eld (ateş), KSP (MG seçili), Stab.
- **Ateş kontrol modu:** STAB TILL = güçlü + stabilize (normal) · OBSERVATION = güçlü, stabilizasyonsuz (acil) · TORN FRÅN = güç yok (manuel). Oyunda: hidrolik/stab/taret kilidi (T-72 ile ortak, Leo'da ısınma yok).
- **Mermi:** SLPILPRJ 95 (APFSDS), SLSGR 95 (HE-T), KSP (MG). Seçince yükleme süresi CBA ayarına göre işler.
- **Balistik bilgisayar:** Avstånd AUTOM/MAN, elle menzil (±100 m), savaş nişanı 1100 m, SS 1500, LRF aç/kapat.
- **Oyunda karşılığı olmayanlar (çizilmedi):** yan rüzgâr, hava/barut sıcaklığı, rakım, drift, ışık düğmeleri, TIS polarite/zoom.

## Komutan
Mürettebat, taretin gövdeye göre saat konumu (TIM saat şeridi gibi, 6…12…6), MG/duman sayıları, arıza lambaları, kapak, duman atışı.
Komutanın nişancıyı ezmesi (RK / ÖV / VCH-PRIO) Arma'da yok, bu yüzden düğme olarak koyulmadı.

## Sürücü
Hız göstergesi + 7 segment, yakıt, arıza lambaları, motor/far/kapak. Geri görüş: kamera görüntüsü yok; arkaya üç ışın atılır, 5/10/15 m işaretleri
üzerinde canlı engel mesafesi çubuk olarak gösterilir.

## Yükleyici
Arma'da yükleyici koltuğu yok; yükleme YÜKLE düğmesiyle (insan yükleyici süresi) yapılır.

## SB "Leopard 2" ve "Leopard 1" kontrol listeleri (kullanıcıdan)
- **Leopard 2** (araca özgü): Dynamic lead P · Toggle magnification (Leo2a5 gunner) N · KH / KW / ZU mode (Leo2 TC) · Peri cancel (Leo2 TC) · Palm switch (gunner / TC) ·
  Load Main Gun (Gnr) V · Cycle day sight visual filter Shift+R · Toggle sight reticle illumination R. Mermi seçimi, ateş kontrol modu, savaş nişanı, M (ana top/koaks) ortak nişancı listesinde.
  Ekranımızdaki gerçek işlevler (yükle, mermi, ateş kontrol modu, BS 1100, SS 1500, koaks) bu listeyle uyumlu; KH/KW/ZU komutan ezme modları, dinamik lead, yakınlaştırma, filtre, retikül ışığı Arma'da yok (eklenmedi).
- **Leopard 1** (ayrı araç): Pano (TC panoramik periskop) kontrolleri, Battle-sight range (Backspace), Toggle magnification N, Fire control: Stab Bereit L, Dynamic lead, palm switch.
  Leopard 1 için şimdilik ekran yok (Generic profil); `leopard2`/`strv` eşleşmesi Leopard 1'i artık yakalamıyor.

## SB Leopard 2 (DE) iç görselleri: doğrulananlar
- Kontrol ünitesi LED/tuş sırası (soldan): `BEREIT / EIN` (yeşil), `FEUER` (kırmızı), `KH / KH HZF`, `MG / HW`, `STAB EIN` (krem), `WNA` (mavi), `E 1000`. Üstte `BEREICH 1 / BEREICH 2` tablosu: A = KE, b = MZ (çok amaçlı), D = MG → GPS satırındaki harfler (A / b / d) bunlar.
- Ateş kontrol modu paneli: `STAB EIN` · `BEOBACHT` · `TURM AUS` (+ `BORDNETZ` tuşu, işlevi bilinmiyor). Balistik bilgisayar: `LASER` anahtarı EIN/AUS, `ENTFERNUNG AUTOM/MANUELL` + düğme x10 (m), `ANZEIGEWAHL`, `HÖHE`, `LUFTTEMP.`, `PULVERTEMP.`, `QUERWIND AUTOM/MANUELL`, `VAR ENTF AUS / 1500`, `WAFFE MG / HW`.
- **Savaş nişanı:** Leopard 2 (DE) `E 1000` (1000 m); Strv 122 1100 m (SB Strv 122 kılavuzu). Profil özelliği `bsRange` (Leopard2 = 1000, Strv122 = 1100). `VAR ENTF 1500` ikisinde de var.
- **Arma'da karşılığı yok / bağlanmadı:** `KH`, `KH HZF`, `WNA`, `BORDNETZ`, `RÜCKSTEUERUNG`, `VERKANTUNG-KORR.`, `WISCHER`, drift ve justaj düğmeleri, termal cihaz grubu (EIN/BER/AUS, polarite, FERN/NAH, SEHFELD, BILDHELLIGKEIT, KONTRAST), `FJA`, aydınlatma düğmeleri.
- **Gelecek fikri (sistemsel derinlik):** yükseklik / hava / barut sıcaklığı / yan rüzgâr girişleri gerçek değerlerden saparsa atış sapması (T-72 balistik düğmesindeki gibi); henüz yapılmadı.

## SB Leopard 2A4 iç görselleri
2A4 = 2A5 ile aynı kontrol ünitesi / balistik bilgisayar / ateş kontrol paneli (tek fark: 3. tuş `KH / KW`). Ek parça: `MEHRFACHWURFANLAGE` (kırmızı lamba, `EIN/AUS` şalteri, `Links / Fächer / Rechts` ve 0–8 seçici) → Arma'da yalnızca
EIN/AUS karşılığı var: komutan ekranında şalter EIN olmadan DUMAN düğmesi atmaz (profil özelliği `smokeArm`). Seçici (hangi tüpler) Arma'da yok, eklenmedi.
Termal cihaz paneli (polarite, görüş alanı, odak, parlaklık, kontrast), lamba testi, `40%` kadranı Arma'da karşılığı yok.

## SB Leopard 1A5 iç görselleri
- Balistik bilgisayar paneli Leopard 2A4 ile birebir aynı (LASER, RÜCKSTEUERUNG, VERKANTUNG-KORR., WISCHER, ENTFERNUNG AUTOM/MANUELL, ANZEIGEWAHL, HÖHE, LUFTTEMP., PULVERTEMP., QUERWIND; ekran dinlenmede `+ 100` = 1000 m).
- Nişancı panelleri: üstte tuşlar (`STAB EIN` dahil; diğerleri okunamadı), `TURM AUS` / `BORDNETZ` seçicisi, aydınlatma düğmeleri, `LAMPEN-FUNKTION-TEST` kutusu; sağda termal cihaz + `WAFFE MG/HW` + `FJA` (2A4 ile aynı); iki tutamak (kırmızı avuç anahtarı); büyük kırmızı kadran (azimut/menzil benzeri, işlevi bilinmiyor).
- Balistik panelin sağında `RESET` / `SET ZERO` tuşlu ayrı kutu (kırmızı ekran sönük): işlevi bilinmiyor, eklenmedi.
- Karar: Leopard 1 (`leopard1`, `leopard_1`, `leo1`) Leopard 2 istasyon ekranını kullanır (`bsRange = 1000`, balistik giriş sayfası açık, duman şalteri yok). Ateş kontrol modlarının tam konumları doğrulanmadı (SB listesinde yalnızca `Fire control: Stab Bereit`); 105 mm mermi satırları APFSDS-T / HE-T olarak eşleşiyor.
- Leopard AS1 için görsel yok; profile eklenmedi.

## SB M1A2 SEP nişancı iç görselleri (ve not: önceki Bradley görselleri M2A2'ydi, kullanılmadı)
- Doğrulananlar: `FIRE CONTROL MODE` = NORMAL / EMERGENCY / MANUAL (lambalı üç konum); `GUN SELECT` MAIN / COAX (lamba); `AMMUNITION SELECT` tuşları (SABOT, ikinci tuş okunamadı: büyük olasılıkla MPAT, `AIR / GROUND`, CAN, HEAT);
  `RANGE` anahtarı `ARM LAST RTN / ARM 1ST RTN / SAFE`; büyütme 3X / 10X; `NORMAL MODE DRIFT AZ/EL`. HUD: `M829A3 APFSDS-T: 11 | 14`. Sayısal tuş takımlı ekran: ana menü `COMBAT / ADJUST / METRL DATA / SENSORS / MAINT / BACKUP`.
- Uygulananlar: M1 nişancı ekranının etiketleri gerçek adlara çekildi (NORMAL / EMERGENCY / MANUAL, `RANGE ARM / SAFE`, `GUN / AMMUNITION SELECT`). Davranış (NORMAL = güç+stab, EMERGENCY = güç, MANUAL = güç yok) SB'nin üç tank ailesi için aynı adlarla tarif ettiği modlara dayanıyor; yaklaşık eşleşme.
- Arma'da karşılığı yok: termal cihaz grubu (polarite, sembol, retikül, odak, büyütme 6X-50X, anti-glare, search/stare), boresight, panel ışıkları, `AIR / GROUND`, `NORMAL MODE DRIFT`.
- Bekleyen: `METRL DATA` menüsünde hangi girişler var (hava sıcaklığı / rüzgâr vb.): açılırsa Leopard'daki gibi isteğe bağlı balistik giriş sayfası eklenebilir.

## SB M1A2 SEP menü ekranları (kullanıcı açtı; `METRL DATA` açılmıyor)
- `SENSORS`: RANGE (varsayılan 1200), ATTD, LEAD A/M (otomatik/elle lead), H/T POSN OFF/ON, RETURN. `ADJUST`: BORESIGHT, ZERO, BATTLE SIGHT, AMMO SUBDES, AMMO COUNT, RETURN. En sağdaki tuş her ekranda ana menüye döner.
- Uygulanan: **BATTLE SIGHT** düğmesi (M1 nişancı ekranı, profil `bsRange = 1200`; SENSORS > RANGE varsayılanı 1200 olduğu için çıkarım), mermi sayaçları (AMMO COUNT karşılığı zaten var), elle menzil (RANGE).
- Arma'da karşılığı yok: LEAD A/M, ATTD, H/T POSN, BORESIGHT, ZERO, AMMO SUBDES.

## SB M1A2 nişangâh görüntüleri
- Nişangâh altındaki yeşil 4 haneli değer **menzil (metre)**, başı sıfırlı: `0150` (kullanıcı teyit etti). Küçük yeşil kare lazer/hazır göstergesi gibi duruyor (işlevi doğrulanmadı).
- `Ammo 3` (Home) = M830A1 HEAT-MP-T (MPAT); MPAT'ın tapa modu SB'de `Fuse: impact` mesajıyla değişiyor (panelde `AIR / GROUND`). Arma'da tapa seçimi yok, eklenmedi.
- Uygulanan: M1 nişancı menzil göstergeleri başı sıfırlı 4 hane yazar (`SB_fnc_rangeText4`).
- SB M1A2 SEP mermi tuşları (kullanıcı görüntüleri): Ammo 1 = M829A3 APFSDS-T (SABOT), Ammo 2 = M830 HEAT-T, Ammo 3 = M830A1 HEAT-MP-T (MPAT), Ammo 4 = büyük olasılıkla CAN (teyit edilmedi). Ekrandaki "HEAT / MPAT" satırı ikisini birleştirir.

## Challenger 2 (GENEL BİLGİ — SB referansı yok, doğrulanmadı)
- SB'de ekran referansı alınamadı (kılavuz PDF yok); `CH2` istasyonu M1 nişancı kitinin Challenger adlandırmasıyla uyarlamasıdır.
- Yalnızca Arma'da karşılığı olan parçalar: ateş kontrol modu (STABILISED / POWERED / MANUAL), APFSDS / HESH / koaksiyel L94A1 seçimi ve sayaçları,
  LOAD, LASE, RESET, LASER ARM/SAFE, AUTO/MAN menzil ve ±100. Komutan: mürettebat, taret saat şeridi, koaks/L37A2/duman sayıları, arıza lambaları, kapak, duman.
- Savaş nişanı düğmesi yok (değeri bilmiyorum). Sürücü ekranı Leopard 2 ile ortak.
- Sınıf eşleşmesi: `challenger2`, `challenger_2` (miras zinciri dahil). HESH, HE/HEAT sınıfı olarak seçici ve sayaçta görünür.

## M60A3 (SB görüntüleri + GENEL BİLGİ — kılavuz/kontrol listesi doğrulaması yok)
- Görüntülerden okunanlar: SB satırında `M735 APFSDS-T`; TTS termal kontrol grubu (mod, polarite, kontrast/parlaklık); dört konumlu mermi seçici kutusu
  (yazıları okunamadı) ve `MOVING` / `STATIONARY` lambaları; balistik bilgisayar (hava sıcaklığı, rakım, menzil düğmeleri, büyük menzil kadranı); elevasyon/top/taret güç ve STAB anahtarı.
- Ekranda yalnızca Arma'da karşılığı olanlar: STAB ON / POWER ON-STAB OFF / POWER OFF (M1 ile aynı eylemler), APFSDS-T / HEAT-T / HEP-T (HE) / koaksiyel seçimi ve sayaçları, LOAD, LASE, RESET,
  LRF ON/OFF, AUTO/MAN menzil, ±100. Eklenmeyenler: TTS ayarları, MOVING/STATIONARY seçimi, hava sıcaklığı/rakım girişleri (Arma karşılığı yok / doğrulanmadı).
- Mermi kutusunun gerçek konum yazıları doğrulanmadı; Arma'daki mermi sınıflarına göre üç tip gösteriliyor. Komutan: .50 cal (M85). Sürücü Leopard 2 ekranı ile ortak.
- Eşleşme: `m60a3`, `m60` (miras zinciri dahil) → `CUP_B_M60A3_USMC`, `CUP_B_M60A3_TTS_USMC`, `CUP_I_M60A3_RACS`, `CUP_I_M60A3_TTS_RACSC` eşleşiyor (simülasyonla doğrulandı).

## Merkava Mk.4 (kullanıcı bilgisi + genel bilgi — SB referansı yok, doğrulanmadı)
- Kaynak: kullanıcının yapıştırdığı sistem özeti (Knight Mk.4 FCS, Trophy HV, Amcoram LWS-2, BMS, döner mermi tamburu, 4 kişilik mürettebat), genel bilgiyle karşılaştırıldı; çelişen madde bulunmadı. Sayılar (önleyici adedi, süreler) tasarım değeridir.
- Eşleşme: `merkava` ve `b_mbt_01_tusk` (miras zincirindeki her sınıf dahil). Dikkat: `B_MBT_01_TUSK_F` oyunun kendi Slammer UP'ı; bu adı kullanan araçlar artık Merkava ekranını açar. İstemezsen CBA "Devre disi araclar" veya "Sinif eslestirme" ile değiştir.
- Nişancı: STABILISED / POWERED / MANUAL, APFSDS-T / HEAT-MP / LAHAT (yalnız araçta ATGM sınıfı mermi varsa) / koaksiyel seçimi ve sayaçları, LOAD, LASE, RESET, LRF, menzil AUTO/MAN ve ±100; "FCS DATA" sayfası: hava sıcaklığı, yükseklik, yan rüzgâr, yatış (cant), ölçülen menzil (salt-okunur gerçek veri).
- Yükleyici (profil `loader = 1`): APFSDS / HEAT-MP / LAHAT seçimi ve yükleme.
- Komutan: mürettebat, saat şeridi, sayaçlar, arıza lambaları, kapak, duman + Trophy sayfası.
- Trophy HV (opsiyonel, CBA "Trophy aktif koruma", varsayılan KAPALI, sunucu tarafı): komutan sayfasında KURULU/BEKLEME şalteri; kurulduktan 3 sn sonra araca yaklaşan roket/güdümlü füzeleri (`MissileBase`, `RocketBase`) CBA'daki mesafede (varsayılan 35 m) sol/sağ önleyici ile imha eder; taraf başına 4 önleyici, 1.5 sn bekleme. Tank mermileri önlenmez.
- Doğrulanamayan komutlar (BI wiki erişilemedi, HTTP 403): `nearestObjects` ile mermi sınıfı arama, `deleteVehicle` ile sunucuda mermi silme, `createVehicle "SmallSecondary"`. Oyunda test edilmeli.
- Çizilmeyenler (Arma'da karşılığı yok): otomatik hedef takibi, hunter-killer devri, MRS, LWS-2 lazer ikazı, BMS, Iron Vision / 360° kamera, 60 mm iç havan.

## Vanilla Arma 3 tank aileleri (SB'de yok — gerçek benzerine göre, genel bilgi, doğrulanmadı)
- Slammer (`mbt_01_cannon`, `mbt_01_tusk`; EF_*, lxWS, `B_T_*` dahil) → M1 ekranı (palet `m1`, savaş nişanı 1200 m).
- Kuma (`mbt_03_cannon`) → Leopard 2 ekranı, İngilizce etiketler (1000 m savaş nişanı, duman atıcı şalteri, opsiyonel balistik giriş sayfası).
- Varsuk (`mbt_02_cannon`, `mbt_02_railgun`; T-100X Futura dahil) → T-72 ekranı (4000 m lazer, ATGM yok), İngilizce etiketler. Rayli top mermisi KE/HE olarak sınıflanmazsa ekranda yanlış satır görünebilir.
- Angara (`mbt_04_cannon`, `mbt_04_command`) → T-72B3 ekranı, İngilizce etiketler, ATGM yok.
- Topçu/roketatar varyantları (`*_arty_*`, `*_mlrs_*`) bilerek kapsam dışı: mermi yapıları tank ateş kontrolüne uymaz.
- Kullanıcının listesindeki 21 sınıf simülasyonla doğrulandı (hepsi bir profile düşüyor).
