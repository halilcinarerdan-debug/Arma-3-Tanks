/*
 * Merkava Mk.4 FCS veri sayfası (salt-okunur): Knight Mk.4'ün dinamik balistik hesabında kullandığı ortam verilerinin Arma'daki gerçek karşılıkları.
 * Hava sıcaklığı / yükseklik / yan rüzgâr (SB_fnc_ballEnv), araç yatışı (cant) ve ölçülen menzil. Girilebilir değer yok: balistiği Arma kendisi uygular.
 */
params ["_display"];
private _veh = uiNamespace getVariable "SB_TankUI_vehicle";
#include "\z\tank33\addons\tankui\kit.sqf"

[(getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName")) + "  |  " + ("MK_DATA_T" call _L), _roleLabel] call _header;
{
    _x params ["_name", "_y", "_code"];
    ["label", 6.2, _y, 11.0, 1.4, [1, 1, 1, 1], _rectTex, [0.05, 0.06, 0.05, 1]] call _spr;
    [0.9, _y, 8.8, 0.6, _name call _L, _ink, 0, 0.45] call _txt;
    ["display", 17.0, _y, 4.4, 1.5, [1, 1, 1, 1], _rectTex, [0.02, 0.02, 0.02, 1]] call _spr;
    [15.6, _y, _code, 4, 0.55] call _sevenSeg;
} forEach [
    ["BAL_AIR", 3.8, compile "str (([_this] call SB_fnc_ballEnv) select 0)"],
    ["BAL_ALT", 6.1, compile "str (([_this] call SB_fnc_ballEnv) select 1)"],
    ["BAL_WIND", 8.4, compile "str (([_this] call SB_fnc_ballEnv) select 2)"],
    ["MK_CANT", 10.7, compile "private _m = _this vectorWorldToModel [0, 0, 1]; str (round (-((_m select 0) atan2 (_m select 2))))"],
    ["RANGE_M", 13.0, compile "[_this] call SB_fnc_rangeText4"]
];
[19.0, 15.0, "BAL_BACK" call _L, "mkpage_0", [0.2, 0.6, 0.25, 1]] call _push;

call _finish;
