# Oyunda test listesi

## Hazırlık
1. `addons/tankui/data/*.png` dosyalarının **hepsini** PAA'ya çevirin (28 dosya, `_ca.png` → `_ca.paa`), PBO'yu yeniden derleyin (prefix `z\tank33\addons\tankui`).
2. CBA, ACE3 ve (araçlar için) CUP yüklü olsun. Menü: **Ctrl+T** ya da ACE self-interaction "Tank sistemleri".
3. İlk açışta RPT'de şu satırı arayın: `[SB_TankUI] arac=<sınıf> profil=<profil> istasyon=<istasyon> rol=<rol>`.

## Araç araç
- **T-72 (genel), T-72B, T-80, T-90:** eski T-72 ekranı. Lamba matrisi, siyah butonlar (МЕХ-Д / СТАБИЛ / ПРИВОД), seçici Б К О, ЗАРЯД, menzil çarkı. T-80/T-90/T-72B3'te ATGM konumu (У) görünür; `t72b` ve `t72` profillerinde ATGM yok.
- **T-72B3 (`t72b3` adı):** yeni ekran; menzil −/+, koaks (П), Д ve РУЧ/АВТ şalterleri.
- **Leopard 2 / 2A4 / 2A5 / Leopard 1A5 / Strv 122:** GPS satırı `F…`, ateş kontrol modu (STAB EIN / BEOBACHT / TURM AUS), SLPILPRJ/APFSDS-T, HE-T, koaks, E 1000 (Strv 122: BS 1100), SS 1500; komutan: duman atıcı şalteri EIN olmadan DUMAN atmaz.
- **M1A1 / M1A2:** FIRE CONTROL MODE, GUN / AMMUNITION SELECT (SABOT, HEAT/MPAT, COAX), BATTLE SIGHT (1200 m), RANGE ARM / SAFE; menzil `0150` biçiminde.
- Menzil −/+ ve elle menzil yalnızca ekranda değeri değiştirir; Arma'nın kendi balistiği lazere bağlı.

## Kontrol edilecek davranışlar
1. Mermi seçince ve YÜKLE'ye basınca yükleme göstergesi ("YUKLUYOR…") bitip ekran güncelleniyor mu?
2. STAB/hidrolik: kapalıyken taret kilitleniyor mu, açıkken hareket halinde atışta sapma azalıyor mu? (CBA "Panel etkileri" açıkken)
3. Koaks (П / COAX) seçimi: silah gerçekten koaksa geçiyor mu, bir mermi tipi seçince ana topa dönüyor mu?
4. İki oyuncuyla: aynı araçta durumlar (STAB, mermi, yükleme) iki tarafta aynı mı?
5. Opsiyonel balistik sayfa (CBA "Balistik giris sapmasi", Leopard): BAL anahtarı sayfayı açıyor mu, rüzgârı MANUELL + 5 m/s saptırınca 2 km'de atış yana kayıyor mu?

## Sorun olursa gönderin
Ekran görüntüsü + RPT'deki `[SB_TankUI]` satırları + `Error` içeren satırlar. Araç sınıfı: `copyToClipboard typeOf vehicle player`.

## Konum / boyut ayarı
CBA ayarları → Steel Tank UI → "Konum ve boyut": tablet boyutunu 70'e, yatay konumu +20'ye çekip menüyü yeniden açın. Tablet küçülüp sağa kaymalı, sekme düğmeleri yerinde kalmalı,
içerik taşmamalı. Taşma/kayma olursa ekran görüntüsünü gönderin.

## Miras / yeniden dokulu araçlar
Yeniden adlandırılmış bir araca (örn. `arac_9`, ata `CUP_O_T72_RU`) binip Ctrl+T: üçüncü sekme (İSTASYON) çıkmalı, RPT'de `miras=[…]` atayı göstermeli.
BMP-3 / MT-LB gibi tank olmayan araçlar profilsiz kalır (yalnızca Mühimmat ve Durum), beklenen davranış.

## Challenger 2: yükleyici koltuğu (doğrulanmadı)
- Komutan ekranında `fullCrew [vehicle player, "", true]` ile gunner/commander dışında bir taret koltuğu bulunursa 4. satır "LOADER" çıkar, yoksa düzen aynen kalır.
- Oyunda kontrol: Challenger 2'ye komutan olarak bin, Ctrl+T; satır çıkmıyorsa `fullCrew [vehicle player, "", true]` sonucunu (rol ve turretPath) gönder.

## Challenger 2 yükleyici (profil `loader = 1`)
- gunner/commander dışındaki taret koltuğu `loader` rolü olur (CBA/ACE menüsü: İSTASYON + MÜHİMMAT + DURUM). Yükleyici ana topun APFSDS/HESH seçimini ve yüklemesini yapar (nişancı ile aynı değişkenler).
- Yükleyicinin SB_TankUI_turret değeri nişancı taretinin yoludur; seçim/yükleme olayı araç sahibine gider.
- Bilinmeyen: CUP ve oyunun kendi Challenger 2'sinde yükleyici koltuğunun rolü `turret` mı. Menü başlığında "LOADER" yazmıyorsa `copyToClipboard str fullCrew [vehicle player, "", true]` sonucunu gönder.
