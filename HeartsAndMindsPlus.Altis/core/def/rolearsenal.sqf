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
		"vn_xm177e1",
		"vn_xm177e1_camo",
		"vn_xm177_stock",
		"vn_xm177_stock_camo",
		"vn_xm16e1",
		"vn_xm16e1_xm148",
		"vn_m16",
		"vn_m16_camo",
		"vn_m16_xm148",
		"vn_m14",
		"vn_m14_camo",
		"vn_m1carbine", 
		"vn_m1carbine_gl",
		"vn_m2carbine",
		"vn_m2carbine_gl",
		"vn_m3a1",
		"vn_m40a1",
		"vn_m40a1_camo",
		"vn_m1897",
		"vn_m60",
		"vn_m79",
        //SECONDARY
		"vn_m1911", "vn_m79_p","vn_mx991_m1911",
		//LAUNCHER
		"vn_m72", "vn_m127", "vn_m20a1b1_01",
        //HELM
		"vn_b_helmet_m1_14_01",
		"vn_b_helmet_m1_15_01",
		"vn_b_helmet_m1_16_01",
		"vn_b_helmet_m1_18_01",
		"vn_b_helmet_m1_19_01",
		"vn_b_helmet_m1_02_01",
		"vn_b_helmet_m1_20_01",
		"vn_b_helmet_m1_03_01",
		"vn_b_helmet_m1_05_01",
		"vn_b_helmet_m1_06_01",
		"vn_b_helmet_m1_07_01",
		"vn_b_helmet_m1_09_01",
		"vn_b_helmet_m1_04_01",
		"vn_b_helmet_m1_17_01",
		"vn_b_helmet_m1_08_01",
		"vn_b_helmet_svh4_01_01",
		"vn_b_helmet_svh4_02_01",
		"vn_b_helmet_svh4_01_04",
		"vn_b_helmet_svh4_02_04",
		"vn_b_helmet_svh4_01_06",
		"vn_b_helmet_svh4_02_06",
		"vn_b_helmet_t56_01_01",
		"vn_b_helmet_t56_02_01",
		"vn_b_helmet_t56_01_02",
		"vn_b_helmet_t56_02_02",
		"vn_b_helmet_t56_01_03",
		"vn_b_helmet_t56_02_03",
        //UNIFORM
		"vn_b_uniform_macv_01_01",
		"vn_b_uniform_macv_01_07",
		"vn_b_uniform_macv_02_07",
		"vn_b_uniform_macv_02_01",
		"vn_b_uniform_macv_03_07",
		"vn_b_uniform_macv_03_01",
		"vn_b_uniform_macv_04_07",
		"vn_b_uniform_macv_04_01",
		"vn_b_uniform_macv_05_07",
		"vn_b_uniform_macv_05_01",
		"vn_b_uniform_macv_06_07",
		"vn_b_uniform_macv_06_01",
        //VEST
		"vn_b_vest_aircrew_01",
		"vn_b_vest_usarmy_11",
		"vn_b_vest_usarmy_12",
		"vn_b_vest_usarmy_13",
		"vn_b_vest_usarmy_14",
		"vn_b_vest_usarmy_10",
		"vn_b_vest_usarmy_05",
		"vn_b_vest_usarmy_08",
		"vn_b_vest_usarmy_07",
		"vn_b_vest_usarmy_06",
		"vn_b_vest_usarmy_09",
		"vn_b_vest_aircrew_03",
		"vn_b_vest_aircrew_05",
		"vn_b_vest_usarmy_02",
		"vn_b_vest_usarmy_03",
		"vn_b_vest_usarmy_04",
		"vn_b_vest_usarmy_01",
		"SOG_ACE_Items_Chest_Holster",
        //BACKPACK
		"vn_b_pack_static_tow",
		"vn_b_pack_lw_04",
		"vn_b_pack_static_m1919a4_high_01",
		"vn_b_pack_static_m1919a4_low_01",
		"vn_b_pack_static_m1919a6_01",
		"vn_b_pack_static_m2_scoped_high_01",
		"vn_b_pack_static_m2_high_01",
		"vn_b_pack_static_m2_scoped_low_01",
		"vn_b_pack_static_m2_low_01",
		"vn_b_pack_static_m2_01",
		"vn_b_pack_static_m29_01",
		"vn_b_pack_static_m60_high_01",
		"vn_b_pack_static_m60_low_01",
		"vn_b_pack_m5_01",
		"vn_b_pack_lw_07",
		"vn_b_pack_lw_05",
		"vn_b_pack_lw_02",
		"vn_b_pack_static_mk18",
		"vn_b_pack_lw_01",
		"vn_b_pack_lw_06",
		"vn_b_pack_prc77_01",
		"vn_b_pack_lw_03",
		"vn_b_pack_trp_03_02",
		"vn_b_pack_trp_01_02",
		"vn_b_pack_trp_04_02",
		"vn_b_pack_trp_02_02",
		"vn_b_pack_static_base_01",
		"vn_b_pack_ba18_01",
		"vn_b_pack_ba22_01",
		"vn_b_pack_t10_01",
		//FACEWEAR
		"vn_b_aviator",
		"vn_b_bandana_a",
		"vn_b_acc_m17_01",
		"vn_b_acc_m17_02",
		"vn_b_acc_goggles_01",
		"vn_b_acc_ms22001_01",
		"vn_b_acc_ms22001_02",
		"vn_b_spectacles",
		"vn_b_spectacles_tinted",
		"vn_b_acc_towel_01",
		"vn_b_acc_towel_02",
		//NVGS
		"m1952_flak_jacket_nvg",		
        //BINOCULARS
		"vn_m19_binocs_grn",
		"vn_m19_binocs_grey",
		"SM_SignalMirror",
		//SIGHTS
		"vn_o_1x_sp_m16",
		"vn_o_4x_m16",
		"vn_o_9x_m16",
		"vn_o_9x_m14",
		"vn_o_3x_m84",
		"vn_o_9x_m40a1",
		//RAIL
		"vn_b_m16",
		"vn_b_m14",
		"vn_b_camo_m14",
		"vn_b_carbine",
		"vn_b_camo_m40a1",
		"vn_b_m1897",
		//MUZZLE
		"vn_s_m16",
		"vn_s_m14",
		"vn_s_m3a1",
		"vn_s_m1911",
		//BIPOD
		"vn_bipod_m16",
		//PRIMARYAMMO
		"vn_m16_20_mag",
		"vn_m16_20_t_mag",
		"vn_carbine_15_mag",
		"vn_carbine_15_t_mag",
		"vn_m14_10_mag",
		"vn_m14_10_t_mag",
		"vn_m14_mag",
		"vn_m14_t_mag",
		"vn_m1897_buck_mag",
		"vn_m1897_fl_mag",
		"vn_m3a1_mag",
		"vn_m3a1_t_mag",
		"vn_m40a1_mag",
		"vn_m40a1_t_mag",
		"vn_m60_100_mag",
		"vn_m60_150_mag",
		"vn_m60_200_mag",
		"vn_m20a1b1_heat_mag",
		"vn_m20a1b1_wp_mag",
		"vn_m72_mag",
		//SECAMMO
		"vn_40mm_m381_he_mag",
		"vn_40mm_m397_ab_mag",
		"vn_40mm_m406_he_mag",
		"vn_40mm_m433_hedp_mag",
		"vn_40mm_m576_buck_mag",
		"vn_40mm_m583_flare_w_mag",
		"vn_40mm_m651_cs_mag",
		"vn_40mm_m661_flare_g_mag",
		"vn_40mm_m662_flare_r_mag",
		"vn_40mm_m680_smoke_w_mag",
		"vn_40mm_m682_smoke_r_mag",
		"vn_40mm_m695_flare_y_mag",
		"vn_40mm_m715_smoke_g_mag",
		"vn_40mm_m716_smoke_y_mag",
		"vn_40mm_m717_smoke_p_mag",
		"vn_m1911_mag",
		"vn_m127_mag",
		"vn_m128_mag",
		"vn_m129_mag",
		//GRENADES
		"vn_m14_grenade_mag",
		"vn_m34_grenade_mag",
		"vn_m61_grenade_mag",
		"vn_m67_grenade_mag",
		"vn_m7_grenade_mag",
		"vn_m18_green_mag",
		"vn_m18_purple_mag",
		"vn_m18_red_mag",
		"vn_m18_white_mag",
		"vn_m18_yellow_mag",
		"ACE_HandFlare_Green",
		"ACE_HandFlare_Red",
		"ACE_HandFlare_White",
		"ACE_HandFlare_Yellow",
		"vn_satchelcharge_02_throw_mag",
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
		"kat_m8paper",
		"ACE_CableTie",
		"ACE_EarPlugs",
		"vn_b_item_map",
		"vn_b_item_compass",
		"vn_b_item_watch",
		"vn_b_item_radio_urc10",
		"WBK_ShoulderLampItem_Regular",
		"WBK_HandFlashlight",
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