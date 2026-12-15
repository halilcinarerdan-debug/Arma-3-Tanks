class CfgPatches {
    class SB_TankUI {
        name = "Steel Tank UI";
        author = "halilcinarerdan-debug";
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.0;
        // CUP araçları string eşleştirme ile algılanır (aşağıda CfgSBTankUI), CUP'a sert bağımlılık yok.
        requiredAddons[] = {"A3_Ui_F", "cba_main", "ace_main"};
    };
};

class CfgFunctions {
    class SB {
        class TankUI {
            file = "z\tank33\addons\tankui\functions";
            class openMenu {};
            class getProfile {};
            class getRole {};
            class getAmmoList {};
            class getHit {};
            class bar {};
            class onLoad {};
            class onUnload {};
            class setTab {};
            class refresh {};
            class drawAmmo {};
            class drawStatus {};
            class selectAmmo {};
            class ammoClass {};
            class ammoCount {};
            class drawStation {};
            class drawStationT72 {};
            class drawStationT72Driver {};
            class drawStationT72Cmdr {};
            class drawStationLeo2 {};
            class drawStationLeo2Cmdr {};
            class drawStationLeo2Driver {};
            class drawStationM1 {};
            class drawStationT72B3 {};
            class drawStationM1Cmdr {};
            class drawStationCh2 {};
            class drawStationCh2Cmdr {};
            class drawStationCh2Loader {};
            class drawStationMk4 {};
            class drawStationMk4Data {};
            class drawStationMk4Cmdr {};
            class drawStationMk4Trophy {};
            class drawStationMk4Loader {};
            class apsTick {};
            class drawStationM60 {};
            class drawStationM60Cmdr {};
            class gpsText {};
            class leoSetRange {};
            class rangeText4 {};
            class isDisabled {};
            class classChain {};
            class ballEnv {};
            class ballInput {};
            class drawStationLeo2Ball {};
            class leoMain {};
            class atgmReady {};
            class tProfile {};
            class syncSel {};
            class t72ActionX {};
            class t72Action {};
            class placeRect {};
            class lbl {};
            class stabEffective {};
            class firedEH {};
            class findWeapon {};
            class weaponRoles {};
            class coaxCount {};
            class rangeValue {};
            class rangeText {};
            class turretLock {};
            class applyEffects {};
            class selectWeapon {};
            class setGunStab {};
            class realStab {};
            class isLoading {};
            class hudBuild {};
            class hudUpdate {};
        };
    };
};

class Extended_PreInit_EventHandlers {
    class SB_TankUI {
        init = "call compile preprocessFileLineNumbers 'z\tank33\addons\tankui\XEH_preInit.sqf'";
    };
};

// Atış sapması (stabilizasyon/balistik anahtarı etkileri). Tüm Tank türevlerine uygulanır; kod yalnızca "SB_armed" araçlarda iş yapar.
class Extended_Fired_EventHandlers {
    class Tank {
        class SB_TankUI {
            fired = "_this call SB_fnc_firedEH";
        };
    };
};

class Extended_PostInit_EventHandlers {
    class SB_TankUI {
        clientInit = "call compile preprocessFileLineNumbers 'z\tank33\addons\tankui\XEH_postInit.sqf'";
    };
};

/*
 * Araç profilleri. match[] = sınıf adında (küçük harf) geçen parçalar.
 * İlk eşleşen profil kullanılır; hiçbiri uymazsa Generic.
 */
