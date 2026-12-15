// Nişangâh plakaları: nişancı optiğine bakarken otomatik gösterilir (girişi engellemez)
[{ call SB_fnc_hudUpdate }, 0.3] call CBA_fnc_addPerFrameHandler;

// Trophy HV aktif koruma (opsiyonel): yalnızca sunucuda çalışır (CBA "Trophy aktif koruma" ayarı kapalıyken fonksiyon hemen çıkar).
if (isServer) then { [{ call SB_fnc_apsTick }, 0.15] call CBA_fnc_addPerFrameHandler };

// ACE self-interact: araç içindeyken "Tank sistemleri" girişi.
if (isClass (configFile >> "CfgPatches" >> "ace_interact_menu")) then {
    private _action = [
        "SB_TankUI_open", "Tank sistemleri", "",
        {[] call SB_fnc_openMenu},
        {_player in _target && {alive _target} && {!([_target] call SB_fnc_isDisabled)}}
    ] call ace_interact_menu_fnc_createAction;
    ["Tank", 1, ["ACE_SelfActions"], _action, true] call ace_interact_menu_fnc_addActionToClass;
};
