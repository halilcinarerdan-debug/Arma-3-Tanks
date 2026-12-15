/*
 * Merkava Mk.4 komutan istasyonu — genel bilgiye göre (SB referansı yok, doğrulanmadı): mürettebat, taret yönü saat şeridi, koaksiyel / komutan 7.62 /
 * duman sayıları, arıza lambaları, kapak, duman atışı ve Trophy HV aktif koruma sayfasına geçiş. BMS, çevre kameraları ve komutan periskobu
 * Arma'da karşılığı olmadığı için çizilmedi.
 */
params ["_display"];
private _veh = uiNamespace getVariable "SB_TankUI_vehicle";
#include "\z\tank33\addons\tankui\kit.sqf"

[getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName") + "  |  " + ("SCR_STATION" call _L), _roleLabel] call _header;
private _dim = _accent;

// Yükleyici koltuğu (CUP Challenger 2'de varsa): gunner / commander dışındaki taret koltuğu. Yoksa satır çizilmez, düzen değişmez.
private _gP = []; private _cP = [];
{
    if ((toLower (_x select 1)) == "gunner") then { _gP = _x select 3 };
    if ((toLower (_x select 1)) == "commander") then { _cP = _x select 3 };
} forEach (fullCrew [_veh, "", true]);
private _loaderSeats = (fullCrew [_veh, "turret", true]) select { !((_x select 3) isEqualTo _gP) && {!((_x select 3) isEqualTo _cP)} && {!((_x select 3) isEqualTo [])} };
private _hasLoader = (count _loaderSeats) > 0;
private _o = [0, 0.8] select _hasLoader;
private _gap = [1.6, 1.4] select _hasLoader;
_veh setVariable ["SB_hasLoader", _hasLoader];
{
    private _y = 2.8 + _forEachIndex * _gap;
    ["label", 7.4, _y, 14.2, 1.3, [1, 1, 1, 1], _rectTex, [0.05, 0.06, 0.05, 1]] call _spr;
    private _t = [0.9, _y, 13, 0.7, "", _ink, 0, 0.5] call _txt;
    _t setVariable ["sb_role", _x];
    _t setVariable ["sb_fn", {
        params ["_c", "_veh"];
        private _role = _c getVariable "sb_role";
        private _gp = []; private _cp = [];
        { if ((toLower (_x select 1)) == "gunner") then { _gp = _x select 3 }; if ((toLower (_x select 1)) == "commander") then { _cp = _x select 3 } } forEach (fullCrew _veh);
        private _entry = if (_role == "loader") then {
            (fullCrew _veh) select {(toLower (_x select 1)) == "turret" && {!((_x select 3) isEqualTo _gp)} && {!((_x select 3) isEqualTo _cp)}}
        } else { (fullCrew _veh) select {(toLower (_x select 1)) == _role} };
        private _name = "CREW_EMPTY" call SB_fnc_lbl;
        private _hp = "";
        if (_entry isNotEqualTo []) then {
            private _unit = (_entry select 0) select 0;
            _name = name _unit;
            _hp = format ["   %1%2", round ((1 - damage _unit) * 100), "%"];
        };
        _c ctrlSetText ((("ROLE_" + _role) call SB_fnc_lbl) + ":  " + _name + _hp);
    }];
    [_t, _veh] call (_t getVariable "sb_fn");
} forEach (["driver", "gunner", "commander"] + (["loader"] select [0, [0, 1] select _hasLoader]));

// ---- Taret yönü: gövdeye göre saat konumu (6 7 8 9 10 11 [12] 1 2 3 4 5 6) ----
[0.9, 7.6 + _o, 14, 0.5, "T_TURRETPOS" call _L, _dim, 0, 0.45] call _txt;
["display", 10.4, 8.8 + _o, 18.6, 1.25, [1, 1, 1, 1], _rectTex, [0.02, 0.02, 0.02, 1]] call _spr;
{
    private _c = [1.9 + _forEachIndex * 1.4, 8.8 + _o, 1.3, 0.7, str _x, _dim, 2, 0.55] call _txt;
    _c setVariable ["sb_cell", _forEachIndex];
    _c setVariable ["sb_fn", {
        params ["_c", "_veh"];
        private _d = _veh weaponDirection (currentWeapon _veh);
        private _rel = (((_d select 0) atan2 (_d select 1)) - (getDir _veh)) + 540;
        _rel = (_rel mod 360) - 180;                                  // -180..180, 0 = gövde önü
        private _idx = (round (_rel / 30)) + 6;                       // 0..12
        _c ctrlSetTextColor (if (_idx == (_c getVariable "sb_cell")) then {[1, 0.72, 0.15, 1]} else {[0.45, 0.55, 0.43, 1]});
    }];
    [_c, _veh] call (_c getVariable "sb_fn");
} forEach [6, 7, 8, 9, 10, 11, 12, 1, 2, 3, 4, 5, 6];

// ---- Sayaçlar ----
{
    _x params ["_cx", "_key", "_code"];
    [_cx, 10.4 + _o, 5, 0.5, _key call _L, _ink, 2, 0.5] call _txt;
    ["display", _cx, 11.7 + _o, 4.6, 1.8, [1, 1, 1, 1], _rectTex, [0.02, 0.02, 0.02, 1]] call _spr;
    [_cx - 1.1, 11.7 + _o, _code, 3, 0.8] call _sevenSeg;
} forEach [
    [3.5, "W_COAX", compile "str ([_this, [0]] call SB_fnc_coaxCount)"],
    [9.0, "W_CMDMG", compile "str ([_this, [0, 0]] call SB_fnc_coaxCount)"],
    [14.5, "SMOKE", compile "private _n = 0; { if (((toLower (_x select 1)) find 'smoke') >= 0) then { _n = _n + (_x select 3) } } forEach ([_this] call SB_fnc_getAmmoList); str _n"]
];

// ---- Arıza lambaları, kapak, duman ----
[1.6, 13.6 + _o, "F_ENG" call _L, _red,  {([_this, "hitengine"] call SB_fnc_getHit) >= 0.3}] call _lampRound;
[4.2, 13.6 + _o, "F_LTR" call _L, _red,  {([_this, "hitltrack"] call SB_fnc_getHit) >= 0.3}] call _lampRound;
[6.8, 13.6 + _o, "F_RTR" call _L, _red,  {([_this, "hitrtrack"] call SB_fnc_getHit) >= 0.3}] call _lampRound;
[9.4, 13.6 + _o, "F_HULL" call _L, _red, {([_this, "hithull"] call SB_fnc_getHit) >= 0.3}] call _lampRound;
[16.0, 13.4 + _o, "T_HATCH" call _L, "hatch", compile "[180, 0] select (isTurnedOut player)"] call _toggle;
[19.3, 13.2 + _o, "SMOKE" call _L, "smoke", [0.45, 0.45, 0.45, 1]] call _push;
[12.9, 13.4 + _o, "MK_TROPHY" call _L, "mkpage_2", [0.45, 0.45, 0.45, 1]] call _push;

call _finish;
