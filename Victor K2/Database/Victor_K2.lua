local WOLALIGHT_STROBES          = 1
local WOLALIGHT_SPOTS            = 2
local WOLALIGHT_NAVLIGHTS        = 3
local WOLALIGHT_FORMATION_LIGHTS = 4
local WOLALIGHT_BEACONS          = 7

local VICTOR_K2 = {
	Name        = "Victor_K2",
	DisplayName = _("Victor K2"),
	Picture     = "Victor_K2.png",
	Rate        = 50,
	Shape       = "Victor_K2",
	WorldID     = WSTYPE_PLACEHOLDER,

	shape_table_data = {
		{
			file        = "Victor_K2",
			life        = 20,
			vis         = 3,
			desrt       = "Victor_K2_destr",
			fire        = { 300, 5 },
			username    = "Victor_K2",
			index       = WSTYPE_PLACEHOLDER,
			classname   = "lLandPlane",
			positioning = "BYNORMAL",
		},
		{
			name = "Victor_K2_destr",
			file = "C-130-oblomok",
			fire = { 240, 2 },
		},
	},

	defFuelRatio = 0.8,
	mapclasskey = "P0091000064",
	attribute   = { wsType_Air, wsType_Airplane, wsType_Cruiser, WSTYPE_PLACEHOLDER, "Tankers", "Refuelable", },
	Categories  = { "{8A302789-A55D-4897-B647-66493FA6826F}", "Tanker", },

	M_empty    = 49900,
	M_nominal  = 85000,
	M_max      = 101150,
	M_fuel_max = 46000,
	H_max      = 15000,
	average_fuel_consumption = 0.19,

	CAS_min    = 72,
	V_opt      = 230,
	V_take_off = 80,
	V_land     = 72,
	V_max_sea_level = 280,
	V_max_h    = 280,
	Vy_max     = 20,
	Mach_max   = 0.92,
	range      = 7400,

	has_afteburner     = false,
	has_speedbrake     = true,
	radar_can_see_ground = false,

	AOA_take_off = 0.14,
	bank_angle_max = 45,
	Ny_min   = 0.5,
	Ny_max   = 2.0,
	Ny_max_e = 2.0,
	tand_gear_max = 0.577,
	flaps_maneuver = 0.5,

	wing_area  = 241.3,
	wing_span  = 35.66,
	length     = 35.05,
	height     = 8.57,
	thrust_sum_max = 37380,
	thrust_sum_ab  = 37380,

	crew_size = 5,
	RCS       = 80,
	detection_range_max = 0,
	IR_emission_coeff    = 1.0,
	IR_emission_coeff_ab = 0,
	stores_number = 0,

	nose_gear_pos  = {  3.39, -2.53, 0.0 },
	main_gear_pos  = { -3.37, -2.52, 4.90 },
	nose_gear_wheel_diameter = 0.60,
	main_gear_wheel_diameter = 0.62,
	wing_tip_pos   = { -8.0, -0.5, 17.0 },

	engines_count   = 4,
	engines_nozzles = {
		[1] = { pos = { -8.5, -0.1, -3.4 }, elevation = 0, diameter = 1.0, exhaust_length_ab = 3, exhaust_length_ab_K = 0.76, smokiness_level = 0.1 },
		[2] = { pos = { -8.5, -0.1, -2.2 }, elevation = 0, diameter = 1.0, exhaust_length_ab = 3, exhaust_length_ab_K = 0.76, smokiness_level = 0.1 },
		[3] = { pos = { -8.5, -0.1,  2.2 }, elevation = 0, diameter = 1.0, exhaust_length_ab = 3, exhaust_length_ab_K = 0.76, smokiness_level = 0.1 },
		[4] = { pos = { -8.5, -0.1,  3.4 }, elevation = 0, diameter = 1.0, exhaust_length_ab = 3, exhaust_length_ab_K = 0.76, smokiness_level = 0.1 },
	},

	crew_members = {
		[1] = { ejection_seat_name = 0, drop_canopy_name = 0, pos = { 9.0, 1.2, -0.4 } },
		[2] = { ejection_seat_name = 0, drop_canopy_name = 0, pos = { 9.0, 1.2,  0.4 } },
	},

	fires_pos = {
		[1] = { -2.0,  0.3,  0.0 },
		[2] = { -4.0,  0.0,  6.0 },
		[3] = { -4.0,  0.0, -6.0 },
		[4] = { -8.5, -0.1,  2.8 },
		[5] = { -8.5, -0.1, -2.8 },
	},

	chaff_flare_dispenser = {},
	Pylons = {},

	singleInFlight = true,
	tanker_type = 0,
	is_tanker   = true,
	refueling_points_count = 2,
	refueling_points = {
		[1] = { pos = { -24.87, -5.68, -12.84 }, clientType = 3 },
		[2] = { pos = { -24.87, -5.68,  12.84 }, clientType = 3 },
	},

	Sensors = {
		RWR = "Abstract RWR",
	},
	TACAN = true,

	HumanRadio = {
		frequency    = 251.0,
		editable     = true,
		minFrequency = 225.0,
		maxFrequency = 399.975,
		modulation   = MODULATION_AM,
	},

	Tasks       = { aircraft_task(Refueling), },
	DefaultTask = aircraft_task(Refueling),

	SFM_Data = {
		aerodynamics = {
			Cy0       = 0,
			Mzalfa    = 4.355,
			Mzalfadt  = 0.8,
			kjx       = 2.75,
			kjz       = 0.00125,
			Czbe      = -0.016,
			cx_gear   = 0.015,
			cx_flap   = 0.05,
			cy_flap   = 1,
			cx_brk    = 0.06,
			table_data = {
				{ 0,   0.023, 0.117, 0.064, 0,     0.5,   20,   1.4 },
				{ 0.2, 0.023, 0.117, 0.064, 0,     1.5,   20,   1.4 },
				{ 0.4, 0.023, 0.117, 0.064, 0,     2.5,   20,   1.4 },
				{ 0.6, 0.025, 0.117, 0.064, 0.022, 3.5,   20,   1.4 },
				{ 0.7, 0.03,  0.117, 0.083, 0.031, 3.5,   20,   1.2 },
				{ 0.8, 0.032, 0.117, 0.107, 0.04,  3.5,   20,   1   },
				{ 0.9, 0.045, 0.117, 0.148, 0.058, 3.5,   20,   0.8 },
				{ 1,   0.054, 0.117, 0.199, 0.1,   3.5,   20,   0.7 },
				{ 1.5, 0.054, 0.117, 0.199, 0.1,   3.5,   20,   0.2 },
			},
		},
		engine = {
			Nmg     = 67.5,
			MinRUD  = 0,
			MaxRUD  = 1,
			MaksRUD = 1,
			ForsRUD = 1,
			type    = "TurboJet",
			hMaxEng = 19.5,
			dcx_eng = 0.0085,
			cemax   = 1.24,
			cefor   = 2.56,
			dpdh_m  = 9000,
			dpdh_f  = 9000,
			table_data = {
				{ 0   , 366000, 366000 },
				{ 0.2 , 306394, 306394 },
				{ 0.4 , 273324, 273324 },
				{ 0.6 , 245894, 245894 },
				{ 0.7 , 247853, 247853 },
				{ 0.8 , 256670, 256670 },
				{ 0.9 , 268426, 268426 },
				{ 1.0 , 273324, 273324 },
				{ 1.1 , 274304, 274304 },
				{ 1.2 , 260589, 260589 },
				{ 1.3 ,  93069,  93069 },
			},
		},
	},

	Damage = verbose_to_dmg_properties({
		["NOSE_CENTER"]         = { critical_damage = 5,  args = {146} },
		["COCKPIT"]             = { critical_damage = 20, args = {65} },
		["CABIN_LEFT_SIDE"]     = { critical_damage = 4,  args = {150} },
		["CABIN_RIGHT_SIDE"]    = { critical_damage = 4,  args = {147} },
		["CABIN_BOTTOM"]        = { critical_damage = 4,  args = {152} },
		["FUSELAGE_LEFT_SIDE"]  = { critical_damage = 6,  args = {148} },
		["FUSELAGE_RIGHT_SIDE"] = { critical_damage = 6,  args = {149} },
		["FUSELAGE_BOTTOM"]     = { critical_damage = 7,  args = {153} },
		["ENGINE_L_VNUTR"]      = { critical_damage = 3,  args = {167} },
		["ENGINE_R_VNUTR"]      = { critical_damage = 3,  args = {161} },
		["ENGINE_L_VNESHN"]     = { critical_damage = 3,  args = {162} },
		["ENGINE_R_VNESHN"]     = { critical_damage = 3,  args = {163} },
		["WING_L_OUT"]          = { critical_damage = 8,  args = {223}, deps_cells = {"ELERON_L"} },
		["WING_R_OUT"]          = { critical_damage = 8,  args = {213}, deps_cells = {"ELERON_R"} },
		["WING_L_CENTER"]       = { critical_damage = 9,  args = {224}, deps_cells = {"WING_L_OUT"} },
		["WING_R_CENTER"]       = { critical_damage = 9,  args = {214}, deps_cells = {"WING_R_OUT"} },
		["WING_L_IN"]           = { critical_damage = 20, args = {225}, deps_cells = {"WING_L_CENTER", "ENGINE_L_VNUTR", "ENGINE_L_VNESHN"} },
		["WING_R_IN"]           = { critical_damage = 20, args = {215}, deps_cells = {"WING_R_CENTER", "ENGINE_R_VNUTR", "ENGINE_R_VNESHN"} },
		["ELERON_L"]            = { critical_damage = 3,  args = {226} },
		["ELERON_R"]            = { critical_damage = 3,  args = {216} },
		["FIN_L_BOTTOM"]        = { critical_damage = 9,  args = {142}, deps_cells = {"RUDDER_L"} },
		["RUDDER_L"]            = { critical_damage = 6,  args = {248} },
		["STABILIZER_L_IN"]     = { critical_damage = 5,  args = {236}, deps_cells = {"ELEVATOR_L_IN"} },
		["ELEVATOR_L_IN"]       = { critical_damage = 2,  args = {240} },
		["STABILIZER_R_IN"]     = { critical_damage = 5,  args = {234}, deps_cells = {"ELEVATOR_R_IN"} },
		["ELEVATOR_R_IN"]       = { critical_damage = 2,  args = {237} },
		["TAIL_BOTTOM"]         = { critical_damage = 5,  args = {143} },
		["TAIL_LEFT_SIDE"]      = { critical_damage = 5,  args = {141} },
		["TAIL_RIGHT_SIDE"]     = { critical_damage = 5,  args = {140} },
	},
	{
		["Line_KIL_L"]    = 43,
		["Line_NOSE"]     = 0,
		["Line_STABIL_L"] = 47,
		["Line_STABIL_R"] = 48,
		["Line_WING_L"]   = 35,
		["Line_WING_R"]   = 36,
	}),
	DamageParts = {},

	lights_data = {
		typename = "collection",
		lights = {
			[WOLALIGHT_STROBES] = { typename = "collection", lights = {} },
			[WOLALIGHT_SPOTS] = {
				typename = "collection",
				lights = {
					{ typename = "spotlight", connector = "MAIN_SPOT_PTR",   position = { -4.530, -0.737,  10.000 }, argument = 209 },
					{ typename = "spotlight", connector = "RESERV_SPOT_PTR", position = { -4.530, -0.737, -10.000 }, argument = 208 },
				},
			},
			[WOLALIGHT_NAVLIGHTS] = {
				typename = "collection",
				lights = {
					{
						typename = "omnilight", connector = "BANO_0", position = { -17.213, -0.028, 0.000 }, argument = 192,
						color = { 1.0, 1.0, 1.0, 0.17 }, range = 6.0,
					},
					{
						typename = "omnilight", connector = "BANO_1", position = { -9.446, -0.836, -17.034 }, argument = 190,
						color = { 1.0, 0.05, 0.15, 0.17 }, range = 18.0,
					},
					{
						typename = "omnilight", connector = "BANO_2", position = { -9.446, -0.836, 17.034 }, argument = 191,
						color = { 0.0, 0.894, 0.6, 0.17 }, range = 18.0,
					},
				},
			},
			[WOLALIGHT_BEACONS] = {
				typename = "collection",
				lights = {
					{
						typename = "omnilight", connector = "BEACON_TOP", position = { -1.618, 1.505, 0.000 }, argument = 193,
						color = { 1.0, 0.05, 0.05, 0.2 }, range = 15.0,
						controller = "Strobe", mode = 0, power_up_t = 0.2, period = 1.2, reduced_flash_time = 0.25, phase_shift = 0.0,
					},
					{
						typename = "omnilight", connector = "BEACON_BOTTOM", position = { 1.625, -1.639, 0.000 }, argument = 194,
						color = { 1.0, 0.05, 0.05, 0.2 }, range = 15.0,
						controller = "Strobe", mode = 0, power_up_t = 0.2, period = 1.2, reduced_flash_time = 0.25, phase_shift = 0.5,
					},
				},
			},
		},
	},
}

local function copy_table(t)
	if type(t) ~= "table" then return t end
	local c = {}
	for k, v in pairs(t) do c[k] = copy_table(v) end
	return c
end

local VICTOR_K2_LH = copy_table(VICTOR_K2)
VICTOR_K2_LH.Name        = "Victor_K2_LH"
VICTOR_K2_LH.DisplayName = _("Victor K2 (Long Hose)")
VICTOR_K2_LH.Shape       = "Victor_K2_LH"
VICTOR_K2_LH.shape_table_data[1].file     = "Victor_K2_LH"
VICTOR_K2_LH.shape_table_data[1].username = "Victor_K2_LH"
VICTOR_K2_LH.shape_table_data[1].desrt    = "Victor_K2_LH_destr"
VICTOR_K2_LH.shape_table_data[2].name     = "Victor_K2_LH_destr"
VICTOR_K2_LH.refueling_points = {
	[1] = { pos = { -32.20, -7.44, -12.84 }, clientType = 3 },
	[2] = { pos = { -32.20, -7.44,  12.84 }, clientType = 3 },
}

add_aircraft(VICTOR_K2)
add_aircraft(VICTOR_K2_LH)
