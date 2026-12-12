/*
 * Aracın sınıf adı ve tüm atalarının (miras zinciri) küçük harfli adları, önce aracın kendisi.
 * Yeniden dokulanmış / yeniden adlandırılmış araçlar (örn. arac_9: CUP_O_T72_RU) böylece tanınır.
 * params: [araç veya sınıf adı] -> ["arac_9", "cup_o_t72_ru", "cup_t72_base", ..., "tank_f", ...]
 */
params ["_in"];
private _name = if (_in isEqualType "") then {_in} else {typeOf _in};
private _cache = missionNamespace getVariable ["SB_chainCache", createHashMap];
if (_name in _cache) exitWith { _cache get _name };

private _chain = [];
private _cfg = configFile >> "CfgVehicles" >> _name;
private _guard = 0;
while {isClass _cfg && {_guard < 40}} do {
    _chain pushBack (toLower configName _cfg);
    _cfg = inheritsFrom _cfg;
    _guard = _guard + 1;
};
if (_chain isEqualTo []) then { _chain = [toLower _name] };
_cache set [_name, _chain];
missionNamespace setVariable ["SB_chainCache", _cache];
_chain