class CfgSBTankUI {
    // ctrlSetAngle yönü: 1 = pozitif açı saat yönü. Oyunda ibreler ters dönerse -1 yapın.
    angleSign = 1;
    class Profiles {
        class M1A2 {
            title = "M1A2 ABRAMS - CREW DISPLAY";
            language = "en";
            match[] = {"m1a2", "m1a1", "m1_abrams", "m1a2_tusk"};
            palette = "m1";
            station = "M1";
            bsRange = 1200;      // SB M1A2 SEP: SENSORS > RANGE varsayılan 1200, ADJUST > BATTLE SIGHT
        };
        // ---- Vanilla Arma 3 tank aileleri (SB'de yok; gercek benzerine gore, genel bilgi, dogrulanmadi) ----
        // Yalnizca top/komuta sinifi: topcu/roketatar varyantlari (arty, mlrs) bilerek disarida. Alt model (EF_, lxWS, ghex) miras zinciriyle ayni profile duser.
        // Slammer (MBT_01) = M1 Abrams benzeri
        class Slammer {
            title = "M2 SLAMMER - CREW DISPLAY";
            language = "en";
            match[] = {"mbt_01_cannon", "mbt_01_tusk"};
            palette = "m1"; station = "M1";
            bsRange = 1200;
        };
        // Kuma (MBT_03) = Leopard 2A7 benzeri
        class Kuma {
            title = "MBT-52 KUMA - CREW DISPLAY";
            language = "en";
            match[] = {"mbt_03_cannon"};
            palette = "leo"; station = "LEO2";
            ballInputs = 1; smokeArm = 1; bsRange = 1000;
        };
        // Varsuk (MBT_02: T-100 Varsuk / T-100X Futura) = T-90 benzeri; ATGM yok (varsayim)
        class Varsuk {
            title = "T-100 VARSUK - CREW DISPLAY";
            language = "en";
            match[] = {"mbt_02_cannon", "mbt_02_railgun"};
            station = "T72"; palette = "t72";
            fcs = 2; lrfMax = 4000; lrfModes = 0; atgm = 0; atgmMin = 0; atgmMax = 0;
        };
        // Angara (MBT_04: T-140 / T-140K) = T-14 Armata benzeri; en yeni T-72B3 ekrani
        class Angara {
            title = "T-140 ANGARA - CREW DISPLAY";
            language = "en";
            match[] = {"mbt_04_cannon", "mbt_04_command"};
            station = "T72B3"; palette = "t72";
            fcs = 2; lrfMax = 4000; lrfModes = 0; atgm = 0; atgmMin = 0; atgmMax = 0;
        };
        // Leopard 1A5: SB iç görselleri Leopard 2A4 ile aynı yapıda (kontrol ünitesi, balistik bilgisayar, termal/silah paneli);
        // bu yüzden Leopard 2 ekranı kullanılır. Savaş nişanı: balistik bilgisayar ekranı dinlenmede +100 (x10 m = 1000 m) gösteriyor.
        class Leopard1 {
            title = "LEOPARD 1 - CREW DISPLAY";
            language = "de";
            match[] = {"leopard1", "leopard_1", "leo1"};
            palette = "leo";
            station = "LEO2";
            ballInputs = 1;
            bsRange = 1000;
        };
        class Strv122 {
            title = "STRV 122 - CREW DISPLAY";
            language = "sv";
            match[] = {"strv"};
            palette = "leo";
            station = "LEO2";
            ballInputs = 1; smokeArm = 1;
            bsRange = 1100;      // Strv 122: savaş nişanı 1100 m (SB Strv 122 kılavuzu)
        };
        class Leopard2 {
            title = "LEOPARD 2 - CREW DISPLAY";
            language = "de";
            match[] = {"leopard2", "leopard_2", "leo2", "fp_ger_leopard"};   // FP_Ger_Leopard: sürüm adı yok, Leopard 2 ekranı (Leopard 1 ile aynı düzen)   // "leopard" tek başına Leopard 1'i de yakalardı; Leopard 1 ayrı araç (SB: ayrı kontrol listesi)
            palette = "leo";
            ballInputs = 1; smokeArm = 1;
            bsRange = 1000;      // Leopard 2 (DE): "E 1000" tuşu (SB iç görseli)
            station = "LEO2"; // Leopard 2 ailesi (Strv 122 mantığı); gunner/commander için ISTASYON sekmesi
        };
        class M60A3 {
            title = "M60A3 - CREW DISPLAY";
            language = "en";
            match[] = {"m60a3", "m60"};
            station = "M60";     // SB goruntuleri + genel bilgi (kilavuz/kontrol listesi dogrulamasi yok)
        };
        // Merkava Mk.4 (kullanici bilgisi + genel bilgi, SB referansi yok, dogrulanmadi). Sadece sinif adinda "merkava" gecenler (miras zinciri dahil);
        // vanilla araclar (ornegin B_MBT_01_TUSK_F) bilerek BAGLANMADI: istenirse CBA "Sinif eslestirme" ile (b_mbt_01_tusk_f=Merkava4) elle baglanir.
        class Merkava4 {
            title = "MERKAVA MK.4 - CREW DISPLAY";
            language = "en";
            match[] = {"merkava"};
            palette = "leo";
            station = "MK4";
            loader = 1;          // gunner/commander disindaki taret koltugu = yukleyici
            atgm = 1;            // LAHAT: yalniz araçta ATGM sinifi mermi varsa ekranda gorunur
            atgmMin = 100;
            atgmMax = 6000;
        };
        class Challenger2 {
            title = "CHALLENGER 2 - CREW DISPLAY";
            language = "en";
            match[] = {"challenger2", "challenger_2"};
            palette = "t72";
            loader = 1;          // gunner/commander disindaki taret koltugu = yukleyici (Challenger 2)
            station = "CH2";     // GENEL BILGI (SB referansi yok): stab/guc modlari, APFSDS/HESH/koaks, lazer
        };
        // Rus T serisi (hepsi station "T72" ekranını kullanır; sistem farkları aşağıdaki özelliklerle gelir).
        // fcs: 1 = T-72M1 sınıfı (lazer + elle lead, LRF modları), 2 = T-72B (1A40-1: lazer + analog balistik bilgisayar, otomatik lead),
        //      3 = T-80U / T-90A (1A45 Irtysh). lrfMax: LRF azami menzil (m). lrfModes: 1200/1800 mod şalteri var mı.
        //      atgm: gövde topundan ATGM (Svir / Refleks / Invar) seçimi var mı; atgmMin/atgmMax: kılavuzlu füze menzil penceresi (m).
        // NOT: sayılar genel kaynaklardan (internet + genel bilgi); Steel Beasts kılavuzlarıyla doğrulanacak.
        class T90 {
            title = "T-90 - CREW DISPLAY";
            language = "ru";
            match[] = {"t90"};
            station = "T72"; palette = "t72";
            fcs = 3; lrfMax = 4000; lrfModes = 0; atgm = 1; atgmMin = 100; atgmMax = 4000;
        };
        class T80 {
            title = "T-80 - CREW DISPLAY";
            language = "ru";
            match[] = {"t80", "ff_rsy_v9"};   // FF_RSY_v9 = T-80UK (kullanıcı)
            station = "T72"; palette = "t72";
            fcs = 3; lrfMax = 4000; lrfModes = 0; atgm = 1; atgmMin = 100; atgmMax = 4000;
        };
        class T72B3 {
            title = "T-72B3 - CREW DISPLAY";
            language = "ru";
            match[] = {"t72b3"};
            station = "T72B3"; palette = "t72";
            fcs = 2; lrfMax = 4000; lrfModes = 0; atgm = 1; atgmMin = 100; atgmMax = 4000;
        };
        class T72B {
            title = "T-72B - CREW DISPLAY";
            language = "ru";
            match[] = {"t72b"};
            station = "T72"; palette = "t72";
            fcs = 2; lrfMax = 4000; lrfModes = 0; atgm = 0; atgmMin = 0; atgmMax = 0;   // SB "T-72" kontrol listesinde ATGM tuşu yok (B1/B: Svir yok)
        };
        class T72 {
            title = "T-72 - CREW DISPLAY";
            language = "ru";
            match[] = {"t72"};
            station = "T72"; palette = "t72"; // gunner için ISTASYON sekmesi (drawStationT72)
            fcs = 1; lrfMax = 3000; lrfModes = 1; atgm = 0; atgmMin = 0; atgmMax = 0;
        };
    };
    class Generic {
        title = "TANK - CREW DISPLAY";
        language = "tr";
    };

    // Koltuk bazlı ekranlar. Roller CBA/Arma fullCrew rolleriyle aynı: driver, gunner, commander.
    // tabs[]: "ammo" (mühimmat), "status" (durum). Steel Beasts ekranları geldikçe her rol genişletilecek.
    class Roles {
        class driver    { label = "DRIVER";    tabs[] = {"station", "status"}; };
        class gunner    { label = "GUNNER";    tabs[] = {"station", "ammo", "status"}; };
        class commander { label = "COMMANDER"; tabs[] = {"station", "ammo", "status"}; };
        class loader    { label = "LOADER";    tabs[] = {"station", "ammo", "status"}; };
        class other     { label = "CREW";      tabs[] = {"status"}; };
    };
};

#include "gui\baseClasses.hpp"
#include "gui\main.hpp"
#include "gui\hud.hpp"
