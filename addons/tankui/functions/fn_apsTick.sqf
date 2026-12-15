/*
 * Trophy HV aktif koruma (opsiyonel; CBA "SB_TankUI_aps"). Sunucuda 0.15 sn'de bir çalışır.
 * Kurulu ve ısınmış (3 sn) araçların çevresindeki roket / güdümlü füzelerden (MissileBase, RocketBase), araca yaklaşanları
 * [tehdit lambası: 400 m içinde; önleme: SB_TankUI_apsRange içinde] sol veya sağ önleyici ile imha eder. Tank mermileri (KE/HE) önlenmez.
 * Kullanılan komutlar (nearestObjects ile mermi sınıfı arama, deleteVehicle, worldToModel, createVehicle) BI wiki erişilemediği için doğrulanamadı.
 */
if !(missionNamespace getVariable ["SB_TankUI_aps", false]) exitWith {};
private _range = missionNamespace getVariable ["SB_TankUI_apsRange", 35];
private _full = missionNamespace getVariable ["SB_TankUI_apsRounds", 4];
{
    private _veh = _x;
    if (alive _veh && {serverTime >= ((_veh getVariable ["SB_apsArmedAt", 1e10]) + 3)}) then {
        private _vp = getPosASL _veh;
        {
            private _p = _x;
            private _v = velocity _p;
            private _dp = _vp vectorDiff (getPosASL _p);
            if ((vectorMagnitude _v) > 20 && {(_v vectorDotProduct _dp) > 0}) then {
                if ((_veh getVariable ["SB_apsThreatUntil", 0]) < (serverTime + 0.5)) then { _veh setVariable ["SB_apsThreatUntil", serverTime + 1.5, true] };
                private _d = _veh distance _p;
                if (_d <= _range) then {
                    private _local = _veh worldToModel (ASLToAGL (getPosASL _p));
                    private _right = (_local select 0) >= 0;
                    private _cvar = ["SB_apsL", "SB_apsR"] select _right;
                    private _tvar = ["SB_apsReadyL", "SB_apsReadyR"] select _right;
                    if ((_veh getVariable [_cvar, _full]) > 0 && {serverTime >= (_veh getVariable [_tvar, 0])}) then {
                        private _pos = getPosASL _p;
                        deleteVehicle _p;
                        _veh setVariable [_cvar, ((_veh getVariable [_cvar, _full]) - 1), true];
                        _veh setVariable [_tvar, serverTime + 1.5];
                        createVehicle ["SmallSecondary", ASLToAGL _pos, [], 0, "CAN_COLLIDE"];
                        ["Trophy: tehdit engellendi"] remoteExec ["systemChat", crew _veh];
                    };
                };
            };
        } forEach (nearestObjects [_veh, ["MissileBase", "RocketBase"], 400]);
    };
} forEach (vehicles select {_x getVariable ["SB_apsArmed", false]});
