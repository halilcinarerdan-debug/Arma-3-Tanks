/*
 * Trophy HV aktif koruma sayfası (komutan). Opsiyonel sistem: CBA "Trophy aktif koruma" ayarı açıksa çalışır (sunucuda, SB_fnc_apsTick).
 * Kumandalar: ARMED / STANDBY şalteri; göstergeler: ARMED (hazır), WARM-UP, THREAT, sol/sağ önleyici sayaçları.
 * Sayı ve süreler tasarım değeridir (SB referansı yok, doğrulanmadı).
 */
params ["_display"];
private _veh = uiNamespace getVariable "SB_TankUI_vehicle";
#include "\z\tank33\addons\tankui\kit.sqf"

[(getText (configFile >> "CfgVehicles" >> typeOf _veh >> "displayName")) + "  |  " + ("MK_APS_T" call _L), _roleLabel] call _header;
private _dim = _accent;

[3.0, 4.6, "MK_ARMSW" call _L, "aps_arm", {[180, 0] select (_this getVariable ["SB_apsArmed", false])}] call _toggle;
[9.0, 4.4, "MK_ARMED" call _L, _green, {
    (_this getVariable ["SB_apsArmed", false]) && {serverTime >= ((_this getVariable ["SB_apsArmedAt", 1e10]) + 3)}
}] call _lampRound;
[11.8, 4.4, "MK_WARM" call _L, _amber, {
    (_this getVariable ["SB_apsArmed", false]) && {serverTime < ((_this getVariable ["SB_apsArmedAt", 1e10]) + 3)}
}] call _lampRound;
[14.6, 4.4, "MK_THREAT" call _L, _red, {serverTime < (_this getVariable ["SB_apsThreatUntil", 0])}] call _lampRound;

{
    _x params ["_key", "_var", "_cx"];
    [_cx, 8.6, 7, 0.5, _key call _L, _ink, 2, 0.5] call _txt;
    ["display", _cx, 10.2, 4.6, 1.8, [1, 1, 1, 1], _rectTex, [0.02, 0.02, 0.02, 1]] call _spr;
    [_cx - 0.9, 10.2, compile format ["str (_this getVariable ['%1', missionNamespace getVariable ['SB_TankUI_apsRounds', 4]])", _var], 2, 0.8] call _sevenSeg;
} forEach [["MK_APS_L", "SB_apsL", 6.5], ["MK_APS_R", "SB_apsR", 14.5]];

private _st = [1.0, 13.2, 20, 0.6, "", _dim, 0, 0.45] call _txt;
_st setVariable ["sb_fn", {
    params ["_c", "_veh"];
    _c ctrlSetText ((["MK_OFF", "MK_ON"] select (missionNamespace getVariable ["SB_TankUI_aps", false])) call SB_fnc_lbl);
}];
[_st, _veh] call (_st getVariable "sb_fn");
[19.0, 15.0, "BAL_BACK" call _L, "mkpage_0", [0.2, 0.6, 0.25, 1]] call _push;

call _finish;
