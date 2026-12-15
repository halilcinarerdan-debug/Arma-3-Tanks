/*
 * Merkava Mk.4 yükleyici istasyonu (GENEL BİLGİ, SB referansı yok): yükleyici mermiyi seçer ve yükler. Arma'da bunun gerçek karşılığı
 * ana topun mermi seçimi + yüklemesidir (nişancı ile aynı araç değişkenleri; senkron). Yalnızca bunlar çizildi, başka kumanda yok.
 */
params ["_display"];
private _veh = uiNamespace getVariable "SB_TankUI_vehicle";
#include "\z\tank33\addons\tankui\kit.sqf"

[getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName") + "  |  " + ("SCR_STATION" call _L), _roleLabel] call _header;
private _dim = _accent;

// ---- Hazır / yükleniyor lambaları ----
[3.0, 3.0, "L_READY" call _L, _green, {
    (_this ammo (_this currentWeaponTurret (uiNamespace getVariable ["SB_TankUI_turret", [0]]))) > 0
}] call _lampRound;
[6.0, 3.0, "LOADING" call _L, _amber, {[_this] call SB_fnc_isLoading}] call _lampRound;

// ---- Mermi seçimi (kalan sayılarla): APFSDS / HEAT-MP / LAHAT (araçta varsa) ----
private _hasAtgm = (([_veh] call SB_fnc_getAmmoList) findIf {([_x select 1] call SB_fnc_ammoClass) == "ATGM"}) >= 0;
private _rows = [["AM_APFSDS", "am_KE", 6.7, "KE"], ["AM_HEATMP", "am_HEAT", 8.3, "HEAT"]];
if (_hasAtgm) then { _rows pushBack ["AM_LAHAT", "sel_ATGM", 9.9, "ATGM"] };
[0.9, 5.1, 10, 0.5, "CH_LOADSEL" call _L, _dim, 0, 0.45] call _txt;
{
    _x params ["_key", "_act", "_y", "_type"];
    ["label", 10.2, _y, 18.6, 1.3, [1, 1, 1, 1], _rectTex, [0.05, 0.06, 0.05, 1]] call _spr;
    [1.5, _y, "", _amber, compile format [
        "private _s = _this getVariable ['SB_selType', '']; if (%1 == 'HEAT') then {_s in ['HEAT', 'HE']} else {_s == %1}", str _type
    ]] call _lampRound;
    [3.2, _y, 8, 0.6, _key call _L, _ink, 0, 0.5] call _txt;
    ["display", 14.8, _y, 3.4, 1.1, [1, 1, 1, 1], _rectTex, [0.02, 0.02, 0.02, 1]] call _spr;
    [14.43, _y, compile format [
        "private _t = uiNamespace getVariable ['SB_TankUI_turret', [0]]; str (switch (%1) do { case 'HEAT': {([_this, _t, 'HEAT'] call SB_fnc_ammoCount) + ([_this, _t, 'HE'] call SB_fnc_ammoCount)}; default {[_this, _t, %1] call SB_fnc_ammoCount} })", str _type
    ], 2, 0.6] call _sevenSeg;
    [10.2, _y, 18.6, 1.3, _act] call _inv;
} forEach _rows;

// ---- Yükle ----
private _pl = [3.2, 12.4, "LOAD" call _L, "load", [0.2, 0.6, 0.25, 1]] call _push;
_pl setVariable ["sb_fn", { params ["_c", "_veh"]; _c ctrlSetText ((["LOAD", "LOADING"] select ([_veh] call SB_fnc_isLoading)) call SB_fnc_lbl) }];
[_pl, _veh] call (_pl getVariable "sb_fn");

call _finish;
