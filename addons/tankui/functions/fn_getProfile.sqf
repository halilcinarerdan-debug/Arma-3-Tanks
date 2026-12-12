/*
 * params: [araç] -> CfgSBTankUI altındaki profil config'i.
 * Önce CBA ayarı "Sinif eslestirme" ("sinif=Profil; sinif2=Profil2"), sonra profillerin match[] listesi; ikisi de
 * aracın sınıfından başlayıp ATALARINA doğru (miras zinciri) aranır: yeniden dokulanmış araçlar (arac_9: CUP_O_T72_RU) böylece tanınır.
 * Eşleşme yoksa Generic. Sonuç araç sınıfı + ayar metni başına önbelleğe alınır.
 */
params ["_veh"];
private _map = missionNamespace getVariable ["SB_TankUI_classMap", ""];
private _key = (typeOf _veh) + "|" + _map;
private _cache = missionNamespace getVariable ["SB_profCache", createHashMap];
if (_key in _cache) exitWith { _cache get _key };

private _generic = configFile >> "CfgSBTankUI" >> "Generic";
private _found = _generic;
private _done = false;
private _profiles = "true" configClasses (configFile >> "CfgSBTankUI" >> "Profiles");
private _pairs = [];
{
    private _kv = (trim _x) splitString "=";
    if (count _kv == 2) then { _pairs pushBack [toLower (trim (_kv select 0)), configFile >> "CfgSBTankUI" >> "Profiles" >> (trim (_kv select 1))] };
} forEach (_map splitString ";");

{
    private _cls = _x;
    {
        _x params ["_k", "_prof"];
        if (_k != "" && {_k in _cls} && {isClass _prof}) exitWith { _found = _prof; _done = true };
    } forEach _pairs;
    if (!_done) then {
        {
            private _profile = _x;
            if ({_x != "" && {(toLower _x) in _cls}} count getArray (_profile >> "match") > 0) exitWith { _found = _profile; _done = true };
        } forEach _profiles;
    };
    if (_done) exitWith {};
} forEach ([_veh] call SB_fnc_classChain);

_cache set [_key, _found];
missionNamespace setVariable ["SB_profCache", _cache];
_found
