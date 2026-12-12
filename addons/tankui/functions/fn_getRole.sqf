/* params: [araç, unit] -> "driver" | "gunner" | "commander" | "loader" | "other" (fullCrew rolleri).
 * "loader": yalnızca profilde loader = 1 ise (Challenger 2) ve oyuncu gunner/commander dışındaki bir TARET koltuğundaysa. */
params ["_veh", "_unit"];
private _entry = (fullCrew _veh) select {(_x select 0) isEqualTo _unit};
if (_entry isEqualTo []) exitWith {"other"};
private _role = toLower ((_entry select 0) select 1);
if (_role in ["driver", "gunner", "commander"]) exitWith {_role};
if (_role == "turret" && {([_veh, "loader", 0] call SB_fnc_tProfile) == 1}) exitWith {
    private _gP = []; private _cP = [];
    {
        if ((toLower (_x select 1)) == "gunner") then { _gP = _x select 3 };
        if ((toLower (_x select 1)) == "commander") then { _cP = _x select 3 };
    } forEach (fullCrew _veh);
    private _p = (_entry select 0) select 3;
    if (_p isNotEqualTo [] && {_p isNotEqualTo _gP} && {_p isNotEqualTo _cP}) then {"loader"} else {"other"}
};
"other"
