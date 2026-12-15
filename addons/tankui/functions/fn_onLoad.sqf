params ["_display"];
private _veh = vehicle player;
private _profile = [_veh] call SB_fnc_getProfile;
private _role = [_veh, player] call SB_fnc_getRole;
if ((configName _profile) == "Generic") then {
    systemChat format ["Steel Tank UI: '%1' icin profil yok (yalniz Muhimmat/Durum). CBA > Steel Tank UI > Sinif eslestirme alanina yazin: %2=Leopard2 (veya M1A2, T72B3, T72...)", typeOf _veh, toLower typeOf _veh];
};
private _roleCfg = configFile >> "CfgSBTankUI" >> "Roles" >> _role;

// Konum ve boyut (CBA ayarları): tablet denetimleri merkezden ölçeklenir ve kaydırılır. Sekme dizilimi ve ekran çizimi bu konumlardan okunur.
private _s = (missionNamespace getVariable ["SB_TankUI_uiScale", 100]) / 100;
private _ox = safeZoneW * (missionNamespace getVariable ["SB_TankUI_uiX", 0]) / 100;
private _oy = safeZoneH * (missionNamespace getVariable ["SB_TankUI_uiY", 0]) / 100;
if (_s != 1 || {_ox != 0} || {_oy != 0}) then {
    private _cx = safeZoneX + safeZoneW * 0.5;
    private _cy = safeZoneY + safeZoneH * 0.5;
    {
        private _c = _display displayCtrl _x;
        (ctrlPosition _c) params ["_px", "_py", "_pw", "_ph"];
        _c ctrlSetPosition [_cx + (_px - _cx) * _s + _ox, _cy + (_py - _cy) * _s + _oy, _pw * _s, _ph * _s];
        _c ctrlCommit 0;
        if (_x in [7411, 7412, 7413, 7499]) then { _c ctrlSetFontHeight (safeZoneH * 0.011 * _s) };
    } forEach [7401, 7402, 7405, 7411, 7412, 7413, 7499];
};

uiNamespace setVariable ["SB_TankUI_display", _display];
uiNamespace setVariable ["SB_TankUI_vehicle", _veh];
uiNamespace setVariable ["SB_mkPage", 0];
uiNamespace setVariable ["SB_TankUI_role", _role];
// Oyuncunun taret yolu (nişancı istasyonu işlemleri için)
private _crew = (fullCrew _veh) select {(_x select 0) isEqualTo player};
uiNamespace setVariable ["SB_TankUI_turret", if (_crew isEqualTo []) then {[0]} else {(_crew select 0) select 3}];
// yükleyici kendi koltuğunun değil, ana topun (nişancı taretinin) mermisini seçer/yükler
if ((uiNamespace getVariable ["SB_TankUI_role", ""]) == "loader") then {
    private _g = (fullCrew _veh) select {(toLower (_x select 1)) == "gunner"};
    uiNamespace setVariable ["SB_TankUI_turret", if (_g isEqualTo []) then {[0]} else {(_g select 0) select 3}];
};
uiNamespace setVariable ["SB_TankUI_ctrls", []];
uiNamespace setVariable ["SB_TankUI_sig", ""];

// Yan donanım düğmelerinin etiketleri (araç dili)
(_display displayCtrl 7411) ctrlSetText (["SCR_AMMO"] call SB_fnc_lbl);
(_display displayCtrl 7412) ctrlSetText (["SCR_STATUS"] call SB_fnc_lbl);
(_display displayCtrl 7413) ctrlSetText (["SCR_STATION"] call SB_fnc_lbl);
(_display displayCtrl 7499) ctrlSetText (["CLOSE"] call SB_fnc_lbl);

// Palet (Leopard 2: açık gri iç mekan): gövde dokusu ve yan düğme yazıları
private _pal = getText (_profile >> "palette");
if (_pal != "") then {
    // doku PAA'ya çevrilmemişse (dosya yok) varsayılan gövde kalır
    private _hp = format ["\z\tank33\addons\tankui\data\housing_%1_ca.paa", _pal];
    if ((missionNamespace getVariable ["SB_TankUI_useTextures", true]) && {fileExists _hp}) then {
        (_display displayCtrl 7405) ctrlSetText _hp;
    };
    { (_display displayCtrl _x) ctrlSetTextColor [0.92, 0.94, 0.92, 1] } forEach [7411, 7412, 7413, 7499];
};

// Doku kapalıysa zemin zeytin yeşili yedek gövde olur; açıkken koyu zemin kalır (gövdenin arkasından dünya görünmesin)
if !(missionNamespace getVariable ["SB_TankUI_useTextures", true]) then { (_display displayCtrl 7401) ctrlSetBackgroundColor [0.25, 0.30, 0.20, 1] };
diag_log format ["[SB_TankUI] arac=%1 profil=%2 istasyon=%3 rol=%4 miras=%5", typeOf _veh, configName _profile, getText (_profile >> "station"), _role, ([_veh] call SB_fnc_classChain) select [0, 6]];
// Tanılama: fileExists sonucu (RPT)
diag_log format ["[SB_TankUI] fileExists ring=%1 housing=%2", fileExists "\z\tank33\addons\tankui\data\ring_ca.paa", fileExists "\z\tank33\addons\tankui\data\housing_ca.paa"];

// Role göre sekme düğmelerini diz (ammo -> 7411 / sekme 0, status -> 7412 / sekme 1)
private _tabMap = createHashMapFromArray [["ammo", [7411, 0]], ["status", [7412, 1]], ["station", [7413, 2]]];
private _p1 = ctrlPosition (_display displayCtrl 7411);
private _step = ((ctrlPosition (_display displayCtrl 7412)) select 1) - (_p1 select 1);
{ (_display displayCtrl _x) ctrlShow false } forEach [7411, 7412, 7413];

private _first = -1;
private _slot = 0;
{
    private _info = _tabMap getOrDefault [_x, []];
    // "station" sekmesi yalnızca profilde station tanımlıysa görünür
    if (_x == "station" && {getText (_profile >> "station") == ""}) then { _info = [] };
    if (_info isNotEqualTo []) then {
        _info params ["_idc", "_idx"];
        private _btn = _display displayCtrl _idc;
        _btn ctrlSetPosition [_p1 select 0, (_p1 select 1) + _step * _slot, _p1 select 2, _p1 select 3];
        _btn ctrlCommit 0;
        _btn ctrlShow true;
        _slot = _slot + 1;
        if (_first < 0) then { _first = _idx };
    };
} forEach getArray (_roleCfg >> "tabs");

[_first max 0] call SB_fnc_setTab;

private _pfh = [{ call SB_fnc_refresh }, 0.5] call CBA_fnc_addPerFrameHandler;
uiNamespace setVariable ["SB_TankUI_pfh", _pfh];
