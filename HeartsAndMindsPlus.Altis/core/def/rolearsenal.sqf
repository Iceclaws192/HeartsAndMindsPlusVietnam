roleArsenal = { 
	params ["_box", "_player"];

	Private _UnitRole = roleDescription _player;

	//Clear the inventory
	clearMagazineCargoGlobal _box;
	clearItemCargoGlobal _box;
	clearBackpackCargoGlobal _box;
	clearWeaponCargoGlobal _box;

	_Role = [];

	if (_UnitRole == "Commander") then
	{_Role = "CO"};

	if (_UnitRole == "Rifleman") then
	{_Role = "RIFLEMAN"};

	if (_UnitRole == "Medic") then
	{_Role = "MEDIC"};

	if (_UnitRole == "Autorifleman") then
	{_Role = "AUTORIFLEMAN"};

	if (_UnitRole == "Engineer") then
	{_Role = "ENGINEER"};

	if (_UnitRole == "Pilot") then
	{_Role = "PILOT"};


	//Empty array of gear to add to the arsenal per player.
	Private _GearToAdd = [];

	//Define the gear for each Role
	    Private _DefaultGear = [
        //PRIMARY
		"vn_xm177e1", "vn_xm177e1_camo",
		"vn_xm177", "vn_xm177_camo", "vn_xm177_fg", "vn_xm177_short",
		"vn_xm177_stock", "vn_xm177_stock_camo",
		"vn_xm177_xm148", "vn_xm177_xm148_camo",
		"vn_xm16e1", "vn_xm16e1_xm148",
		"vn_m16", "vn_m16_camo", "vn_m16_xm148",
		"vn_m14", "vn_m14_camo", "vn_m40a1", "vn_m40a1_camo",
		"vn_m1carbine", "vn_m1carbine_gl", "vn_m2carbine", "vn_m2carbine_gl",
		"vn_type56",
		"vn_m45", "vn_m45_camo", "vn_m45_fold",
		"vn_l34a1", "vn_l34a1_f",
		"vn_mat49", "vn_mat49_f",
		"vn_m3a1", "vn_sten",
		"vn_m1a1_tommy", "vn_m1a1_tommy_so",
		"vn_m1897",
		"vn_rpd_shorty", "vn_rpd_shorty_01",
		"vn_m60", "vn_m60_shorty", "vn_m60_shorty_camo",
		"vn_m79",

		
        //SECONDARY
		"vn_m1911", "vn_hp", "vn_mk22", "vn_welrod", "vn_ppk", "vn_m79_p",
		//LAUNCHER
		"vn_m72", "vn_b40",
        //HELM
		"H_HelmetB",
		"H_HelmetB_camo",
		"H_HelmetB_snakeskin",
        //UNIFORM
		"U_B_CombatUniform_mcam",
        //VEST
		"V_PlateCarrier1_rgr",
		"V_PlateCarrier2_rgr",
		"V_PlateCarrierSpec_rgr",
        //BACKPACK
		"B_Carryall_mcamo",
		"ace_gunbag",
		//NVGS		
		"ACE_NVG_Gen4",
        //BINOCULARS
		"Rangefinder",
        //SIGHTS
		"optic_Aco",
		"ACE_optic_Arco_2D",
		"ACE_optic_Arco_PIP",
		"optic_Holosight_blk_F",
		"optic_MRCO",
		"optic_Hamr",
		"optic_ERCO_blk_F",
		//RAIL
		"acc_pointer_IR",	
		"ACE_acc_pointer_green",
		//MUZZLE
		"ACE_muzzle_mzls_H",
		"muzzle_snds_H",
		"ACE_muzzle_mzls_L",
		"muzzle_snds_M",
		//BIPOD
		"bipod_01_F_blk",
		"bipod_01_F_mtp",
		//PRIMARYAMMO
		"30Rnd_65x39_caseless_mag",
		"30Rnd_556x45_Stanag",
		"200Rnd_65x39_cased_Box",
		"MRAWS_HE_F",
		"MRAWS_HEAT55_F",
		"MRAWS_HEAT_F",
		//SECAMMO
		"16Rnd_9x21_Mag",
		"1Rnd_HE_Grenade_shell",
		"UGL_FlareCIR_F",
		"1Rnd_SmokeGreen_Grenade_shell",
		"1Rnd_SmokePurple_Grenade_shell",
		"1Rnd_SmokeRed_Grenade_shell",
		"1Rnd_Smoke_Grenade_shell",
		"1Rnd_SmokeYellow_Grenade_shell",
		//GRENADES
		"ACE_Chemlight_HiGreen",
		"ACE_Chemlight_HiYellow",
		"ACE_Chemlight_IR",
		"B_IR_Grenade",
		"HandGrenade",
		"MiniGrenade",
		"SmokeShellGreen",
		"SmokeShellPurple",
		"SmokeShellRed",
		"SmokeShellYellow",
		//EXPLOSIVES
		"DemoCharge_Remote_Mag",
		"SatchelCharge_Remote_Mag",
		//TOOLS
		"ACE_DefusalKit",
		"ACE_EntrenchingTool",
		"ACE_M26_Clacker",
		"ACE_Flashlight_XL50",
		"ACE_MapTools",
		"ACE_wirecutter",
		//MEDICAL
		"ACE_fieldDressing",
		"ACE_elasticBandage",
		"ACE_packingBandage",
		"ACE_quikclot",
		"ACE_bloodIV",
		"ACE_bloodIV_250",
		"ACE_bloodIV_500",
		"ACE_bodyBag",
		"ACE_epinephrine",
		"ACE_morphine",
		"ACE_splint",
		"ACE_tourniquet",
		"ACE_surgicalKit",
		//MISC
		"ACE_CableTie",
		"ACE_EarPlugs",
		"ACE_IR_Strobe_Item",
		"ItemMap",
		"ItemCompass",
		"ItemWatch",
		"ACE_SpareBarrel",
		"ACE_SpraypaintRed",
		"ACE_Banana"
      ];

    Private _CO = [
      ];

      Private _RIFLEMAN = [
      ];

      Private _MEDIC = [
      ];

      Private _AUTORIFLEMAN = [
			"LMG_Mk200_F"
      ];

      Private _ENGINEER = [
        	"ToolKit"
      ];

      Private _PILOT = [
        	"ToolKit"
      ];

	


	switch (_Role) do {
	case "CO": {
		_GearToAdd = _DefaultGear + _CO;
	};
	case "RIFLEMAN": {
		_GearToAdd = _DefaultGear + _RIFLEMAN;
	};
	case "MEDIC": {
		_GearToAdd = _DefaultGear + _MEDIC;
	};
	case "AUTORIFLEMAN": {
		_GearToAdd = _DefaultGear + _AUTORIFLEMAN;
	};
	case "ENGINEER": {
		_GearToAdd = _DefaultGear + _ENGINEER;
	};
	case "PILOT": {
		_GearToAdd = _DefaultGear + _PILOT;
	};
	default {
		_GearToAdd = _DefaultGear + ["ACE_Banana"];
	};
	};

	[_box, false] call ace_arsenal_fnc_removeBox;
	[_box, _GearToAdd, false] call ace_arsenal_fnc_initBox;
}