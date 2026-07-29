---# src\modules\base.lua
--!native
--!optimize 2

if not LPH_OBFUSCATED then
	LPH_JIT = function(...)
		return ...
	end
	LPH_JIT_MAX = function(...)
		return ...
	end
	LPH_NO_VIRTUALIZE = function(...)
		return ...
	end
	LPH_NO_UPVALUES = function(f)
		return (function(...)
			return f(...)
		end)
	end
	LPH_ENCSTR = function(...)
		return ...
	end
	LPH_ENCNUM = function(...)
		return ...
	end
	LPH_ENCFUNC = function(func, key1, key2)
		if key1 ~= key2 then return print("LPH_ENCFUNC mismatch") end
		return func
	end
	LPH_CRASH = function()
        print(debug.traceback())
		return coroutine.yield()
	end
	PRIMA_DiscordUser = "swim"
	PRIMA_DiscordID = 1337
	PRIMA_SecondsLeft = 9999
	PRIMA_Note = "scp,alpha"
	PRIMA_IsLifetime = true
end

local cloneref, checkcaller, getnamecallmethod, getcallingscript = cloneref or function(...) return ... end, checkcaller, getnamecallmethod, getcallingscript

local getupvalues = debug.getupvalues
local getupvalue  = debug.getupvalue
local setupvalue  = debug.setupvalue

local getconstants = debug.getconstants
local getconstant  = debug.getconstant
local setconstant  = debug.setconstant

local getstack = debug.getstack
local setstack = debug.setstack

local getinfo        = debug.getinfo
local debugtraceback = debug.traceback

local tablecreate = table.create
local mathfloor   = math.floor
local mathround   = math.round
local mathrandom  = math.random
local tostring    = tostring
local unpack      = table.unpack
local rawget      = rawget
local tick        = tick

local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local UserInputService  = cloneref(game:GetService("UserInputService"))
local TweenService      = cloneref(game:GetService("TweenService"))
local HttpService       = cloneref(game:GetService("HttpService"))
local RunService        = cloneref(game:GetService("RunService"))
local GuiService        = cloneref(game:GetService("GuiService"))
local workspace         = cloneref(game:GetService("Workspace"))
local Lighting          = cloneref(game:GetService("Lighting"))
local Players           = cloneref(game:GetService("Players"))

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local GuiInset = GuiService:GetGuiInset()

local _FindFirstChildOfClass = game.FindFirstChildOfClass
local _WorldToViewportPoint  = Camera.WorldToViewportPoint
local _VectorToObjectSpace   = CFrame.new().VectorToObjectSpace
local _FindFirstChild        = game.FindFirstChild
local _IsDescendantOf        = game.IsDescendantOf

local _Vector2zeromin        = Vector2.zero.Min
local _Vector2zeromax        = Vector2.zero.Max
local _Vector2new            = Vector2.new

local vector_normalize       = vector.normalize
local vector_create          = vector.create
local vector_min             = vector.min
local vector_max             = vector.max
local vector_one             = vector_create(1, 1, 1)
local vector_zero            = vector_create(0, 0, 0)
local vector_yaxis           = vector_create(0, 1, 0)
local vector_xzaxis          = vector_create(1, 0, 1)

local task_synchronize       = task.synchronize
local task_desynchronize     = task.desynchronize

local _CFramenew             = CFrame.new

local _IsKeyDown             = UserInputService.IsKeyDown
local _Raycast               = workspace.Raycast
local _IsA                   = game.IsA

---# src\modules\cheat\main.lua
local Folder = "villosus"
makefolder(Folder)

local ImagesFolder = string.format( "%s\\%s\\", Folder, "Images" )
makefolder(ImagesFolder)

local FontsFolder = string.format( "%s\\%s\\", Folder, "Fonts" )
makefolder(FontsFolder)

local TempFontsFolder = string.format( "%s\\%s\\", Folder, "TempFontsFolder" )
makefolder(TempFontsFolder)
delfolder(TempFontsFolder) -- we do a little trolling
makefolder(TempFontsFolder)

local Fonts, Images = LPH_JIT(function()
	local RunService = game:GetService("RunService")
	local HttpService = game:GetService("HttpService")

	local Fonts = {
		URL = "https://villos.us/assets/",

		Names = {
			"Tahoma",
			"TahomaXP",
			"Comfortaa",
			"Verdana",
			"SmallestPixel7",
			"Proggy",
		},

		Data = {}
	}; do
		function Fonts.Load(font)
			if not RunService:IsStudio() then
				local TTF = string.format("%s%s.ttf", FontsFolder, font)
				local JSON = string.format("%s%s.json", FontsFolder, font)

				if not isfile(TTF) then
					local success, data = pcall(function()
						return game:HttpGet( string.format("%s%s.txt", Fonts.URL, font) )
					end)

					if success and data then
						writefile(TTF, data)
					else
						return
					end			
				end

				if not isfile(JSON) then
					local Font = {
						name = font,
						faces = {{
							name = "Regular",
							weight = 400,
							style = "normal",
							assetId = getcustomasset(TTF)
						}}
					}

					writefile(JSON, HttpService:JSONEncode(Font))
				end

				local temp_TTF = string.format("%s%s.ttf", TempFontsFolder, font)
				local temp_JSON = string.format("%s%s.json", TempFontsFolder, font)
				writefile(temp_TTF, readfile(TTF))
				writefile(temp_JSON, HttpService:JSONEncode({
					name = font,
					faces = {{
						name = "Regular",
						weight = 400,
						style = "normal",
						assetId = getcustomasset(temp_TTF)
					}}
				}))

				Fonts.Data[font] = Font.new(getcustomasset(temp_JSON), Enum.FontWeight.Regular)
			end
		end

		function Fonts.Get(font)
			return Fonts.Data[font]
		end

		for _,font in Fonts.Names do
			Fonts.Load(font)
		end
	end

	local Images = {
		URL = "https://villos.us/assets/",

		Names = {
			"uidropdown",
			"checkerslong",
			"dotcursor",
			"saturation_gradient",
			"checkers"
		},

		Data = {}
	}; do
		function Images.Load(image)
			if not RunService:IsStudio() then
				local PNG = string.format("%s%s.png", ImagesFolder, image)

				if not isfile(PNG) then
					local success, data = pcall(function()
						return game:HttpGet( string.format( "%s%s.txt", Images.URL, image ) )
					end)

					if success and data then
						writefile(PNG, data)
					else
						return
					end
				end

				Images.Data[image] = getcustomasset(PNG)
			end
		end

		function Images.Get(image)
			return Images.Data[image]
		end

		for _,image in Images.Names do
			Images.Load(image)
		end
	end
	return Fonts, Images
end)();

local cheat = {
	ui = {},
	connections = {},
	drawings = {},
	hooks = {}
}

do
	cheat.safe_notification = Instance.new("BindableEvent")
	cheat.safe_notification.Event:Connect(function(msg, delay)
		cheat.ui.library:Notify(msg, delay)
	end)
end

---# src\modules\cheat\utility.lua
do
local utility = {}

utility.panic = function(reason)
	LocalPlayer:Kick(`\nvillos.us error\n\nHere's the reason for the error:\n{reason}\n\nSend this screenshot to the developers if the error persists.`)
	return coroutine.yield()
end

utility.rich_text = function(text, color)
	return string.format('<font color="rgb(%s, %s, %s)">%s</font>', math.floor(color.r * 255), math.floor(color.g * 255), math.floor(color.b * 255), text)
end

utility.new_connection = function(connection, func)
	local connection = connection:Connect(func)
	cheat.connections[func] = connection

	local obj = {}

	function obj:Disconnect()
		if connection and func then
			cheat.connections[func] = nil
			func = nil
			connection:Disconnect()
		end
		obj.Disconnect = nil
		obj = nil
	end

	return obj
end

utility.new_parallel_connection = function(connection, func)
	local connection = connection:ConnectParallel(func)
	cheat.connections[func] = connection

	local obj = {}

	function obj:Disconnect()
		if connection and func then
			cheat.connections[func] = nil
			func = nil
			connection:Disconnect()
		end
		obj.Disconnect = nil
		obj = nil
	end

	return obj
end

utility.new_renderstepped = function(priority, func)
	local name = ""
	for i=1,128 do
		name ..= string.char(mathrandom(1, 254))
	end

	RunService:BindToRenderStep(name, priority, func)
	cheat.connections[func] = name

	local obj = {}

	function obj:Disconnect()
		if func then
			cheat.connections[func] = nil
			func = nil
			RunService:UnbindFromRenderStep(name)
		end
		obj.Disconnect = nil
		obj = nil
	end

	return obj
end

utility.new_drawing = function(drawobj, args)
	local obj = Drawing.new(drawobj)
	for i, v in (args) do
		obj[i] = v
	end
	cheat.drawings[obj] = obj
	return obj
end

utility.gc_sig_scan = function(scan_table)
	--[=[
		["table"] = {
			[{["setTargetRotation"] = "function", ["updateKinematics"] = "function"}] = function(gc)
				bloxstrike.gc.character_kinematics = gc
			end,
			[{["Flash"] = function(gc, v)
				return type(v) == "function" and debug.info(v, "s") == "ReplicatedStorage.Components.Common.VFXLibary.FlashEffect"
			end}] = function(gc)
				bloxstrike.gc.flash_effect = gc
			end
		}
		["function"] = {
			[{["n"] = "foid_call_anticheat"}] = function(gc)
				bloxstrike.gc.foid_call_anticheat = gc
			end
		},
		

		["tests"] = {
			["perform_raycast"] = "function",

			["get_ray_ignore"] = "function",
			["get_spread_direction"] = "function",

			["inventory_controller"] = "table",

			["character_kinematics"] = "table",

			["flash_effect"] = "table",
			["camera_controller"] = "table",
			["springs"] = "table",
			["weapon_component"] = "table"
		},

		["passed_tests"] = {}
	]=]

	local res = {
		gc = {},
		passed_tests = {}
	}

	local collected_gc = res.gc
	local passed_tests = res.passed_tests

	for _, gc in getgc(true) do
		local gc_type = type(gc)
		local tests = scan_table[gc_type]
			
		if not tests then continue end

		if gc_type == "table" then
			for test, final in tests do
				local value_test_failure = false
				for gc_index, value_test in test do
					local v = rawget(gc, gc_index)

					if type(value_test) == "string" and type(v) ~= value_test then
						value_test_failure = true
					elseif type(value_test) == "function" and not value_test(gc, v) then
						value_test_failure = true
					end
						
					if value_test_failure then break end
				end

				if value_test_failure then continue end

				final(gc)
			end
		elseif gc_type == "function" then
			for test, final in tests do
				local info_test_failure = false
				for gc_info, info_test in test do
					local v = debug.info(gc, gc_info)
					if v ~= info_test then
						info_test_failure = true
						break
					end
				end

				if info_test_failure then continue end

				final(gc)
			end
		end
	end

	for index, gc_type in scan_table.tests do
		local gc = collected_gc[index]
		passed_tests[index] = type(gc) == gc_type
	end

	return res
end

utility.new_hook = function(func, newf)
	local old
	old = hookfunction(func, newf)
	cheat.hooks[func] = old
	return old
end

utility.unhook = function(func)
	if cheat.hooks[func] then
		hookfunction(func, cheat.hooks[func])
		return true
	end
	return false
end

utility.new_meta_hook = function(userdata, method, newf)
	local new_meta = {}
	for i, v in getrawmetatable(userdata) do
		new_meta[i] = v
	end

	local old = new_meta[method]
	new_meta[method] = newf

	setrawmetatable(userdata, new_meta)

	return old
end

utility.new_instance = function(new, args)
	local obj = Instance.new(new)
	for i, v in args do
		obj[i] = v
	end
	return obj
end

utility.unload = function()
	for func, connection in cheat.connections do
		if typeof(connections) == "RBXScriptConnection" then
			connection:Disconnect()
		else
			RunService:UnbindFromRenderStep(connection)
		end
		cheat.connections[func] = nil
	end
	for func, original in cheat.hooks do
		hookfunction(func, original)
	end
end

utility.countries = {
	["MS"] = "Montserrat",
	["FK"] = "Falkland Islands (Malvinas)",
	["CC"] = "Cocos Islands",
	["HK"] = "Hong Kong",
	["EC"] = "Ecuador",
	["PS"] = "Palestine",
	["MK"] = "Macedonia",
	["RS"] = "Serbia",
	["US"] = "United States",
	["WS"] = "Samoa",
	["CK"] = "Cook Islands",
	["LC"] = "Saint Lucia",
	["DK"] = "Denmark",
	["SC"] = "Seychelles",
	["AS"] = "American Samoa",
	["TC"] = "Turks and Caicos Islands",
	["BS"] = "Bahamas",
	["ES"] = "Spain",
	["KP"] = "North Korea",
	["GS"] = "South Georgia and the South Sandwich Islands",
	["PK"] = "Pakistan",
	["IS"] = "Iceland",
	["SY"] = "Syria",
	["IR"] = "Iran",
	["TK"] = "Tokelau",
	["NP"] = "Nepal",
	["CU"] = "Cuba",
	["ZW"] = "Zimbabwe",
	["GH"] = "Ghana",
	["LB"] = "Lebanon",
	["MH"] = "Marshall Islands",
	["YE"] = "Yemen",
	["KH"] = "Cambodia",
	["VN"] = "Vietnam",
	["MX"] = "Mexico",
	["WF"] = "Wallis and Futuna",
	["VI"] = "Virgin Islands (US)",
	["VG"] = "Virgin Islands (British)",
	["EH"] = "Western Sahara",
	["BH"] = "Bahrain",
	["CH"] = "Switzerland",
	["MU"] = "Mauritius",
	["VU"] = "Vanuatu",
	["LA"] = "Laos",
	["CX"] = "Christmas Island",
	["UY"] = "Uruguay",
	["MW"] = "Malawi",
	["AE"] = "United Arab Emirates",
	["UA"] = "Ukraine",
	["PH"] = "Philippines",
	["GP"] = "Guadeloupe",
	["UG"] = "Uganda",
	["SR"] = "Suriname",
	["JP"] = "Japan",
	["AX"] = "Aland Islands",
	["MG"] = "Madagascar",
	["SH"] = "Saint Helena, Ascension and Tristan da Cunha",
	["CA"] = "Canada",
	["BA"] = "Bosnia and Herzegovina",
	["GI"] = "Gibraltar",
	["FI"] = "Finland",
	["GA"] = "Gabon",
	["LI"] = "Liechtenstein",
	["KI"] = "Kiribati",
	["CD"] = "Congo (DRC)",
	["AI"] = "Anguilla",
	["LY"] = "Libya",
	["KY"] = "Cayman Islands",
	["ST"] = "Sao Tome and Principe",
	["NC"] = "New Caledonia",
	["NA"] = "Namibia",
	["CI"] = "Ivory Coast",
	["BI"] = "Burundi",
	["SA"] = "Saudi Arabia",
	["MN"] = "Mongolia",
	["CY"] = "Cyprus",
	["BY"] = "Belarus",
	["MD"] = "Moldova",
	["BQ"] = "Bonaire, Saint Eustatius and Saba",
	["AQ"] = "Antarctica",
	["ME"] = "Montenegro",
	["GQ"] = "Equatorial Guinea",
	["ZA"] = "South Africa",
	["TH"] = "Thailand",
	["NI"] = "Nicaragua",
	["TZ"] = "Tanzania",
	["GF"] = "French Guiana",
	["IQ"] = "Iraq",
	["IO"] = "British Indian Ocean Territory",
	["CF"] = "Central African Republic",
	["MQ"] = "Martinique",
	["KN"] = "Saint Kitts and Nevis",
	["SZ"] = "Swaziland",
	["BE"] = "Belgium",
	["LV"] = "Latvia",
	["AF"] = "Afghanistan",
	["BF"] = "Burkina Faso",
	["AN"] = "Netherlands Antilles",
	["BN"] = "Brunei Darussalam",
	["CN"] = "China",
	["NF"] = "Norfolk Island",
	["SV"] = "El Salvador",
	["TV"] = "Tuvalu",
	["LK"] = "Sri Lanka",
	["SS"] = "South Sudan",
	["MY"] = "Malaysia",
	["TF"] = "French Southern Territories",
	["IN"] = "India",
	["BV"] = "Bouvet Island",
	["SI"] = "Slovenia",
	["PF"] = "French Polynesia",
	["SK"] = "Slovakia",
	["SX"] = "Sint Maarten",
	["MP"] = "Northern Mariana Islands",
	["SL"] = "Sierra Leone",
	["SN"] = "Senegal",
	["TN"] = "Tunisia",
	["CV"] = "Cape Verde",
	["MO"] = "Macao",
	["VC"] = "Saint Vincent and the Grenadines",
	["PN"] = "Pitcairn Islands",
	["JO"] = "Jordan",
	["CG"] = "Congo",
	["RW"] = "Rwanda",
	["EG"] = "Egypt",
	["FO"] = "Faroe Islands",
	["KW"] = "Kuwait",
	["BG"] = "Bulgaria",
	["AG"] = "Antigua and Barbuda",
	["BO"] = "Bolivia",
	["KG"] = "Kyrgyzstan",
	["DO"] = "Dominican Republic",
	["CO"] = "Colombia",
	["TW"] = "Taiwan",
	["GG"] = "Guernsey",
	["MF"] = "Saint Martin",
	["NE"] = "Niger",
	["TG"] = "Togo",
	["SG"] = "Singapore",
	["BW"] = "Botswana",
	["AW"] = "Aruba",
	["PG"] = "Papua New Guinea",
	["MT"] = "Malta",
	["QA"] = "Qatar",
	["KR"] = "Korea",
	["RO"] = "Romania",
	["GW"] = "Guinea-Bissau",
	["TO"] = "Tonga",
	["SO"] = "Somalia",
	["NO"] = "Norway",
	["CW"] = "Curaçao",
	["PY"] = "Paraguay",
	["PA"] = "Panama",
	["PW"] = "Palau",
	["AO"] = "Angola",
	["IL"] = "Israel",
	["PT"] = "Portugal",
	["GL"] = "Greenland",
	["BD"] = "Bangladesh",
	["NU"] = "Niue",
	["LT"] = "Lithuania",
	["CL"] = "Chile",
	["NG"] = "Nigeria",
	["AL"] = "Albania",
	["BL"] = "Saint Barthelemy",
	["ID"] = "Indonesia",
	["NZ"] = "New Zealand",
	["GD"] = "Grenada",
	["TT"] = "Trinidad and Tobago",
	["AT"] = "Austria",
	["BT"] = "Bhutan",
	["MC"] = "Monaco",
	["TD"] = "Chad",
	["NR"] = "Nauru",
	["LS"] = "Lesotho",
	["GY"] = "Guyana",
	["MA"] = "Morocco",
	["IT"] = "Italy",
	["TL"] = "Timor-Leste",
	["GT"] = "Guatemala",
	["HT"] = "Haiti",
	["ET"] = "Ethiopia",
	["PL"] = "Poland",
	["ML"] = "Mali",
	["NL"] = "Netherlands",
	["RU"] = "Russian Federation",
	["EE"] = "Estonia",
	["DE"] = "Germany",
	["IM"] = "Isle of Man",
	["HM"] = "Heard Island and the McDonald Islands",
	["GM"] = "Gambia",
	["LU"] = "Luxembourg",
	["FM"] = "Micronesia",
	["DM"] = "Dominica",
	["CM"] = "Cameroon",
	["BM"] = "Bermuda",
	["AM"] = "Armenia",
	["JE"] = "Jersey",
	["IE"] = "Ireland",
	["YT"] = "Mayotte",
	["GE"] = "Georgia",
	["VE"] = "Venezuela",
	["AU"] = "Australia",
	["ZM"] = "Zambia",
	["SE"] = "Sweden",
	["RE"] = "Reunion",
	["MV"] = "Maldives",
	["PE"] = "Peru",
	["UM"] = "United States Minor Outlying Islands",
	["TM"] = "Turkmenistan",
	["SM"] = "San Marino",
	["HU"] = "Hungary",
	["GU"] = "Guam",
	["PM"] = "Saint Pierre and Miquelon",
	["OM"] = "Oman",
	["LR"] = "Liberia",
	["MM"] = "Myanmar",
	["FJ"] = "Fiji",
	["MR"] = "Mauritania",
	["BB"] = "Barbados",
	["UZ"] = "Uzbekistan",
	["PR"] = "Puerto Rico",
	["VA"] = "Holy See",
	["KE"] = "Kenya",
	["GB"] = "United Kingdom",
	["TR"] = "Türkiye (Turkey)",
	["KZ"] = "Kazakhstan",
	["AD"] = "Andorra",
	["MZ"] = "Mozambique",
	["BJ"] = "Benin",
	["JM"] = "Jamaica",
	["DJ"] = "Djibouti",
	["GN"] = "Guinea",
	["BZ"] = "Belize",
	["CZ"] = "Czech Republic",
	["DZ"] = "Algeria",
	["SB"] = "Solomon Islands",
	["HN"] = "Honduras",
	["AR"] = "Argentina",
	["BR"] = "Brazil",
	["CR"] = "Costa Rica",
	["KM"] = "Comoros",
	["ER"] = "Eritrea",
	["FR"] = "France",
	["GR"] = "Greece",
	["HR"] = "Croatia",
	["SJ"] = "Svalbard and Jan Mayen",
	["TJ"] = "Tajikistan",
	["AZ"] = "Azerbaijan"
}

cheat.utility = utility
end

---# src\modules\cheat\rage_helper.lua
do
local rage_helper = {}


--[[

local vischeck_params = ...
cheat.is_position_visible = LPH_NO_VIRTUALIZE(function(origin, position, target, target_part)
    local castresults = _Raycast(workspace, origin, position, vischeck_params)
    return not castresults or castresults.Instance and _IsDescendantOf(castresults.Instance, target)
end)
]]

do
    local golden_ratio = (1 + math.sqrt(5)) / 2
    local angle_increment = math.pi * 2 * golden_ratio

    rage_helper.generate_vectors = LPH_NO_VIRTUALIZE(function(vectors, amount)
        table.clear(vectors)

        table.insert(vectors, vector_zero)

        for i = 0, amount - 1 do
            local t = i / amount
            local inclination = math.acos(1 - 2 * t)
            local azimuth = angle_increment * i

            local x = math.sin(inclination) * math.cos(azimuth)
            local y = math.sin(inclination) * math.sin(azimuth)
            local z = math.cos(inclination)

            table.insert(vectors, vector_create(x, y, z))
        end
    end)
end


rage_helper.get_manipulation_pos = LPH_NO_VIRTUALIZE(function(origin, position, target, target_part, origin_vectors)

    local is_position_visible = cheat.is_position_visible
    for _, vector in origin_vectors do
        local modified = origin + vector
        if is_position_visible(modified, position, target, target_part) then
            return modified
        end
    end

    return
end)

rage_helper.get_simulation_pos = LPH_NO_VIRTUALIZE(function(origin, position, target, target_part, hit_vectors)
    local is_position_visible = cheat.is_position_visible

    for _, vector in hit_vectors do
        local modified = position + vector
        if is_position_visible(origin, modified, target, target_part) then
            return modified
        end
    end

    return
end)

rage_helper.search_position = LPH_NO_VIRTUALIZE(function(origin, position, target, target_part, origin_vectors, hit_vectors)
    local vectors, is_position_visible = rage_helper.vectors, cheat.is_position_visible

    for _, hit_vector in hit_vectors do
        local modified_hit = position + hit_vector
        for _, origin_vector in origin_vectors do
            local modified_origin = origin + origin_vector
            if is_position_visible(modified_origin, modified_hit, target, target_part) then
                return modified_origin, modified_hit
            end
        end
    end

    return
end)

cheat.rage_helper = rage_helper
end

---# src\modules\cheat\world_builder.lua
do
local world_builder = {}

world_builder.build_section = function(tabbox)
	local LightingTab = tabbox:AddTab('Lighting')
	local AtmosphereTab = tabbox:AddTab('Atmosphere')
	local BloomTab = tabbox:AddTab('Bloom')

	do -- Lighting
		local lighting_changer, lighting_changing = false, false
		local old_lighting = {
			Ambient = Lighting.Ambient,
			OutdoorAmbient = Lighting.OutdoorAmbient,
			Brightness = Lighting.Brightness,
			ColorShift_Bottom = Lighting.ColorShift_Bottom,
			ColorShift_Top = Lighting.ColorShift_Top,
			GlobalShadows = Lighting.GlobalShadows,
			FogColor = Lighting.FogColor,
			FogEnd = Lighting.FogEnd,
			FogStart = Lighting.FogStart,
			ClockTime = Lighting.ClockTime,
		}
		local lighting_values = {
			Ambient = Color3.fromRGB(70, 70, 70),
			OutdoorAmbient = Color3.fromRGB(70, 70, 70),
			Brightness = 3,
			ColorShift_Bottom = Color3.new(),
			ColorShift_Top = Color3.new(),
			GlobalShadows = true,
			FogColor = Color3.fromRGB(192, 192, 192),
			FogEnd = 10000,
			FogStart = 0,
			ClockTime = 14.5,
		}

		local append_changes = function()
			lighting_changing = true
			for k, v in (lighting_changer and lighting_values or old_lighting) do
				Lighting[k] = v
			end
			lighting_changing = false
		end

		LightingTab:AddToggle('world_lighting_changer', {
			Text = 'Lighting changer',
			Default = false,
			Callback = function(Value)
				lighting_changer = Value
				append_changes()
			end
		})

		LightingTab:AddLabel('Ambient'):AddColorPicker('world_lighting_ambient', {
			Default = Color3.fromRGB(70, 70, 70),
			Callback = function(Value)
				lighting_values.Ambient = Value
				append_changes()
			end
		})

		LightingTab:AddLabel('OutdoorAmbient'):AddColorPicker('world_lighting_outdoorambient', {
			Default = Color3.fromRGB(70, 70, 70),
			Callback = function(Value)
				lighting_values.OutdoorAmbient = Value
				append_changes()
			end
		})

		LightingTab:AddSlider('world_lighting_brightness', {
			Text = 'Brightness',
			Default = 1,
			Min = -5,
			Max = 15,
			Float = 0.01,
			Callback = function(Value)
				lighting_values.Brightness = Value
				append_changes()
			end
		})

		LightingTab:AddLabel('ColorShift_Bottom'):AddColorPicker('world_lighting_colorshift_bottom', {
			Default = Color3.new(),
			Callback = function(Value)
				lighting_values.ColorShift_Bottom = Value
				append_changes()
			end
		})

		LightingTab:AddLabel('ColorShift_Top'):AddColorPicker('world_lighting_colorshift_top', {
			Default = Color3.new(),
			Callback = function(Value)
				lighting_values.ColorShift_Top = Value
				append_changes()
			end
		})

		LightingTab:AddToggle('world_lighting_globalshadows', {
			Text = 'GlobalShadows',
			Default = true,
			Callback = function(Value)
				lighting_values.GlobalShadows = Value
				append_changes()
			end
		})

		LightingTab:AddLabel('FogColor'):AddColorPicker('world_lighting_fogcolor', {
			Default = Color3.fromRGB(192, 192, 192),
			Callback = function(Value)
				lighting_values.FogColor = Value
				append_changes()
			end
		})

		LightingTab:AddSlider('world_lighting_fogend', {
			Text = 'FogEnd',
			Default = 100,
			Min = 0,
			Max = 10000,
			Float = 100,
			Callback = function(Value)
				lighting_values.FogEnd = Value
				append_changes()
			end
		})

		LightingTab:AddSlider('world_lighting_fogstart', {
			Text = 'FogStart',
			Default = 0,
			Min = 0,
			Max = 10000,
			Float = 100,
			Callback = function(Value)
				lighting_values.FogStart = Value
				append_changes()
			end
		})

		LightingTab:AddSlider('world_lighting_clocktime', {
			Text = 'ClockTime',
			Default = 14.5,
			Min = 0,
			Max = 24,
			Float = 0.1,
			Callback = function(Value)
				lighting_values.ClockTime = Value
				append_changes()
			end
		})

		for _, method in {"Ambient", "OutdoorAmbient", "Brightness", "ColorShift_Bottom", "ColorShift_Top", "GlobalShadows", "FogColor", "FogEnd", "FogStart", "ClockTime"} do
			Lighting:GetPropertyChangedSignal(method):Connect(function()
				if not lighting_changing then
					old_lighting[method] = Lighting[method]
				end
				if not lighting_changer then return end
				Lighting[method] = lighting_values[method]
			end)
		end
	end

	do -- Atmosphere
		local atmosphere_changer, atmosphere_changing = false, false
		local atmosphere_values = {
			Density = 0.28,
			Offset = 1,
			Color = Color3.new(1, 1, 1),
			Decay = Color3.new(0.8, 0.8, 0.8),
			Glare = 1,
			Haze = 1
		}
		
		local atmospheres = {}

		local apply_to_atm = function(atm)
			if not _IsA(atm, "Atmosphere") or atmospheres[atm] then return end

			local old_props = {
				Density = atm.Density,
				Offset = atm.Offset,
				Color = atm.Color,
				Decay = atm.Decay,
				Glare = atm.Glare,
				Haze = atm.Haze
			}
			atmospheres[atm] = old_props

			local refresh = function()
				atmosphere_changing = true
				for k, v in (atmosphere_changer and atmosphere_values or old_props) do
					atm[k] = v
				end
				atmosphere_changing = false
			end

			for prop, _ in old_props do
				atm:GetPropertyChangedSignal(prop):Connect(function()
					if not atmosphere_changing then
						old_props[prop] = atm[prop]
					end
					if not atmosphere_changer then return end
					
					atmosphere_changing = true
					atm[prop] = atmosphere_values[prop]
					atmosphere_changing = false
				end)
			end

			refresh()
		end

		local refresh_all = function()
			for atm, old_props in atmospheres do
				atmosphere_changing = true
				for k, v in (atmosphere_changer and atmosphere_values or old_props) do
					atm[k] = v
				end
				atmosphere_changing = false
			end
		end

		for _, v in Lighting:GetChildren() do
			apply_to_atm(v)
		end

		Lighting.ChildAdded:Connect(apply_to_atm)
		Lighting.ChildRemoved:Connect(function(v)
			atmospheres[v] = nil
			if not _FindFirstChildOfClass(Lighting, "Atmosphere") then
				local atm = Instance.new("Atmosphere")
				atm.Parent = Lighting
			end
		end)

		do
			if not _FindFirstChildOfClass(Lighting, "Atmosphere") then
				local atm = Instance.new("Atmosphere")
				atm.Parent = Lighting
			end
		end

		AtmosphereTab:AddToggle('world_atmosphere_changer', {
			Text = 'Atmosphere changer',
			Default = false,
			Callback = function(Value)
				atmosphere_changer = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddSlider('world_atmosphere_density', {
			Text = 'Density',
			Default = 0.9,
			Min = 0,
			Max = 1,
			Float = 0.01,
			Callback = function(Value)
				atmosphere_values.Density = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddSlider('world_atmosphere_offset', {
			Text = 'Offset',
			Default = 1,
			Min = 0,
			Max = 1,
			Float = 0.01,
			Callback = function(Value)
				atmosphere_values.Offset = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddLabel('Color'):AddColorPicker('world_atmosphere_color', {
			Default = Color3.new(1, 1, 1),
			Callback = function(Value)
				atmosphere_values.Color = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddLabel('Decay'):AddColorPicker('world_atmosphere_decay', {
			Default = Color3.new(0.8, 0.8, 0.8),
			Callback = function(Value)
				atmosphere_values.Decay = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddSlider('world_atmosphere_glare', {
			Text = 'Glare',
			Default = 1,
			Min = 0,
			Max = 20,
			Float = 0.1,
			Callback = function(Value)
				atmosphere_values.Glare = Value
				refresh_all()
			end
		})

		AtmosphereTab:AddSlider('world_atmosphere_haze', {
			Text = 'Haze',
			Default = 1,
			Min = 0,
			Max = 20,
			Float = 0.1,
			Callback = function(Value)
				atmosphere_values.Haze = Value
				refresh_all()
			end
		})
	end

	do -- Bloom
		local bloom_changer, bloom_changing = false, false
		local bloom_values = {
			Enabled = true,
			Intensity = 1,
			Size = 56,
			Threshold = 2
		}

		local blooms = {}

		local apply_to_bloom = function(bloom)
			if not _IsA(bloom, "BloomEffect") or blooms[bloom] then return end

			local old_props = {
				Enabled = bloom.Enabled,
				Intensity = bloom.Intensity,
				Size = bloom.Size,
				Threshold = bloom.Threshold
			}
			blooms[bloom] = old_props

			local refresh = function()
				bloom_changing = true
				for k, v in (bloom_changer and bloom_values or old_props) do
					bloom[k] = v
				end
				bloom_changing = false
			end

			for prop, _ in old_props do
				bloom:GetPropertyChangedSignal(prop):Connect(function()
					if not bloom_changing then
						old_props[prop] = bloom[prop]
					end
					if not bloom_changer then return end

					bloom_changing = true
					bloom[prop] = bloom_values[prop]
					bloom_changing = false
				end)
			end

			refresh()
		end

		local refresh_all = function()
			for bloom, old_props in blooms do
				bloom_changing = true
				for k, v in (bloom_changer and bloom_values or old_props) do
					bloom[k] = v
				end
				bloom_changing = false
			end
		end

		for _, v in Lighting:GetChildren() do
			apply_to_bloom(v)
		end

		Lighting.ChildAdded:Connect(apply_to_bloom)
		Lighting.ChildRemoved:Connect(function(v)
			blooms[v] = nil
			if not _FindFirstChildOfClass(Lighting, "BloomEffect") then
				local bloom = Instance.new("BloomEffect")
				bloom.Parent = Lighting
			end
		end)

		do
			if not _FindFirstChildOfClass(Lighting, "BloomEffect") then
				local bloom = Instance.new("BloomEffect")
				bloom.Parent = Lighting
			end
		end

		BloomTab:AddToggle('world_bloom_changer', {
			Text = 'Bloom changer',
			Default = false,
			Callback = function(Value)
				bloom_changer = Value
				refresh_all()
			end
		})

		BloomTab:AddToggle('world_bloom_enabled', {
			Text = 'Enabled',
			Default = false,
			Callback = function(Value)
				bloom_values.Enabled = Value
				refresh_all()
			end
		})

		BloomTab:AddSlider('world_bloom_intensity', {
			Text = 'Intensity',
			Default = 1,
			Min = 0,
			Max = 5,
			Float = 0.01,
			Callback = function(Value)
				bloom_values.Intensity = Value
				refresh_all()
			end
		})

		BloomTab:AddSlider('world_bloom_size', {
			Text = 'Size',
			Default = 56,
			Min = 0,
			Max = 80,
			Float = 1,
			Callback = function(Value)
				bloom_values.Size = Value
				refresh_all()
			end
		})

		BloomTab:AddSlider('world_bloom_threshold', {
			Text = 'Threshold',
			Default = 2,
			Min = 0,
			Max = 10,
			Float = 0.1,
			Callback = function(Value)
				bloom_values.Threshold = Value
				refresh_all()
			end
		})
	end
end

cheat.world_builder = world_builder

end

---# src\modules\cheat\ui\library.lua
do
local InputService = cloneref(game:GetService('UserInputService'));
local TextService  = cloneref(game:GetService('TextService'));
local Players      = cloneref(game:GetService('Players'));
local RunService   = cloneref(game:GetService('RunService'))
local TweenService = cloneref(game:GetService('TweenService'));

local RenderStepped = RunService.RenderStepped;
local LocalPlayer = Players.LocalPlayer;

local ScreenGui = Instance.new('ScreenGui');
ScreenGui.Parent = game:GetService('CoreGui');
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;

local Toggles = {};
local Options = {};
local Library = {
    Registry = {};
    RegistryMap = {};

    HudRegistry = {};
    
    FontColor = Color3.fromRGB(255, 255, 255);
    MainColor = Color3.fromRGB(28, 28, 28);
    BackgroundColor = Color3.fromRGB(20, 20, 20);
    AccentColor = Color3.fromRGB(0, 85, 255);
    OutlineColor = Color3.fromRGB(50, 50, 50);
    RiskColor = Color3.fromRGB(255, 50, 50),

    Black = Color3.new(0, 0, 0);
    Font = Enum.Font.Code,

    OpenedFrames = {};
    DependencyBoxes = {};

    Signals = {};
    ScreenGui = ScreenGui;
};

local RainbowStep = 0
local Hue = 0

table.insert(Library.Signals, cheat.utility.new_connection(RenderStepped, function(Delta)
    RainbowStep = RainbowStep + Delta

    if RainbowStep >= (1 / 60) then
        RainbowStep = 0

        Hue = Hue + (1 / 400);

        if Hue > 1 then
            Hue = 0;
        end;

        Library.CurrentRainbowHue = Hue;
        Library.CurrentRainbowColor = Color3.fromHSV(Hue, 0.8, 1);
    end
end))

local function GetPlayersString()
    local PlayerList = Players:GetPlayers();

    for i = 1, #PlayerList do
        PlayerList[i] = PlayerList[i].Name;
    end;

    table.sort(PlayerList, function(str1, str2) return str1 < str2 end);

    return PlayerList;
end;

function Library:SafeCallback(f, ...)
    if (not f) then
        return;
    end;

    if not Library.NotifyOnError then
        return f(...);
    end;

    local success, event = pcall(f, ...);

    if not success then
        local _, i = event:find(":%d+: ");

        if not i then
            return Library:Notify(event);
        end;

        return Library:Notify(event:sub(i + 1), 3);
    end;
end;

function Library:AttemptSave()
    if Library.SaveManager then
        Library.SaveManager:Save();
    end;
end;

function Library:Create(Class, Properties)
    local _Instance = Class;

    if type(Class) == 'string' then
        _Instance = Instance.new(Class);
    end;

    for Property, Value in next, Properties do
        _Instance[Property] = Value;
    end;

    return _Instance;
end;

function Library:ApplyTextStroke(Inst)
    Inst.TextStrokeTransparency = 1;

    Library:Create('UIStroke', {
        Color = Color3.new(0, 0, 0);
        Thickness = 1;
        LineJoinMode = Enum.LineJoinMode.Miter;
        Parent = Inst;
    });
end;

function Library:CreateLabel(Properties, IsHud)
    local _Instance = Library:Create('TextLabel', {
        RichText = true;
        BackgroundTransparency = 1;
        Font = Library.Font;
        TextColor3 = Library.FontColor;
        TextSize = 16;
        TextStrokeTransparency = 0;
    });

    Library:ApplyTextStroke(_Instance);

    Library:AddToRegistry(_Instance, {
        TextColor3 = 'FontColor';
    }, IsHud);

    return Library:Create(_Instance, Properties);
end;

function Library:MakeDraggable(Instance, Cutoff)
    Instance.Active = true;

    cheat.utility.new_connection(Instance.InputBegan, function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 then
            local MousePosition = UserInputService:GetMouseLocation() - GuiInset

            local ObjPos = MousePosition - Instance.AbsolutePosition

            if ObjPos.Y > (Cutoff or 40) then
                return;
            end;

            while InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                MousePosition = UserInputService:GetMouseLocation() - GuiInset
                Instance.Position = UDim2.new(
                    0,
                    MousePosition.X - ObjPos.X + (Instance.Size.X.Offset * Instance.AnchorPoint.X),
                    0,
                    MousePosition.Y - ObjPos.Y + (Instance.Size.Y.Offset * Instance.AnchorPoint.Y)
                );

                RenderStepped:Wait();
            end;
        end;
    end)
end;

function Library:AddToolTip(InfoStr, HoverInstance)
    local X, Y = Library:GetTextBounds(InfoStr, Library.Font, 14);
    local Tooltip = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor,
        BorderColor3 = Library.OutlineColor,

        Size = UDim2.fromOffset(X + 5, Y + 4),
        ZIndex = 100,
        Parent = Library.ScreenGui,

        Visible = false,
    })

    local Label = Library:CreateLabel({
        Position = UDim2.fromOffset(3, 1),
        Size = UDim2.fromOffset(X, Y);
        TextSize = 14;
        Text = InfoStr,
        TextColor3 = Library.FontColor,
        TextXAlignment = Enum.TextXAlignment.Left;
        ZIndex = Tooltip.ZIndex + 1,

        Parent = Tooltip;
    });

    Library:AddToRegistry(Tooltip, {
        BackgroundColor3 = 'MainColor';
        BorderColor3 = 'OutlineColor';
    });

    Library:AddToRegistry(Label, {
        TextColor3 = 'FontColor',
    });

    local IsHovering = false

    cheat.utility.new_connection(HoverInstance.MouseEnter, function()
        if Library:MouseIsOverOpenedFrame() then
            return
        end

        IsHovering = true

        local MousePosition = UserInputService:GetMouseLocation() - GuiInset
        
        Tooltip.Position = UDim2.fromOffset(MousePosition.X + 15, MousePosition.Y + 12)
        Tooltip.Visible = true

        while IsHovering do
            RunService.Heartbeat:Wait()
            MousePosition = UserInputService:GetMouseLocation() - GuiInset
            Tooltip.Position = UDim2.fromOffset(MousePosition.X + 15, MousePosition.Y + 12)
        end
    end)

    cheat.utility.new_connection(HoverInstance.MouseLeave, function()
        IsHovering = false
        Tooltip.Visible = false
    end)
end

function Library:OnHighlight(HighlightInstance, Instance, Properties, PropertiesDefault)
    cheat.utility.new_connection(HighlightInstance.MouseEnter, function()
        local Reg = Library.RegistryMap[Instance];

        for Property, ColorIdx in next, Properties do
            Instance[Property] = Library[ColorIdx] or ColorIdx;

            if Reg and Reg.Properties[Property] then
                Reg.Properties[Property] = ColorIdx;
            end;
        end;
    end)

    cheat.utility.new_connection(HighlightInstance.MouseLeave, function()
        local Reg = Library.RegistryMap[Instance];

        for Property, ColorIdx in next, PropertiesDefault do
            Instance[Property] = Library[ColorIdx] or ColorIdx;

            if Reg and Reg.Properties[Property] then
                Reg.Properties[Property] = ColorIdx;
            end;
        end;
    end)
end;

function Library:MouseIsOverOpenedFrame()
    for Frame, _ in next, Library.OpenedFrames do
        local AbsPos, AbsSize = Frame.AbsolutePosition, Frame.AbsoluteSize;
        local MousePosition = UserInputService:GetMouseLocation() - GuiInset

        if MousePosition.X >= AbsPos.X and MousePosition.X <= AbsPos.X + AbsSize.X
            and MousePosition.Y >= AbsPos.Y and MousePosition.Y <= AbsPos.Y + AbsSize.Y then

            return true;
        end;
    end;
end;

function Library:IsMouseOverFrame(Frame)
    local AbsPos, AbsSize = Frame.AbsolutePosition, Frame.AbsoluteSize;

    local MousePosition = UserInputService:GetMouseLocation() - GuiInset
    if MousePosition.X >= AbsPos.X and MousePosition.X <= AbsPos.X + AbsSize.X
        and MousePosition.Y >= AbsPos.Y and MousePosition.Y <= AbsPos.Y + AbsSize.Y then

        return true;
    end;
end;

function Library:UpdateDependencyBoxes()
    for _, Depbox in next, Library.DependencyBoxes do
        Depbox:Update();
    end;
end;

function Library:MapValue(Value, MinA, MaxA, MinB, MaxB)
    return (1 - ((Value - MinA) / (MaxA - MinA))) * MinB + ((Value - MinA) / (MaxA - MinA)) * MaxB;
end;

function Library:GetTextBounds(Text, Font, Size, Resolution)
    local Bounds = TextService:GetTextSize(Text, Size, Font, Resolution or Vector2.new(1920, 1080))
    return Bounds.X, Bounds.Y
end;

function Library:GetDarkerColor(Color)
    local H, S, V = Color3.toHSV(Color);
    return Color3.fromHSV(H, S, V / 1.5);
end;
Library.AccentColorDark = Library:GetDarkerColor(Library.AccentColor);

function Library:AddToRegistry(Instance, Properties, IsHud)
    local Idx = #Library.Registry + 1;
    local Data = {
        Instance = Instance;
        Properties = Properties;
        Idx = Idx;
    };

    table.insert(Library.Registry, Data);
    Library.RegistryMap[Instance] = Data;

    if IsHud then
        table.insert(Library.HudRegistry, Data);
    end;
end;

function Library:RemoveFromRegistry(Instance)
    local Data = Library.RegistryMap[Instance];

    if Data then
        for Idx = #Library.Registry, 1, -1 do
            if Library.Registry[Idx] == Data then
                table.remove(Library.Registry, Idx);
            end;
        end;

        for Idx = #Library.HudRegistry, 1, -1 do
            if Library.HudRegistry[Idx] == Data then
                table.remove(Library.HudRegistry, Idx);
            end;
        end;

        Library.RegistryMap[Instance] = nil;
    end;
end;

function Library:UpdateColorsUsingRegistry()
    -- TODO: Could have an 'active' list of objects
    -- where the active list only contains Visible objects.

    -- IMPL: Could setup .Changed events on the AddToRegistry function
    -- that listens for the 'Visible' propert being changed.
    -- Visible: true => Add to active list, and call UpdateColors function
    -- Visible: false => Remove from active list.

    -- The above would be especially efficient for a rainbow menu color or live color-changing.

    for Idx, Object in next, Library.Registry do
        for Property, ColorIdx in next, Object.Properties do
            if type(ColorIdx) == 'string' then
                Object.Instance[Property] = Library[ColorIdx];
            elseif type(ColorIdx) == 'function' then
                Object.Instance[Property] = ColorIdx()
            end
        end;
    end;
end;

function Library:GiveSignal(Signal)
    -- Only used for signals not attached to library instances, as those should be cleaned up on object destruction by Roblox
    table.insert(Library.Signals, Signal)
end

function Library:Unload()
    -- Unload all of the signals
    for Idx = #Library.Signals, 1, -1 do
        local Connection = table.remove(Library.Signals, Idx)
        Connection:Disconnect()
    end

     -- Call our unload callback, maybe to undo some hooks etc
    if Library.OnUnload then
        Library.OnUnload()
    end

    ScreenGui:Destroy()
end

function Library:OnUnload(Callback)
    Library.OnUnload = Callback
end

Library:GiveSignal(ScreenGui.DescendantRemoving:Connect(function(Instance)
    if Library.RegistryMap[Instance] then
        Library:RemoveFromRegistry(Instance);
    end;
end))

local BaseAddons = {};

do
    local Funcs = {};

    function Funcs:AddColorPicker(Idx, Info)
        local ToggleLabel = self.TextLabel;
        -- local Container = self.Container;

        assert(Info.Default, 'AddColorPicker: Missing default value.');

        local ColorPicker = {
            Value = Info.Default;
            Transparency = Info.Transparency or 0;
            Type = 'ColorPicker';
            Title = type(Info.Title) == 'string' and Info.Title or 'Color picker',
            Callback = Info.Callback or function(Color) end;
        };

        function ColorPicker:SetHSVFromRGB(Color)
            local H, S, V = Color3.toHSV(Color);

            ColorPicker.Hue = H;
            ColorPicker.Sat = S;
            ColorPicker.Vib = V;
        end;

        ColorPicker:SetHSVFromRGB(ColorPicker.Value);

        local DisplayFrame = Library:Create('Frame', {
            BackgroundColor3 = ColorPicker.Value;
            BorderColor3 = Library:GetDarkerColor(ColorPicker.Value);
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(0, 28, 0, 14);
            ZIndex = 6;
            Parent = ToggleLabel;
        });

        -- Transparency image taken from https://github.com/matas3535/SplixPrivateDrawingLibrary/blob/main/Library.lua cus i'm lazy
        local CheckerFrame = Library:Create('ImageLabel', {
            BorderSizePixel = 0;
            Size = UDim2.new(0, 27, 0, 13);
            ZIndex = 5;
            Image = Images.Get("checkers");
            Visible = not not Info.Transparency;
            Parent = DisplayFrame;
        });

        -- 1/16/23
        -- Rewrote this to be placed inside the Library ScreenGui
        -- There was some issue which caused RelativeOffset to be way off
        -- Thus the color picker would never show

        local PickerFrameOuter = Library:Create('Frame', {
            Name = 'Color';
            BackgroundColor3 = Color3.new(1, 1, 1);
            BorderColor3 = Color3.new(0, 0, 0);
            Position = UDim2.fromOffset(DisplayFrame.AbsolutePosition.X, DisplayFrame.AbsolutePosition.Y + 18),
            Size = UDim2.fromOffset(230, Info.Transparency and 271 or 253);
            Visible = false;
            ZIndex = 15;
            Parent = ScreenGui,
        });

        cheat.utility.new_connection(DisplayFrame:GetPropertyChangedSignal('AbsolutePosition'), function()
            PickerFrameOuter.Position = UDim2.fromOffset(DisplayFrame.AbsolutePosition.X, DisplayFrame.AbsolutePosition.Y + 18);
        end)

        local PickerFrameInner = Library:Create('Frame', {
            BackgroundColor3 = Library.BackgroundColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 16;
            Parent = PickerFrameOuter;
        });

        local Highlight = Library:Create('Frame', {
            BackgroundColor3 = Library.AccentColor;
            BorderSizePixel = 0;
            Size = UDim2.new(1, 0, 0, 2);
            ZIndex = 17;
            Parent = PickerFrameInner;
        });

        local SatVibMapOuter = Library:Create('Frame', {
            BorderColor3 = Color3.new(0, 0, 0);
            Position = UDim2.new(0, 4, 0, 25);
            Size = UDim2.new(0, 200, 0, 200);
            ZIndex = 17;
            Parent = PickerFrameInner;
        });

        local SatVibMapInner = Library:Create('Frame', {
            BackgroundColor3 = Library.BackgroundColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 18;
            Parent = SatVibMapOuter;
        });

        local SatVibMap = Library:Create('ImageLabel', {
            BorderSizePixel = 0;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 18;
            Image = Images.Get("saturation_gradient");
            Parent = SatVibMapInner;
        });

        local CursorOuter = Library:Create('ImageLabel', {
            AnchorPoint = Vector2.new(0.5, 0.5);
            Size = UDim2.new(0, 6, 0, 6);
            BackgroundTransparency = 1;
            Image = Images.Get("dotcursor");
            ImageColor3 = Color3.new(0, 0, 0);
            ZIndex = 19;
            Parent = SatVibMap;
        });

        local CursorInner = Library:Create('ImageLabel', {
            Size = UDim2.new(0, CursorOuter.Size.X.Offset - 2, 0, CursorOuter.Size.Y.Offset - 2);
            Position = UDim2.new(0, 1, 0, 1);
            BackgroundTransparency = 1;
            Image = Images.Get("dotcursor");
            ZIndex = 20;
            Parent = CursorOuter;
        })

        local HueSelectorOuter = Library:Create('Frame', {
            BorderColor3 = Color3.new(0, 0, 0);
            Position = UDim2.new(0, 208, 0, 25);
            Size = UDim2.new(0, 15, 0, 200);
            ZIndex = 17;
            Parent = PickerFrameInner;
        });

        local HueSelectorInner = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(1, 1, 1);
            BorderSizePixel = 0;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 18;
            Parent = HueSelectorOuter;
        });

        local HueCursor = Library:Create('Frame', { 
            BackgroundColor3 = Color3.new(1, 1, 1);
            AnchorPoint = Vector2.new(0, 0.5);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(1, 0, 0, 1);
            ZIndex = 18;
            Parent = HueSelectorInner;
        });

        local HueBoxOuter = Library:Create('Frame', {
            BorderColor3 = Color3.new(0, 0, 0);
            Position = UDim2.fromOffset(4, 228),
            Size = UDim2.new(0.5, -6, 0, 20),
            ZIndex = 18,
            Parent = PickerFrameInner;
        });

        local HueBoxInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 18,
            Parent = HueBoxOuter;
        });

        Library:Create('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 212, 212))
            });
            Rotation = 90;
            Parent = HueBoxInner;
        });

        local HueBox = Library:Create('TextBox', {
            BackgroundTransparency = 1;
            Position = UDim2.new(0, 5, 0, 0);
            Size = UDim2.new(1, -5, 1, 0);
            Font = Library.Font;
            PlaceholderColor3 = Color3.fromRGB(190, 190, 190);
            PlaceholderText = 'Hex color',
            Text = '#FFFFFF',
            TextColor3 = Library.FontColor;
            TextSize = 14;
            TextStrokeTransparency = 0;
            TextXAlignment = Enum.TextXAlignment.Left;
            ZIndex = 20,
            Parent = HueBoxInner;
        });

        Library:ApplyTextStroke(HueBox);

        local RgbBoxBase = Library:Create(HueBoxOuter:Clone(), {
            Position = UDim2.new(0.5, 2, 0, 228),
            Size = UDim2.new(0.5, -6, 0, 20),
            Parent = PickerFrameInner
        });

        local RgbBox = Library:Create(RgbBoxBase.Frame:FindFirstChild('TextBox'), {
            Text = '255, 255, 255',
            PlaceholderText = 'RGB color',
            TextColor3 = Library.FontColor
        });

        local TransparencyBoxOuter, TransparencyBoxInner, TransparencyCursor;
        
        if Info.Transparency then 
            TransparencyBoxOuter = Library:Create('Frame', {
                BorderColor3 = Color3.new(0, 0, 0);
                Position = UDim2.fromOffset(4, 251);
                Size = UDim2.new(1, -8, 0, 15);
                ZIndex = 19;
                Parent = PickerFrameInner;
            });

            TransparencyBoxInner = Library:Create('Frame', {
                BackgroundColor3 = ColorPicker.Value;
                BorderColor3 = Library.OutlineColor;
                BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, 0, 1, 0);
                ZIndex = 19;
                Parent = TransparencyBoxOuter;
            });

            Library:AddToRegistry(TransparencyBoxInner, { BorderColor3 = 'OutlineColor' });

            Library:Create('ImageLabel', {
                BackgroundTransparency = 1;
                Size = UDim2.new(1, 0, 1, 0);
                Image = Images.Get("checkerslong");
                ZIndex = 20;
                Parent = TransparencyBoxInner;
            });

            TransparencyCursor = Library:Create('Frame', { 
                BackgroundColor3 = Color3.new(1, 1, 1);
                AnchorPoint = Vector2.new(0.5, 0);
                BorderColor3 = Color3.new(0, 0, 0);
                Size = UDim2.new(0, 1, 1, 0);
                ZIndex = 21;
                Parent = TransparencyBoxInner;
            });
        end;

        local DisplayLabel = Library:CreateLabel({
            Size = UDim2.new(1, 0, 0, 14);
            Position = UDim2.fromOffset(5, 5);
            TextXAlignment = Enum.TextXAlignment.Left;
            TextSize = 14;
            Text = ColorPicker.Title,--Info.Default;
            TextWrapped = false;
            ZIndex = 16;
            Parent = PickerFrameInner;
        });


        local ContextMenu = {}
        do
            ContextMenu.Options = {}
            ContextMenu.Container = Library:Create('Frame', {
                BorderColor3 = Color3.new(),
                ZIndex = 14,

                Visible = false,
                Parent = ScreenGui
            })

            ContextMenu.Inner = Library:Create('Frame', {
                BackgroundColor3 = Library.BackgroundColor;
                BorderColor3 = Library.OutlineColor;
                BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.fromScale(1, 1);
                ZIndex = 15;
                Parent = ContextMenu.Container;
            });

            Library:Create('UIListLayout', {
                Name = 'Layout',
                FillDirection = Enum.FillDirection.Vertical;
                SortOrder = Enum.SortOrder.LayoutOrder;
                Parent = ContextMenu.Inner;
            });

            Library:Create('UIPadding', {
                Name = 'Padding',
                PaddingLeft = UDim.new(0, 4),
                Parent = ContextMenu.Inner,
            });

            local function updateMenuPosition()
                ContextMenu.Container.Position = UDim2.fromOffset(
                    (DisplayFrame.AbsolutePosition.X + DisplayFrame.AbsoluteSize.X) + 4,
                    DisplayFrame.AbsolutePosition.Y + 1
                )
            end

            local function updateMenuSize()
                local menuWidth = 60
                for i, label in next, ContextMenu.Inner:GetChildren() do
                    if label:IsA('TextLabel') then
                        menuWidth = math.max(menuWidth, label.TextBounds.X)
                    end
                end

                ContextMenu.Container.Size = UDim2.fromOffset(
                    menuWidth + 8,
                    ContextMenu.Inner.Layout.AbsoluteContentSize.Y + 4
                )
            end

            cheat.utility.new_connection(DisplayFrame:GetPropertyChangedSignal('AbsolutePosition'), updateMenuPosition)
            cheat.utility.new_connection(ContextMenu.Inner.Layout:GetPropertyChangedSignal('AbsoluteContentSize'), updateMenuSize)

            task.spawn(updateMenuPosition)
            task.spawn(updateMenuSize)

            Library:AddToRegistry(ContextMenu.Inner, {
                BackgroundColor3 = 'BackgroundColor';
                BorderColor3 = 'OutlineColor';
            });

            function ContextMenu:Show()
                self.Container.Visible = true
            end

            function ContextMenu:Hide()
                self.Container.Visible = false
            end

            function ContextMenu:AddOption(Str, Callback)
                if type(Callback) ~= 'function' then
                    Callback = function() end
                end

                local Button = Library:CreateLabel({
                    Active = false;
                    Size = UDim2.new(1, 0, 0, 15);
                    TextSize = 13;
                    Text = Str;
                    ZIndex = 16;
                    Parent = self.Inner;
                    TextXAlignment = Enum.TextXAlignment.Left,
                });

                Library:OnHighlight(Button, Button, 
                    { TextColor3 = 'AccentColor' },
                    { TextColor3 = 'FontColor' }
                );

                cheat.utility.new_connection(Button.InputBegan, function(Input)
                    if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        return
                    end

                    Callback()
                end)
            end

            ContextMenu:AddOption('Copy color', function()
                Library.ColorClipboard = ColorPicker.Value
                Library:Notify('Copied color!', 2)
            end)

            ContextMenu:AddOption('Paste color', function()
                if not Library.ColorClipboard then
                    return Library:Notify('You have not copied a color!', 2)
                end
                ColorPicker:SetValueRGB(Library.ColorClipboard)
            end)


            ContextMenu:AddOption('Copy HEX', function()
                pcall(setclipboard, ColorPicker.Value:ToHex())
                Library:Notify('Copied hex code to clipboard!', 2)
            end)

            ContextMenu:AddOption('Copy RGB', function()
                pcall(setclipboard, table.concat({ math.floor(ColorPicker.Value.R * 255), math.floor(ColorPicker.Value.G * 255), math.floor(ColorPicker.Value.B * 255) }, ', '))
                Library:Notify('Copied RGB values to clipboard!', 2)
            end)

        end

        Library:AddToRegistry(PickerFrameInner, { BackgroundColor3 = 'BackgroundColor'; BorderColor3 = 'OutlineColor'; });
        Library:AddToRegistry(Highlight, { BackgroundColor3 = 'AccentColor'; });
        Library:AddToRegistry(SatVibMapInner, { BackgroundColor3 = 'BackgroundColor'; BorderColor3 = 'OutlineColor'; });

        Library:AddToRegistry(HueBoxInner, { BackgroundColor3 = 'MainColor'; BorderColor3 = 'OutlineColor'; });
        Library:AddToRegistry(RgbBoxBase.Frame, { BackgroundColor3 = 'MainColor'; BorderColor3 = 'OutlineColor'; });
        Library:AddToRegistry(RgbBox, { TextColor3 = 'FontColor', });
        Library:AddToRegistry(HueBox, { TextColor3 = 'FontColor', });

        local SequenceTable = {};

        for Hue = 0, 1, 0.1 do
            table.insert(SequenceTable, ColorSequenceKeypoint.new(Hue, Color3.fromHSV(Hue, 1, 1)));
        end;

        local HueSelectorGradient = Library:Create('UIGradient', {
            Color = ColorSequence.new(SequenceTable);
            Rotation = 90;
            Parent = HueSelectorInner;
        });

        cheat.utility.new_connection(HueBox.FocusLost, function(enter)
            if enter then
                local success, result = pcall(Color3.fromHex, HueBox.Text)
                if success and typeof(result) == 'Color3' then
                    ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = Color3.toHSV(result)
                end
            end

            ColorPicker:Display()
        end)

        cheat.utility.new_connection(RgbBox.FocusLost, function(enter)
            if enter then
                local r, g, b = RgbBox.Text:match('(%d+),%s*(%d+),%s*(%d+)')
                if r and g and b then
                    ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib = Color3.toHSV(Color3.fromRGB(r, g, b))
                end
            end

            ColorPicker:Display()
        end)

        function ColorPicker:Display()
            ColorPicker.Value = Color3.fromHSV(ColorPicker.Hue, ColorPicker.Sat, ColorPicker.Vib);
            SatVibMap.BackgroundColor3 = Color3.fromHSV(ColorPicker.Hue, 1, 1);

            Library:Create(DisplayFrame, {
                BackgroundColor3 = ColorPicker.Value;
                BackgroundTransparency = ColorPicker.Transparency;
                BorderColor3 = Library:GetDarkerColor(ColorPicker.Value);
            });

            if TransparencyBoxInner then
                TransparencyBoxInner.BackgroundColor3 = ColorPicker.Value;
                TransparencyCursor.Position = UDim2.new(1 - ColorPicker.Transparency, 0, 0, 0);
            end;

            CursorOuter.Position = UDim2.new(ColorPicker.Sat, 0, 1 - ColorPicker.Vib, 0);
            HueCursor.Position = UDim2.new(0, 0, ColorPicker.Hue, 0);

            HueBox.Text = '#' .. ColorPicker.Value:ToHex()
            RgbBox.Text = table.concat({ math.floor(ColorPicker.Value.R * 255), math.floor(ColorPicker.Value.G * 255), math.floor(ColorPicker.Value.B * 255) }, ', ')

            Library:SafeCallback(ColorPicker.Callback, ColorPicker.Value);
            Library:SafeCallback(ColorPicker.Changed, ColorPicker.Value);
        end;

        function ColorPicker:OnChanged(Func)
            ColorPicker.Changed = Func;
            Func(ColorPicker.Value)
        end;

        function ColorPicker:Show()
            for Frame, Val in next, Library.OpenedFrames do
                if Frame.Name == 'Color' then
                    Frame.Visible = false;
                    Library.OpenedFrames[Frame] = nil;
                end;
            end;

            PickerFrameOuter.Visible = true;
            Library.OpenedFrames[PickerFrameOuter] = true;
        end;

        function ColorPicker:Hide()
            PickerFrameOuter.Visible = false;
            Library.OpenedFrames[PickerFrameOuter] = nil;
        end;

        function ColorPicker:SetValue(HSV, Transparency)
            local Color = Color3.fromHSV(HSV[1], HSV[2], HSV[3]);

            ColorPicker.Transparency = Transparency or 0;
            ColorPicker:SetHSVFromRGB(Color);
            ColorPicker:Display();
        end;

        function ColorPicker:SetValueRGB(Color, Transparency)
            ColorPicker.Transparency = Transparency or 0;
            ColorPicker:SetHSVFromRGB(Color);
            ColorPicker:Display();
        end;

        cheat.utility.new_connection(SatVibMap.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                while InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                    local MousePosition = UserInputService:GetMouseLocation() - GuiInset

                    local MinX = SatVibMap.AbsolutePosition.X;
                    local MaxX = MinX + SatVibMap.AbsoluteSize.X;
                    local MouseX = math.clamp(MousePosition.X, MinX, MaxX);

                    local MinY = SatVibMap.AbsolutePosition.Y;
                    local MaxY = MinY + SatVibMap.AbsoluteSize.Y;
                    local MouseY = math.clamp(MousePosition.Y, MinY, MaxY);

                    ColorPicker.Sat = (MouseX - MinX) / (MaxX - MinX);
                    ColorPicker.Vib = 1 - ((MouseY - MinY) / (MaxY - MinY));
                    ColorPicker:Display();

                    RenderStepped:Wait();
                end;

                Library:AttemptSave();
            end;
        end);

        cheat.utility.new_connection(HueSelectorInner.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                while InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                    local MousePosition = UserInputService:GetMouseLocation() - GuiInset
                    local MinY = HueSelectorInner.AbsolutePosition.Y;
                    local MaxY = MinY + HueSelectorInner.AbsoluteSize.Y;
                    local MouseY = math.clamp(MousePosition.Y, MinY, MaxY);

                    ColorPicker.Hue = ((MouseY - MinY) / (MaxY - MinY));
                    ColorPicker:Display();

                    RenderStepped:Wait();
                end;

                Library:AttemptSave();
            end;
        end);

        cheat.utility.new_connection(DisplayFrame.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                if PickerFrameOuter.Visible then
                    ColorPicker:Hide()
                else
                    ContextMenu:Hide()
                    ColorPicker:Show()
                end;
            elseif Input.UserInputType == Enum.UserInputType.MouseButton2 and not Library:MouseIsOverOpenedFrame() then
                ContextMenu:Show()
                ColorPicker:Hide()
            end
        end);

        if TransparencyBoxInner then
            cheat.utility.new_connection(TransparencyBoxInner.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    while InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                        local MinX = TransparencyBoxInner.AbsolutePosition.X;
                        local MaxX = MinX + TransparencyBoxInner.AbsoluteSize.X;
                        local MousePosition = UserInputService:GetMouseLocation() - GuiInset
                        local MouseX = math.clamp(MousePosition.X, MinX, MaxX);

                        ColorPicker.Transparency = 1 - ((MouseX - MinX) / (MaxX - MinX));

                        ColorPicker:Display();

                        RenderStepped:Wait();
                    end;

                    Library:AttemptSave();
                end;
            end);
        end;

        Library:GiveSignal(InputService.InputBegan:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                local AbsPos, AbsSize = PickerFrameOuter.AbsolutePosition, PickerFrameOuter.AbsoluteSize;
                local MousePosition = UserInputService:GetMouseLocation() - GuiInset

                if MousePosition.X < AbsPos.X or MousePosition.X > AbsPos.X + AbsSize.X
                    or MousePosition.Y < (AbsPos.Y - 20 - 1) or MousePosition.Y > AbsPos.Y + AbsSize.Y then

                    ColorPicker:Hide();
                end;

                if not Library:IsMouseOverFrame(ContextMenu.Container) then
                    ContextMenu:Hide()
                end
            end;

            if Input.UserInputType == Enum.UserInputType.MouseButton2 and ContextMenu.Container.Visible then
                if not Library:IsMouseOverFrame(ContextMenu.Container) and not Library:IsMouseOverFrame(DisplayFrame) then
                    ContextMenu:Hide()
                end
            end
        end))

        ColorPicker:Display();
        ColorPicker.DisplayFrame = DisplayFrame

        Options[Idx] = ColorPicker;

        return self;
    end;

    function Funcs:AddKeyPicker(Idx, Info)
        local ParentObj = self;
        local ToggleLabel = self.TextLabel;
        local Container = self.Container;

        assert(Info.Default, 'AddKeyPicker: Missing default value.');

        local KeyPicker = {
            Value = Info.Default;
            Toggled = false;
            Mode = Info.Mode or 'Toggle'; -- Always, Toggle, Hold
            Type = 'KeyPicker';
            Callback = Info.Callback or function(Value) end;
            ChangedCallback = Info.ChangedCallback or function(New) end;

            SyncToggleState = Info.SyncToggleState or false;
        };

        if KeyPicker.SyncToggleState then
            Info.Modes = { 'Toggle' }
            Info.Mode = 'Toggle'
        end

        local PickOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(0, 28, 0, 15);
            ZIndex = 6;
            Parent = ToggleLabel;
        });

        local PickInner = Library:Create('Frame', {
            BackgroundColor3 = Library.BackgroundColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 7;
            Parent = PickOuter;
        });

        Library:AddToRegistry(PickInner, {
            BackgroundColor3 = 'BackgroundColor';
            BorderColor3 = 'OutlineColor';
        });

        local DisplayLabel = Library:CreateLabel({
            Size = UDim2.new(1, 0, 1, 0);
            TextSize = 13;
            Text = Info.Default;
            TextWrapped = true;
            ZIndex = 8;
            Parent = PickInner;
        });

        local ModeSelectOuter = Library:Create('Frame', {
            BorderColor3 = Color3.new(0, 0, 0);
            Position = UDim2.fromOffset(ToggleLabel.AbsolutePosition.X + ToggleLabel.AbsoluteSize.X + 4, ToggleLabel.AbsolutePosition.Y + 1);
            Size = UDim2.new(0, 60, 0, 45 + 2);
            Visible = false;
            ZIndex = 14;
            Parent = ScreenGui;
        });

        cheat.utility.new_connection(ToggleLabel:GetPropertyChangedSignal('AbsolutePosition'), function()
            ModeSelectOuter.Position = UDim2.fromOffset(ToggleLabel.AbsolutePosition.X + ToggleLabel.AbsoluteSize.X + 4, ToggleLabel.AbsolutePosition.Y + 1);
        end);

        local ModeSelectInner = Library:Create('Frame', {
            BackgroundColor3 = Library.BackgroundColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 15;
            Parent = ModeSelectOuter;
        });

        Library:AddToRegistry(ModeSelectInner, {
            BackgroundColor3 = 'BackgroundColor';
            BorderColor3 = 'OutlineColor';
        });

        Library:Create('UIListLayout', {
            FillDirection = Enum.FillDirection.Vertical;
            SortOrder = Enum.SortOrder.LayoutOrder;
            Parent = ModeSelectInner;
        });

        local ContainerLabel = Library:CreateLabel({
            TextXAlignment = Enum.TextXAlignment.Left;
            Size = UDim2.new(1, 0, 0, 18);
            TextSize = 13;
            Visible = false;
            ZIndex = 110;
            Parent = Library.KeybindContainer;
        },  true);

        local Modes = Info.Modes or { 'Always', 'Toggle', 'Hold' };
        local ModeButtons = {};

        for Idx, Mode in next, Modes do
            local ModeButton = {};

            local Label = Library:CreateLabel({
                Active = false;
                Size = UDim2.new(1, 0, 0, 15);
                TextSize = 13;
                Text = Mode;
                ZIndex = 16;
                Parent = ModeSelectInner;
            });

            function ModeButton:Select()
                for _, Button in next, ModeButtons do
                    Button:Deselect();
                end;

                KeyPicker.Mode = Mode;

                Label.TextColor3 = Library.AccentColor;
                Library.RegistryMap[Label].Properties.TextColor3 = 'AccentColor';

                ModeSelectOuter.Visible = false;
            end;

            function ModeButton:Deselect()
                KeyPicker.Mode = nil;

                Label.TextColor3 = Library.FontColor;
                Library.RegistryMap[Label].Properties.TextColor3 = 'FontColor';
            end;

            cheat.utility.new_connection(Label.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    ModeButton:Select();
                    Library:AttemptSave();
                end;
            end);

            if Mode == KeyPicker.Mode then
                ModeButton:Select();
            end;

            ModeButtons[Mode] = ModeButton;
        end;

        function KeyPicker:Update()
            if Info.NoUI then
                return;
            end;

            local State = KeyPicker:GetState();

            ContainerLabel.Text = string.format('[%s] %s (%s)', KeyPicker.Value, Info.Text, KeyPicker.Mode);

            ContainerLabel.Visible = true;
            ContainerLabel.TextColor3 = State and Library.AccentColor or Library.FontColor;

            Library.RegistryMap[ContainerLabel].Properties.TextColor3 = State and 'AccentColor' or 'FontColor';

            local YSize = 0
            local XSize = 0

            for _, Label in next, Library.KeybindContainer:GetChildren() do
                if Label:IsA('TextLabel') and Label.Visible then
                    YSize = YSize + 18;
                    if (Label.TextBounds.X > XSize) then
                        XSize = Label.TextBounds.X
                    end
                end;
            end;

            Library.KeybindFrame.Size = UDim2.new(0, math.max(XSize + 10, 210), 0, YSize + 23)
        end;

        function KeyPicker:GetState()
            if KeyPicker.Mode == 'Always' then
                return true;
            elseif KeyPicker.Mode == 'Hold' then
                if KeyPicker.Value == 'None' then
                    return false;
                end

                local Key = KeyPicker.Value;

                if Key == 'MB1' or Key == 'MB2' then
                    return Key == 'MB1' and InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                        or Key == 'MB2' and InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2);
                else
                    return InputService:IsKeyDown(Enum.KeyCode[KeyPicker.Value]);
                end;
            else
                return KeyPicker.Toggled;
            end;
        end;

        function KeyPicker:SetValue(Data)
            local Key, Mode = Data[1], Data[2];
            DisplayLabel.Text = Key;
            KeyPicker.Value = Key;
            ModeButtons[Mode]:Select();
            KeyPicker:Update();
        end;

        function KeyPicker:OnClick(Callback)
            KeyPicker.Clicked = Callback
        end

        function KeyPicker:OnChanged(Callback)
            KeyPicker.Changed = Callback
            Callback(KeyPicker.Value)
        end

        if ParentObj.Addons then
            table.insert(ParentObj.Addons, KeyPicker)
        end

        function KeyPicker:DoClick()
            if ParentObj.Type == 'Toggle' and KeyPicker.SyncToggleState then
                ParentObj:SetValue(not ParentObj.Value)
            end

            Library:SafeCallback(KeyPicker.Callback, KeyPicker.Toggled)
            Library:SafeCallback(KeyPicker.Clicked, KeyPicker.Toggled)
        end
        
        -- Helper for Hold mode to keep callbacks DRY
        function KeyPicker:DoHold(State)
            Library:SafeCallback(KeyPicker.Callback, State)
            Library:SafeCallback(KeyPicker.Clicked, State)
        end

        local Picking = false;

        cheat.utility.new_connection(PickOuter.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                Picking = true;

                DisplayLabel.Text = '';

                local Break;
                local Text = '';

                task.spawn(function()
                    while (not Break) do
                        if Text == '...' then
                            Text = '';
                        end;

                        Text = Text .. '.';
                        DisplayLabel.Text = Text;

                        wait(0.4);
                    end;
                end);

                wait(0.2);

                local Event;
                Event = cheat.utility.new_connection(InputService.InputBegan, function(Input)
                    local Key;

                    if Input.UserInputType == Enum.UserInputType.Keyboard then
                        Key = Input.KeyCode.Name;
                    elseif Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        Key = 'MB1';
                    elseif Input.UserInputType == Enum.UserInputType.MouseButton2 then
                        Key = 'MB2';
                    end;

                    Break = true;
                    Picking = false;

                    DisplayLabel.Text = Key;
                    KeyPicker.Value = Key;

                    Library:SafeCallback(KeyPicker.ChangedCallback, Input.KeyCode or Input.UserInputType)
                    Library:SafeCallback(KeyPicker.Changed, Input.KeyCode or Input.UserInputType)

                    Library:AttemptSave();

                    Event:Disconnect();
                end);
            elseif Input.UserInputType == Enum.UserInputType.MouseButton2 and not Library:MouseIsOverOpenedFrame() then
                ModeSelectOuter.Visible = true;
            end;
        end);

        Library:GiveSignal(InputService.InputBegan:Connect(function(Input)
            if (not Picking) then
                local Key = KeyPicker.Value;
                
                if KeyPicker.Mode == 'Toggle' then
                    if Key == 'MB1' or Key == 'MB2' then
                        if Key == 'MB1' and Input.UserInputType == Enum.UserInputType.MouseButton1
                        or Key == 'MB2' and Input.UserInputType == Enum.UserInputType.MouseButton2 then
                            KeyPicker.Toggled = not KeyPicker.Toggled
                            KeyPicker:DoClick()
                        end;
                    elseif Input.UserInputType == Enum.UserInputType.Keyboard then
                        if Input.KeyCode.Name == Key then
                            KeyPicker.Toggled = not KeyPicker.Toggled;
                            KeyPicker:DoClick()
                        end;
                    end;
                elseif KeyPicker.Mode == 'Hold' then
                    -- HOLD MODE: Trigger callback with TRUE on press
                    if Key == 'MB1' or Key == 'MB2' then
                        if Key == 'MB1' and Input.UserInputType == Enum.UserInputType.MouseButton1
                        or Key == 'MB2' and Input.UserInputType == Enum.UserInputType.MouseButton2 then
                            KeyPicker:DoHold(true)
                        end;
                    elseif Input.UserInputType == Enum.UserInputType.Keyboard then
                        if Input.KeyCode.Name == Key then
                            KeyPicker:DoHold(true)
                        end;
                    end;
                end;

                KeyPicker:Update();
            end;

            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                local AbsPos, AbsSize = ModeSelectOuter.AbsolutePosition, ModeSelectOuter.AbsoluteSize;
                local MousePosition = UserInputService:GetMouseLocation() - GuiInset

                if MousePosition.X < AbsPos.X or MousePosition.X > AbsPos.X + AbsSize.X
                    or MousePosition.Y < (AbsPos.Y - 20 - 1) or MousePosition.Y > AbsPos.Y + AbsSize.Y then

                    ModeSelectOuter.Visible = false;
                end;
            end;
        end))

        Library:GiveSignal(InputService.InputEnded:Connect(function(Input)
            if (not Picking) then
                if KeyPicker.Mode == 'Hold' then
                    -- HOLD MODE: Trigger callback with FALSE on release
                    local Key = KeyPicker.Value;
                    
                    if Key == 'MB1' or Key == 'MB2' then
                        if Key == 'MB1' and Input.UserInputType == Enum.UserInputType.MouseButton1
                        or Key == 'MB2' and Input.UserInputType == Enum.UserInputType.MouseButton2 then
                            KeyPicker:DoHold(false)
                        end;
                    elseif Input.UserInputType == Enum.UserInputType.Keyboard then
                        if Input.KeyCode.Name == Key then
                            KeyPicker:DoHold(false)
                        end;
                    end;
                end;
                
                KeyPicker:Update();
            end;
        end))

        KeyPicker:Update();

        Options[Idx] = KeyPicker;

        return self;
    end;

    BaseAddons.__index = Funcs;
    BaseAddons.__namecall = function(Table, Key, ...)
        return Funcs[Key](...);
    end;
end;

local BaseGroupbox = {};

do
    local Funcs = {};

    function Funcs:AddBlank(Size)
        local Groupbox = self;
        local Container = Groupbox.Container;

        Library:Create('Frame', {
            BackgroundTransparency = 1;
            Size = UDim2.new(1, 0, 0, Size);
            ZIndex = 1;
            Parent = Container;
        });
    end;

    function Funcs:AddLabel(Text, DoesWrap)
        local Label = {};

        local Groupbox = self;
        local Container = Groupbox.Container;

        local TextLabel = Library:CreateLabel({
            Size = UDim2.new(1, -4, 0, 15);
            TextSize = 14;
            Text = Text;
            TextWrapped = DoesWrap or false,
            TextXAlignment = Enum.TextXAlignment.Left;
            ZIndex = 5;
            Parent = Container;
        });

        if DoesWrap then
            local Y = select(2, Library:GetTextBounds(Text, Library.Font, 14, Vector2.new(TextLabel.AbsoluteSize.X, math.huge)))
            TextLabel.Size = UDim2.new(1, -4, 0, Y)
        else
            Library:Create('UIListLayout', {
                Padding = UDim.new(0, 4);
                FillDirection = Enum.FillDirection.Horizontal;
                HorizontalAlignment = Enum.HorizontalAlignment.Right;
                SortOrder = Enum.SortOrder.LayoutOrder;
                Parent = TextLabel;
            });
        end

        Label.TextLabel = TextLabel;
        Label.Container = Container;

        function Label:SetText(Text)
            TextLabel.Text = Text

            if DoesWrap then
                local Y = select(2, Library:GetTextBounds(Text, Library.Font, 14, Vector2.new(TextLabel.AbsoluteSize.X, math.huge)))
                TextLabel.Size = UDim2.new(1, -4, 0, Y)
            end

            Groupbox:Resize();
        end

        if (not DoesWrap) then
            setmetatable(Label, BaseAddons);
        end

        Groupbox:AddBlank(5);
        Groupbox:Resize();

        return Label;
    end;

    function Funcs:AddButton(...)
        -- TODO: Eventually redo this
        local Button = {};
        local function ProcessButtonParams(Class, Obj, ...)
            local Props = select(1, ...)
            if type(Props) == 'table' then
                Obj.Text = Props.Text
                Obj.Func = Props.Func
                Obj.DoubleClick = Props.DoubleClick
                Obj.Tooltip = Props.Tooltip
            else
                Obj.Text = select(1, ...)
                Obj.Func = select(2, ...)
            end

            assert(type(Obj.Func) == 'function', 'AddButton: `Func` callback is missing.');
        end

        ProcessButtonParams('Button', Button, ...)

        local Groupbox = self;
        local Container = Groupbox.Container;

        local function CreateBaseButton(Button)
            local Outer = Library:Create('Frame', {
                BackgroundColor3 = Color3.new(0, 0, 0);
                BorderColor3 = Color3.new(0, 0, 0);
                Size = UDim2.new(1, -4, 0, 20);
                ZIndex = 5;
            });

            local Inner = Library:Create('Frame', {
                BackgroundColor3 = Library.MainColor;
                BorderColor3 = Library.OutlineColor;
                BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, 0, 1, 0);
                ZIndex = 6;
                Parent = Outer;
            });

            local Label = Library:CreateLabel({
                Size = UDim2.new(1, 0, 1, 0);
                TextSize = 14;
                Text = Button.Text;
                ZIndex = 6;
                Parent = Inner;
            });

            Library:Create('UIGradient', {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 212, 212))
                });
                Rotation = 90;
                Parent = Inner;
            });

            Library:AddToRegistry(Outer, {
                BorderColor3 = 'Black';
            });

            Library:AddToRegistry(Inner, {
                BackgroundColor3 = 'MainColor';
                BorderColor3 = 'OutlineColor';
            });

            Library:OnHighlight(Outer, Outer,
                { BorderColor3 = 'AccentColor' },
                { BorderColor3 = 'Black' }
            );

            return Outer, Inner, Label
        end

        local function InitEvents(Button)
            local function WaitForEvent(event, timeout, validator)
                local bindable = Instance.new('BindableEvent')
                local connection = event:Once(function(...)

                    if type(validator) == 'function' and validator(...) then
                        bindable:Fire(true)
                    else
                        bindable:Fire(false)
                    end
                end)
                task.delay(timeout, function()
                    connection:disconnect()
                    bindable:Fire(false)
                end)
                return bindable.Event:Wait()
            end

            local function ValidateClick(Input)
                if Library:MouseIsOverOpenedFrame() then
                    return false
                end

                if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return false
                end

                return true
            end

            cheat.utility.new_connection(Button.Outer.InputBegan, function(Input)
                if not ValidateClick(Input) then return end
                if Button.Locked then return end

                if Button.DoubleClick then
                    Library:RemoveFromRegistry(Button.Label)
                    Library:AddToRegistry(Button.Label, { TextColor3 = 'AccentColor' })

                    Button.Label.TextColor3 = Library.AccentColor
                    Button.Label.Text = 'Are you sure?'
                    Button.Locked = true

                    local clicked = WaitForEvent(Button.Outer.InputBegan, 0.5, ValidateClick)

                    Library:RemoveFromRegistry(Button.Label)
                    Library:AddToRegistry(Button.Label, { TextColor3 = 'FontColor' })

                    Button.Label.TextColor3 = Library.FontColor
                    Button.Label.Text = Button.Text
                    task.defer(rawset, Button, 'Locked', false)

                    if clicked then
                        Library:SafeCallback(Button.Func)
                    end

                    return
                end

                Library:SafeCallback(Button.Func);
            end)
        end

        Button.Outer, Button.Inner, Button.Label = CreateBaseButton(Button)
        Button.Outer.Parent = Container

        InitEvents(Button)

        function Button:AddTooltip(tooltip)
            if type(tooltip) == 'string' then
                Library:AddToolTip(tooltip, self.Outer)
            end
            return self
        end


        function Button:AddButton(...)
            local SubButton = {}

            ProcessButtonParams('SubButton', SubButton, ...)

            self.Outer.Size = UDim2.new(0.5, -2, 0, 20)

            SubButton.Outer, SubButton.Inner, SubButton.Label = CreateBaseButton(SubButton)

            SubButton.Outer.Position = UDim2.new(1, 3, 0, 0)
            SubButton.Outer.Size = UDim2.fromOffset(self.Outer.AbsoluteSize.X - 2, self.Outer.AbsoluteSize.Y)
            SubButton.Outer.Parent = self.Outer

            function SubButton:AddTooltip(tooltip)
                if type(tooltip) == 'string' then
                    Library:AddToolTip(tooltip, self.Outer)
                end
                return SubButton
            end

            if type(SubButton.Tooltip) == 'string' then
                SubButton:AddTooltip(SubButton.Tooltip)
            end

            InitEvents(SubButton)
            return SubButton
        end

        if type(Button.Tooltip) == 'string' then
            Button:AddTooltip(Button.Tooltip)
        end

        Groupbox:AddBlank(5);
        Groupbox:Resize();

        return Button;
    end;

    function Funcs:AddDivider()
        local Groupbox = self;
        local Container = self.Container

        local Divider = {
            Type = 'Divider',
        }

        Groupbox:AddBlank(2);
        local DividerOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(1, -4, 0, 5);
            ZIndex = 5;
            Parent = Container;
        });

        local DividerInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 6;
            Parent = DividerOuter;
        });

        Library:AddToRegistry(DividerOuter, {
            BorderColor3 = 'Black';
        });

        Library:AddToRegistry(DividerInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        Groupbox:AddBlank(9);
        Groupbox:Resize();
    end

    function Funcs:AddInput(Idx, Info)
        assert(Info.Text, 'AddInput: Missing `Text` string.')

        local Textbox = {
            Value = Info.Default or '';
            Numeric = Info.Numeric or false;
            Finished = Info.Finished or false;
            Type = 'Input';
            Callback = Info.Callback or function(Value) end;
        };

        local Groupbox = self;
        local Container = Groupbox.Container;

        local InputLabel = Library:CreateLabel({
            Size = UDim2.new(1, 0, 0, 15);
            TextSize = 14;
            Text = Info.Text;
            TextXAlignment = Enum.TextXAlignment.Left;
            ZIndex = 5;
            Parent = Container;
        });

        Groupbox:AddBlank(1);

        local TextBoxOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(1, -4, 0, 20);
            ZIndex = 5;
            Parent = Container;
        });

        local TextBoxInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 6;
            Parent = TextBoxOuter;
        });

        Library:AddToRegistry(TextBoxInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        Library:OnHighlight(TextBoxOuter, TextBoxOuter,
            { BorderColor3 = 'AccentColor' },
            { BorderColor3 = 'Black' }
        );

        if type(Info.Tooltip) == 'string' then
            Library:AddToolTip(Info.Tooltip, TextBoxOuter)
        end

        Library:Create('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 212, 212))
            });
            Rotation = 90;
            Parent = TextBoxInner;
        });

        local Container = Library:Create('Frame', {
            BackgroundTransparency = 1;
            ClipsDescendants = true;

            Position = UDim2.new(0, 5, 0, 0);
            Size = UDim2.new(1, -5, 1, 0);

            ZIndex = 7;
            Parent = TextBoxInner;
        })

        local Box = Library:Create('TextBox', {
            BackgroundTransparency = 1;

            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(5, 1),

            Font = Library.Font;
            PlaceholderColor3 = Color3.fromRGB(190, 190, 190);
            PlaceholderText = Info.Placeholder or '';

            Text = Info.Default or '';
            TextColor3 = Library.FontColor;
            TextSize = 14;
            TextStrokeTransparency = 0;
            TextXAlignment = Enum.TextXAlignment.Left;

            ClearTextOnFocus = false;

            ZIndex = 7;
            Parent = Container;
        });

        Library:ApplyTextStroke(Box);

        function Textbox:SetValue(Text)
            if Info.MaxLength and #Text > Info.MaxLength then
                Text = Text:sub(1, Info.MaxLength);
            end;

            if Textbox.Numeric then
                if (not tonumber(Text)) and Text:len() > 0 then
                    Text = Textbox.Value
                end
            end

            Textbox.Value = Text;
            Box.Text = Text;

            Library:SafeCallback(Textbox.Callback, Textbox.Value);
            Library:SafeCallback(Textbox.Changed, Textbox.Value);
        end;

        if Textbox.Finished then
            cheat.utility.new_connection(Box.FocusLost, function(enter)
                if not enter then return end

                Textbox:SetValue(Box.Text);
                Library:AttemptSave();
            end)
        else
            cheat.utility.new_connection(Box:GetPropertyChangedSignal('Text'), function()
                Textbox:SetValue(Box.Text);
                Library:AttemptSave();
            end);
        end

        -- https://devforum.roblox.com/t/how-to-make-textboxes-follow-current-cursor-position/1368429/6
        -- thank you nicemike40 :)

        local function Update()
            local PADDING = 2
            local reveal = Container.AbsoluteSize.X

            if not Box:IsFocused() or Box.TextBounds.X <= reveal - 2 * PADDING then
                -- we aren't focused, or we fit so be normal
                Box.Position = UDim2.new(0, PADDING, 0, 0)
            else
                -- we are focused and don't fit, so adjust position
                local cursor = Box.CursorPosition
                if cursor ~= -1 then
                    -- calculate pixel width of text from start to cursor
                    local subtext = string.sub(Box.Text, 1, cursor-1)
                    local width = TextService:GetTextSize(subtext, Box.TextSize, Box.Font, Vector2.new(math.huge, math.huge)).X

                    -- check if we're inside the box with the cursor
                    local currentCursorPos = Box.Position.X.Offset + width

                    -- adjust if necessary
                    if currentCursorPos < PADDING then
                        Box.Position = UDim2.fromOffset(PADDING-width, 0)
                    elseif currentCursorPos > reveal - PADDING - 1 then
                        Box.Position = UDim2.fromOffset(reveal-width-PADDING-1, 0)
                    end
                end
            end
        end

        task.spawn(Update)

        cheat.utility.new_connection(Box:GetPropertyChangedSignal('Text'), Update)
        cheat.utility.new_connection(Box:GetPropertyChangedSignal('CursorPosition'), Update)
        cheat.utility.new_connection(Box.FocusLost, Update)
        cheat.utility.new_connection(Box.Focused, Update)

        Library:AddToRegistry(Box, {
            TextColor3 = 'FontColor';
        });

        function Textbox:OnChanged(Func)
            Textbox.Changed = Func;
            Func(Textbox.Value);
        end;

        Groupbox:AddBlank(5);
        Groupbox:Resize();

        Options[Idx] = Textbox;

        return Textbox;
    end;

    function Funcs:AddToggle(Idx, Info)
        assert(Info.Text, 'AddInput: Missing `Text` string.')

        local Toggle = {
            Value = Info.Default or false;
            Type = 'Toggle';

            Callback = Info.Callback or function(Value) end;
            Addons = {},
            Risky = Info.Risky,
        };

        local Groupbox = self;
        local Container = Groupbox.Container;

        local ToggleOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(0, 13, 0, 13);
            ZIndex = 5;
            Parent = Container;
        });

        Library:AddToRegistry(ToggleOuter, {
            BorderColor3 = 'Black';
        });

        local ToggleInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 6;
            Parent = ToggleOuter;
        });

        Library:AddToRegistry(ToggleInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        local ToggleLabel = Library:CreateLabel({
            Size = UDim2.new(0, 216, 1, 0);
            Position = UDim2.new(1, 6, 0, 0);
            TextSize = 14;
            Text = Info.Text;
            TextXAlignment = Enum.TextXAlignment.Left;
            ZIndex = 6;
            Parent = ToggleInner;
        });

        Library:Create('UIListLayout', {
            Padding = UDim.new(0, 4);
            FillDirection = Enum.FillDirection.Horizontal;
            HorizontalAlignment = Enum.HorizontalAlignment.Right;
            SortOrder = Enum.SortOrder.LayoutOrder;
            Parent = ToggleLabel;
        });

        local ToggleRegion = Library:Create('Frame', {
            BackgroundTransparency = 1;
            Size = UDim2.new(0, 170, 1, 0);
            ZIndex = 8;
            Parent = ToggleOuter;
        });

        Library:OnHighlight(ToggleRegion, ToggleOuter,
            { BorderColor3 = 'AccentColor' },
            { BorderColor3 = 'Black' }
        );

        function Toggle:UpdateColors()
            Toggle:Display();
        end;

        if type(Info.Tooltip) == 'string' then
            Library:AddToolTip(Info.Tooltip, ToggleRegion)
        end

        function Toggle:Display()
            ToggleInner.BackgroundColor3 = Toggle.Value and Library.AccentColor or Library.MainColor;
            ToggleInner.BorderColor3 = Toggle.Value and Library.AccentColorDark or Library.OutlineColor;

            Library.RegistryMap[ToggleInner].Properties.BackgroundColor3 = Toggle.Value and 'AccentColor' or 'MainColor';
            Library.RegistryMap[ToggleInner].Properties.BorderColor3 = Toggle.Value and 'AccentColorDark' or 'OutlineColor';
        end;

        function Toggle:OnChanged(Func)
            Toggle.Changed = Func;
            Func(Toggle.Value);
        end;

        function Toggle:SetValue(Bool)
            Bool = (not not Bool);

            Toggle.Value = Bool;
            Toggle:Display();

            for _, Addon in next, Toggle.Addons do
                if Addon.Type == 'KeyPicker' and Addon.SyncToggleState then
                    Addon.Toggled = Bool
                    Addon:Update()
                end
            end

            Library:SafeCallback(Toggle.Callback, Toggle.Value);
            Library:SafeCallback(Toggle.Changed, Toggle.Value);
            Library:UpdateDependencyBoxes();
        end;

        cheat.utility.new_connection(ToggleRegion.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                Toggle:SetValue(not Toggle.Value) -- Why was it not like this from the start?
                Library:AttemptSave();
            end;
        end);

        if Toggle.Risky then
            Library:RemoveFromRegistry(ToggleLabel)
            ToggleLabel.TextColor3 = Library.RiskColor
            Library:AddToRegistry(ToggleLabel, { TextColor3 = 'RiskColor' })
        end

        Toggle:Display();
        Groupbox:AddBlank(Info.BlankSize or 5 + 2);
        Groupbox:Resize();

        Toggle.TextLabel = ToggleLabel;
        Toggle.Container = Container;
        setmetatable(Toggle, BaseAddons);

        Toggles[Idx] = Toggle;

        Library:UpdateDependencyBoxes();

        return Toggle;
    end;

    function Funcs:AddSlider(Idx, Info)
        assert(Info.Default, 'AddSlider: Missing default value.');
        assert(Info.Text, 'AddSlider: Missing slider text.');
        assert(Info.Min, 'AddSlider: Missing minimum value.');
        assert(Info.Max, 'AddSlider: Missing maximum value.');
        assert(Info.Float, 'AddSlider: Missing Float value.');

        local Slider = {
            Value = Info.Default;
            Min = Info.Min;
            Max = Info.Max;
            Float = Info.Float;
            MaxSize = 232;
            Type = 'Slider';
            Callback = Info.Callback or function(Value) end;
        };

        local Groupbox = self;
        local Container = Groupbox.Container;

        if not Info.Compact then
            Library:CreateLabel({
                Size = UDim2.new(1, 0, 0, 10);
                TextSize = 14;
                Text = Info.Text;
                TextXAlignment = Enum.TextXAlignment.Left;
                TextYAlignment = Enum.TextYAlignment.Bottom;
                ZIndex = 5;
                Parent = Container;
            });

            Groupbox:AddBlank(3);
        end

        local SliderOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(1, -4, 0, 13);
            ZIndex = 5;
            Parent = Container;
        });

        Library:AddToRegistry(SliderOuter, {
            BorderColor3 = 'Black';
        });

        local SliderInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 6;
            Parent = SliderOuter;
        });

        Library:AddToRegistry(SliderInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        local Fill = Library:Create('Frame', {
            BackgroundColor3 = Library.AccentColor;
            BorderColor3 = Library.AccentColorDark;
            Size = UDim2.new(0, 0, 1, 0);
            ZIndex = 7;
            Parent = SliderInner;
        });

        Library:AddToRegistry(Fill, {
            BackgroundColor3 = 'AccentColor';
            BorderColor3 = 'AccentColorDark';
        });

        local HideBorderRight = Library:Create('Frame', {
            BackgroundColor3 = Library.AccentColor;
            BorderSizePixel = 0;
            Position = UDim2.new(1, 0, 0, 0);
            Size = UDim2.new(0, 1, 1, 0);
            ZIndex = 8;
            Parent = Fill;
        });

        Library:AddToRegistry(HideBorderRight, {
            BackgroundColor3 = 'AccentColor';
        });

        local DisplayLabel = Library:CreateLabel({
            Size = UDim2.new(1, 0, 1, 0);
            TextSize = 14;
            Text = 'Infinite';
            ZIndex = 9;
            Parent = SliderInner;
        });

        Library:OnHighlight(SliderOuter, SliderOuter,
            { BorderColor3 = 'AccentColor' },
            { BorderColor3 = 'Black' }
        );

        if type(Info.Tooltip) == 'string' then
            Library:AddToolTip(Info.Tooltip, SliderOuter)
        end

        function Slider:UpdateColors()
            Fill.BackgroundColor3 = Library.AccentColor;
            Fill.BorderColor3 = Library.AccentColorDark;
        end;

        function Slider:Display()
            local Suffix = Info.Suffix or '';

            if Info.Compact then
                DisplayLabel.Text = Info.Text .. ': ' .. Slider.Value .. Suffix
            elseif Info.HideMax then
                DisplayLabel.Text = string.format('%s', Slider.Value .. Suffix)
            else
                DisplayLabel.Text = string.format('%s/%s', Slider.Value .. Suffix, Slider.Max .. Suffix);
            end

            local X = math.ceil(Library:MapValue(Slider.Value, Slider.Min, Slider.Max, 0, Slider.MaxSize));
            Fill.Size = UDim2.new(0, X, 1, 0);

            HideBorderRight.Visible = not (X == Slider.MaxSize or X == 0);
        end;

        function Slider:OnChanged(Func)
            Slider.Changed = Func;
            Func(Slider.Value);
        end;

        local function Round(Value)
			local Mult = 1 / (Slider.Float or 1)

            return math.floor(Value * Mult + 0.5) / Mult
        end;

        function Slider:GetValueFromXOffset(X)
            return Round(Library:MapValue(X, 0, Slider.MaxSize, Slider.Min, Slider.Max));
        end;

        function Slider:SetValue(Str)
            local Num = tonumber(Str);

            if (not Num) then
                return;
            end;

            Num = math.clamp(Num, Slider.Min, Slider.Max);

            Slider.Value = Num;
            Slider:Display();

            Library:SafeCallback(Slider.Callback, Slider.Value);
            Library:SafeCallback(Slider.Changed, Slider.Value);
        end;

        cheat.utility.new_connection(SliderInner.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                local MousePosition = UserInputService:GetMouseLocation() - GuiInset
                local mPos = MousePosition.X;
                local gPos = Fill.Size.X.Offset;
                local Diff = mPos - (Fill.AbsolutePosition.X + gPos);

                while InputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                    MousePosition = UserInputService:GetMouseLocation() - GuiInset
                    local nMPos = MousePosition.X;
                    local nX = math.clamp(gPos + (nMPos - mPos) + Diff, 0, Slider.MaxSize);

                    local nValue = Slider:GetValueFromXOffset(nX);
                    local OldValue = Slider.Value;
                    Slider.Value = nValue;

                    Slider:Display();

                    if nValue ~= OldValue then
                        Library:SafeCallback(Slider.Callback, Slider.Value);
                        Library:SafeCallback(Slider.Changed, Slider.Value);
                    end;

                    RenderStepped:Wait();
                end;

                Library:AttemptSave();
            end;
        end);

        Slider:Display();
        Groupbox:AddBlank(Info.BlankSize or 6);
        Groupbox:Resize();

        Options[Idx] = Slider;

        return Slider;
    end;

    function Funcs:AddDropdown(Idx, Info)
        if Info.SpecialType == 'Player' then
            Info.Values = GetPlayersString();
            Info.AllowNull = true;
        end;

        assert(Info.Values, 'AddDropdown: Missing dropdown value list.');
        assert(Info.AllowNull or Info.Default, 'AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional.')

        if (not Info.Text) then
            Info.Compact = true;
        end;

        local Dropdown = {
            Values = Info.Values;
            Value = Info.Multi and {};
            Multi = Info.Multi;
            Type = 'Dropdown';
            SpecialType = Info.SpecialType; -- can be 'Player'
            Callback = Info.Callback or function(Value) end;
        };

        local Groupbox = self;
        local Container = Groupbox.Container;

        local RelativeOffset = 0;

        if not Info.Compact then
            local DropdownLabel = Library:CreateLabel({
                Size = UDim2.new(1, 0, 0, 10);
                TextSize = 14;
                Text = Info.Text;
                TextXAlignment = Enum.TextXAlignment.Left;
                TextYAlignment = Enum.TextYAlignment.Bottom;
                ZIndex = 5;
                Parent = Container;
            });

            Groupbox:AddBlank(3);
        end

        for _, Element in next, Container:GetChildren() do
            if not Element:IsA('UIListLayout') then
                RelativeOffset = RelativeOffset + Element.Size.Y.Offset;
            end;
        end;

        local DropdownOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            Size = UDim2.new(1, -4, 0, 20);
            ZIndex = 5;
            Parent = Container;
        });

        Library:AddToRegistry(DropdownOuter, {
            BorderColor3 = 'Black';
        });

        local DropdownInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 6;
            Parent = DropdownOuter;
        });

        Library:AddToRegistry(DropdownInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        Library:Create('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(212, 212, 212))
            });
            Rotation = 90;
            Parent = DropdownInner;
        });

        local DropdownArrow = Library:Create('ImageLabel', {
            AnchorPoint = Vector2.new(0, 0.5);
            BackgroundTransparency = 1;
            Position = UDim2.new(1, -16, 0.5, 0);
            Size = UDim2.new(0, 12, 0, 12);
            Image = Images.Get("uidropdown");
            ZIndex = 8;
            Parent = DropdownInner;
        });

        local ItemList = Library:CreateLabel({
            Position = UDim2.new(0, 5, 0, 0);
            Size = UDim2.new(1, -5, 1, 0);
            TextSize = 14;
            Text = '--';
            TextXAlignment = Enum.TextXAlignment.Left;
            TextWrapped = true;
            ZIndex = 7;
            Parent = DropdownInner;
        });

        Library:OnHighlight(DropdownOuter, DropdownOuter,
            { BorderColor3 = 'AccentColor' },
            { BorderColor3 = 'Black' }
        );

        if type(Info.Tooltip) == 'string' then
            Library:AddToolTip(Info.Tooltip, DropdownOuter)
        end

        local MAX_DROPDOWN_ITEMS = 8;

        local ListOuter = Library:Create('Frame', {
            BackgroundColor3 = Color3.new(0, 0, 0);
            BorderColor3 = Color3.new(0, 0, 0);
            ZIndex = 20;
            Visible = false;
            Parent = ScreenGui;
        });

        local function RecalculateListPosition()
            ListOuter.Position = UDim2.fromOffset(DropdownOuter.AbsolutePosition.X, DropdownOuter.AbsolutePosition.Y + DropdownOuter.Size.Y.Offset + 1);
        end;

        local function RecalculateListSize(YSize)
            ListOuter.Size = UDim2.fromOffset(DropdownOuter.AbsoluteSize.X, YSize or (MAX_DROPDOWN_ITEMS * 20 + 2))
        end;

        RecalculateListPosition();
        RecalculateListSize();

        cheat.utility.new_connection(DropdownOuter:GetPropertyChangedSignal('AbsolutePosition'), RecalculateListPosition);

        local ListInner = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderColor3 = Library.OutlineColor;
            BorderMode = Enum.BorderMode.Inset;
            BorderSizePixel = 0;
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 21;
            Parent = ListOuter;
        });

        Library:AddToRegistry(ListInner, {
            BackgroundColor3 = 'MainColor';
            BorderColor3 = 'OutlineColor';
        });

        local Scrolling = Library:Create('ScrollingFrame', {
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            CanvasSize = UDim2.new(0, 0, 0, 0);
            Size = UDim2.new(1, 0, 1, 0);
            ZIndex = 21;
            Parent = ListInner;

            TopImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png',
            BottomImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png',

            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Library.AccentColor,
        });

        Library:AddToRegistry(Scrolling, {
            ScrollBarImageColor3 = 'AccentColor'
        })

        Library:Create('UIListLayout', {
            Padding = UDim.new(0, 0);
            FillDirection = Enum.FillDirection.Vertical;
            SortOrder = Enum.SortOrder.LayoutOrder;
            Parent = Scrolling;
        });

        function Dropdown:Display()
            local Values = Dropdown.Values;
            local Str = '';

            if Info.Multi then
                for Idx, Value in next, Values do
                    if Dropdown.Value[Value] then
                        Str = Str .. Value .. ', ';
                    end;
                end;

                Str = Str:sub(1, #Str - 2);
            else
                Str = Dropdown.Value or '';
            end;

            ItemList.Text = (Str == '' and '--' or Str);
        end;

        function Dropdown:GetActiveValues()
            if Info.Multi then
                local T = {};

                for Value, Bool in next, Dropdown.Value do
                    table.insert(T, Value);
                end;

                return T;
            else
                return Dropdown.Value and 1 or 0;
            end;
        end;

        function Dropdown:BuildDropdownList()
            local Values = Dropdown.Values;
            local Buttons = {};

            for _, Element in next, Scrolling:GetChildren() do
                if not Element:IsA('UIListLayout') then
                    Element:Destroy();
                end;
            end;

            local Count = 0;

            for Idx, Value in next, Values do
                local Table = {};

                Count = Count + 1;

                local Button = Library:Create('Frame', {
                    BackgroundColor3 = Library.MainColor;
                    BorderColor3 = Library.OutlineColor;
                    BorderMode = Enum.BorderMode.Middle;
                    Size = UDim2.new(1, -1, 0, 20);
                    ZIndex = 23;
                    Active = true,
                    Parent = Scrolling;
                });

                Library:AddToRegistry(Button, {
                    BackgroundColor3 = 'MainColor';
                    BorderColor3 = 'OutlineColor';
                });

                local ButtonLabel = Library:CreateLabel({
                    Active = false;
                    Size = UDim2.new(1, -6, 1, 0);
                    Position = UDim2.new(0, 6, 0, 0);
                    TextSize = 14;
                    Text = Value;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    ZIndex = 25;
                    Parent = Button;
                });

                Library:OnHighlight(Button, Button,
                    { BorderColor3 = 'AccentColor', ZIndex = 24 },
                    { BorderColor3 = 'OutlineColor', ZIndex = 23 }
                );

                local Selected;

                if Info.Multi then
                    Selected = Dropdown.Value[Value];
                else
                    Selected = Dropdown.Value == Value;
                end;

                function Table:UpdateButton()
                    if Info.Multi then
                        Selected = Dropdown.Value[Value];
                    else
                        Selected = Dropdown.Value == Value;
                    end;

                    ButtonLabel.TextColor3 = Selected and Library.AccentColor or Library.FontColor;
                    Library.RegistryMap[ButtonLabel].Properties.TextColor3 = Selected and 'AccentColor' or 'FontColor';
                end;

                cheat.utility.new_connection(ButtonLabel.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        local Try = not Selected;

                        if Dropdown:GetActiveValues() == 1 and (not Try) and (not Info.AllowNull) then
                        else
                            if Info.Multi then
                                Selected = Try;

                                if Selected then
                                    Dropdown.Value[Value] = true;
                                else
                                    Dropdown.Value[Value] = nil;
                                end;
                            else
                                Selected = Try;

                                if Selected then
                                    Dropdown.Value = Value;
                                else
                                    Dropdown.Value = nil;
                                end;

                                for _, OtherButton in next, Buttons do
                                    OtherButton:UpdateButton();
                                end;
                            end;

                            Table:UpdateButton();
                            Dropdown:Display();

                            Library:SafeCallback(Dropdown.Callback, Dropdown.Value);
                            Library:SafeCallback(Dropdown.Changed, Dropdown.Value);

                            Library:AttemptSave();
                        end;
                    end;
                end);

                Table:UpdateButton();
                Dropdown:Display();

                Buttons[Button] = Table;
            end;

            Scrolling.CanvasSize = UDim2.fromOffset(0, (Count * 20) + 1);

            local Y = math.clamp(Count * 20, 0, MAX_DROPDOWN_ITEMS * 20) + 1;
            RecalculateListSize(Y);
        end;

        function Dropdown:SetValues(NewValues)
            if NewValues then
                Dropdown.Values = NewValues;
            end;

            Dropdown:BuildDropdownList();
        end;

        function Dropdown:OpenDropdown()
            ListOuter.Visible = true;
            Library.OpenedFrames[ListOuter] = true;
            DropdownArrow.Rotation = 180;
        end;

        function Dropdown:CloseDropdown()
            ListOuter.Visible = false;
            Library.OpenedFrames[ListOuter] = nil;
            DropdownArrow.Rotation = 0;
        end;

        function Dropdown:OnChanged(Func)
            Dropdown.Changed = Func;
            Func(Dropdown.Value);
        end;

        function Dropdown:SetValue(Val)
            if Dropdown.Multi then
                local nTable = {};

                for Value, Bool in next, Val do
                    if table.find(Dropdown.Values, Value) then
                        nTable[Value] = true
                    end;
                end;

                Dropdown.Value = nTable;
            else
                if (not Val) then
                    Dropdown.Value = nil;
                elseif table.find(Dropdown.Values, Val) then
                    Dropdown.Value = Val;
                end;
            end;

            Dropdown:BuildDropdownList();

            Library:SafeCallback(Dropdown.Callback, Dropdown.Value);
            Library:SafeCallback(Dropdown.Changed, Dropdown.Value);
        end;

        cheat.utility.new_connection(DropdownOuter.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                if ListOuter.Visible then
                    Dropdown:CloseDropdown();
                else
                    Dropdown:OpenDropdown();
                end;
            end;
        end);

        cheat.utility.new_connection(InputService.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                local AbsPos, AbsSize = ListOuter.AbsolutePosition, ListOuter.AbsoluteSize;
                local MousePosition = UserInputService:GetMouseLocation() - GuiInset
                if MousePosition.X < AbsPos.X or MousePosition.X > AbsPos.X + AbsSize.X
                    or MousePosition.Y < (AbsPos.Y - 20 - 1) or MousePosition.Y > AbsPos.Y + AbsSize.Y then

                    Dropdown:CloseDropdown();
                end;
            end;
        end);

        Dropdown:BuildDropdownList();
        Dropdown:Display();

        local Defaults = {}

        if type(Info.Default) == 'string' then
            local Idx = table.find(Dropdown.Values, Info.Default)
            if Idx then
                table.insert(Defaults, Idx)
            end
        elseif type(Info.Default) == 'table' then
            for _, Value in next, Info.Default do
                local Idx = table.find(Dropdown.Values, Value)
                if Idx then
                    table.insert(Defaults, Idx)
                end
            end
        elseif type(Info.Default) == 'number' and Dropdown.Values[Info.Default] ~= nil then
            table.insert(Defaults, Info.Default)
        end

        if next(Defaults) then
            for i = 1, #Defaults do
                local Index = Defaults[i]
                if Info.Multi then
                    Dropdown.Value[Dropdown.Values[Index]] = true
                else
                    Dropdown.Value = Dropdown.Values[Index];
                end

                if (not Info.Multi) then break end
            end

            Dropdown:BuildDropdownList();
            Dropdown:Display();
        end

        Groupbox:AddBlank(Info.BlankSize or 5);
        Groupbox:Resize();

        Options[Idx] = Dropdown;

        return Dropdown;
    end;

    function Funcs:AddDependencyBox()
        local Depbox = {
            Dependencies = {};
        };
        
        local Groupbox = self;
        local Container = Groupbox.Container;

        local Holder = Library:Create('Frame', {
            BackgroundTransparency = 1;
            Size = UDim2.new(1, 0, 0, 0);
            Visible = false;
            Parent = Container;
        });

        local Frame = Library:Create('Frame', {
            BackgroundTransparency = 1;
            Size = UDim2.new(1, 0, 1, 0);
            Visible = true;
            Parent = Holder;
        });

        local Layout = Library:Create('UIListLayout', {
            FillDirection = Enum.FillDirection.Vertical;
            SortOrder = Enum.SortOrder.LayoutOrder;
            Parent = Frame;
        });

        function Depbox:Resize()
            Holder.Size = UDim2.new(1, 0, 0, Layout.AbsoluteContentSize.Y);
            Groupbox:Resize();
        end;

        cheat.utility.new_connection(Layout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
            Depbox:Resize();
        end);

        cheat.utility.new_connection(Holder:GetPropertyChangedSignal('Visible'), function()
            Depbox:Resize();
        end);

        function Depbox:Update()
            for _, Dependency in next, Depbox.Dependencies do
                local Elem = Dependency[1];
                local Value = Dependency[2];

                if Elem.Type == 'Toggle' and Elem.Value ~= Value then
                    Holder.Visible = false;
                    Depbox:Resize();
                    return;
                end;
            end;

            Holder.Visible = true;
            Depbox:Resize();
        end;

        function Depbox:SetupDependencies(Dependencies)
            for _, Dependency in next, Dependencies do
                assert(type(Dependency) == 'table', 'SetupDependencies: Dependency is not of type `table`.');
                assert(Dependency[1], 'SetupDependencies: Dependency is missing element argument.');
                assert(Dependency[2] ~= nil, 'SetupDependencies: Dependency is missing value argument.');
            end;

            Depbox.Dependencies = Dependencies;
            Depbox:Update();
        end;

        Depbox.Container = Frame;

        setmetatable(Depbox, BaseGroupbox);

        table.insert(Library.DependencyBoxes, Depbox);

        return Depbox;
    end;

    BaseGroupbox.__index = Funcs;
    BaseGroupbox.__namecall = function(Table, Key, ...)
        return Funcs[Key](...);
    end;
end;

-- < Create other UI elements >
do
    Library.NotificationArea = Library:Create('Frame', {
        BackgroundTransparency = 1;
        Position = UDim2.new(0, 0, 0, 40);
        Size = UDim2.new(0, 300, 0, 200);
        ZIndex = 100;
        Parent = ScreenGui;
    });

    Library:Create('UIListLayout', {
        Padding = UDim.new(0, 4);
        FillDirection = Enum.FillDirection.Vertical;
        SortOrder = Enum.SortOrder.LayoutOrder;
        Parent = Library.NotificationArea;
    });

    local WatermarkOuter = Library:Create('Frame', {
        BorderColor3 = Color3.new(0, 0, 0);
        Position = UDim2.new(0, 100, 0, -25);
        Size = UDim2.new(0, 213, 0, 20);
        ZIndex = 200;
        Visible = false;
        Parent = ScreenGui;
    });

    local WatermarkInner = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor;
        BorderColor3 = Library.AccentColor;
        BorderMode = Enum.BorderMode.Inset;
        Size = UDim2.new(1, 0, 1, 0);
        ZIndex = 201;
        Parent = WatermarkOuter;
    });

    Library:AddToRegistry(WatermarkInner, {
        BorderColor3 = 'AccentColor';
    });

    local InnerFrame = Library:Create('Frame', {
        BackgroundColor3 = Color3.new(1, 1, 1);
        BorderSizePixel = 0;
        Position = UDim2.new(0, 1, 0, 1);
        Size = UDim2.new(1, -2, 1, -2);
        ZIndex = 202;
        Parent = WatermarkInner;
    });

    local Gradient = Library:Create('UIGradient', {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Library:GetDarkerColor(Library.MainColor)),
            ColorSequenceKeypoint.new(1, Library.MainColor),
        });
        Rotation = -90;
        Parent = InnerFrame;
    });

    Library:AddToRegistry(Gradient, {
        Color = function()
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, Library:GetDarkerColor(Library.MainColor)),
                ColorSequenceKeypoint.new(1, Library.MainColor),
            });
        end
    });

    local WatermarkLabel = Library:CreateLabel({
        Position = UDim2.new(0, 5, 0, 0);
        Size = UDim2.new(1, -4, 1, 0);
        TextSize = 14;
        TextXAlignment = Enum.TextXAlignment.Left;
        ZIndex = 203;
        Parent = InnerFrame;
    });

    Library.Watermark = WatermarkOuter;
    Library.WatermarkText = WatermarkLabel;
    Library:MakeDraggable(Library.Watermark);



    local KeybindOuter = Library:Create('Frame', {
        AnchorPoint = Vector2.new(0, 0.5);
        BorderColor3 = Color3.new(0, 0, 0);
        Position = UDim2.new(0, 10, 0.5, 0);
        Size = UDim2.new(0, 210, 0, 20);
        Visible = false;
        ZIndex = 100;
        Parent = ScreenGui;
    });

    local KeybindInner = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor;
        BorderColor3 = Library.OutlineColor;
        BorderMode = Enum.BorderMode.Inset;
        Size = UDim2.new(1, 0, 1, 0);
        ZIndex = 101;
        Parent = KeybindOuter;
    });

    Library:AddToRegistry(KeybindInner, {
        BackgroundColor3 = 'MainColor';
        BorderColor3 = 'OutlineColor';
    }, true);

    local ColorFrame = Library:Create('Frame', {
        BackgroundColor3 = Library.AccentColor;
        BorderSizePixel = 0;
        Size = UDim2.new(1, 0, 0, 2);
        ZIndex = 102;
        Parent = KeybindInner;
    });

    Library:AddToRegistry(ColorFrame, {
        BackgroundColor3 = 'AccentColor';
    }, true);

    local KeybindLabel = Library:CreateLabel({
        Size = UDim2.new(1, 0, 0, 20);
        Position = UDim2.fromOffset(5, 2),
        TextXAlignment = Enum.TextXAlignment.Left,

        Text = 'Keybinds';
        ZIndex = 104;
        Parent = KeybindInner;
    });

    local KeybindContainer = Library:Create('Frame', {
        BackgroundTransparency = 1;
        Size = UDim2.new(1, 0, 1, -20);
        Position = UDim2.new(0, 0, 0, 20);
        ZIndex = 1;
        Parent = KeybindInner;
    });

    Library:Create('UIListLayout', {
        FillDirection = Enum.FillDirection.Vertical;
        SortOrder = Enum.SortOrder.LayoutOrder;
        Parent = KeybindContainer;
    });

    Library:Create('UIPadding', {
        PaddingLeft = UDim.new(0, 5),
        Parent = KeybindContainer,
    })

    Library.KeybindFrame = KeybindOuter;
    Library.KeybindContainer = KeybindContainer;
    Library:MakeDraggable(KeybindOuter);
end;

function Library:SetWatermarkVisibility(Bool)
    Library.Watermark.Visible = Bool;
end;

function Library:SetWatermark(Text)
    local X, Y = Library:GetTextBounds(Text, Library.Font, 14);
    Library.Watermark.Size = UDim2.new(0, X + 15, 0, (Y * 1.5) + 3);
    Library:SetWatermarkVisibility(true)

    Library.WatermarkText.Text = Text;
end;

function Library:Notify(Text, Time)
    local XSize, YSize = Library:GetTextBounds(Text, Library.Font, 14);

    YSize = YSize + 7

    local NotifyOuter = Library:Create('Frame', {
        BorderColor3 = Color3.new(0, 0, 0);
        Position = UDim2.new(0, 100, 0, 10);
        Size = UDim2.new(0, 0, 0, YSize);
        ClipsDescendants = true;
        ZIndex = 100;
        Parent = Library.NotificationArea;
    });

    local NotifyInner = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor;
        BorderColor3 = Library.OutlineColor;
        BorderMode = Enum.BorderMode.Inset;
        Size = UDim2.new(1, 0, 1, 0);
        ZIndex = 101;
        Parent = NotifyOuter;
    });

    Library:AddToRegistry(NotifyInner, {
        BackgroundColor3 = 'MainColor';
        BorderColor3 = 'OutlineColor';
    }, true);

    local InnerFrame = Library:Create('Frame', {
        BackgroundColor3 = Color3.new(1, 1, 1);
        BorderSizePixel = 0;
        Position = UDim2.new(0, 1, 0, 1);
        Size = UDim2.new(1, -2, 1, -2);
        ZIndex = 102;
        Parent = NotifyInner;
    });

    local Gradient = Library:Create('UIGradient', {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Library:GetDarkerColor(Library.MainColor)),
            ColorSequenceKeypoint.new(1, Library.MainColor),
        });
        Rotation = -90;
        Parent = InnerFrame;
    });

    Library:AddToRegistry(Gradient, {
        Color = function()
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, Library:GetDarkerColor(Library.MainColor)),
                ColorSequenceKeypoint.new(1, Library.MainColor),
            });
        end
    });

    local NotifyLabel = Library:CreateLabel({
        Position = UDim2.new(0, 4, 0, 0);
        Size = UDim2.new(1, -4, 1, 0);
        Text = Text;
        TextXAlignment = Enum.TextXAlignment.Left;
        TextSize = 14;
        ZIndex = 103;
        Parent = InnerFrame;
    });

    local LeftColor = Library:Create('Frame', {
        BackgroundColor3 = Library.AccentColor;
        BorderSizePixel = 0;
        Position = UDim2.new(0, -1, 0, -1);
        Size = UDim2.new(0, 3, 1, 2);
        ZIndex = 104;
        Parent = NotifyOuter;
    });

    Library:AddToRegistry(LeftColor, {
        BackgroundColor3 = 'AccentColor';
    }, true);

    pcall(NotifyOuter.TweenSize, NotifyOuter, UDim2.new(0, XSize + 8 + 4, 0, YSize), 'Out', 'Quad', 0.4, true);

    task.spawn(function()
        wait(Time or 5);

        pcall(NotifyOuter.TweenSize, NotifyOuter, UDim2.new(0, 0, 0, YSize), 'Out', 'Quad', 0.4, true);

        wait(0.4);

        NotifyOuter:Destroy();
    end);
end;

function Library:CreateWindow(...)
    local Arguments = { ... }
    local Config = { AnchorPoint = Vector2.zero }

    if type(...) == 'table' then
        Config = ...;
    else
        Config.Title = Arguments[1]
        Config.AutoShow = Arguments[2] or false;
    end

    if type(Config.Title) ~= 'string' then Config.Title = 'No title' end
    if type(Config.TabPadding) ~= 'number' then Config.TabPadding = 0 end
    if type(Config.MenuFadeTime) ~= 'number' then Config.MenuFadeTime = 0.2 end

    if typeof(Config.Position) ~= 'UDim2' then Config.Position = UDim2.fromOffset(175, 50) end
    if typeof(Config.Size) ~= 'UDim2' then Config.Size = UDim2.fromOffset(550, 600) end

    if Config.Center then
        Config.AnchorPoint = Vector2.new(0.5, 0.5)
        Config.Position = UDim2.fromScale(0.5, 0.5)
    end

    local Window = {
        Tabs = {};
    };

    local Outer = Library:Create('Frame', {
        AnchorPoint = Config.AnchorPoint,
        BackgroundColor3 = Color3.new(0, 0, 0);
        BorderSizePixel = 0;
        Position = Config.Position,
        Size = Config.Size,
        Visible = false;
        ZIndex = 1;
        Parent = ScreenGui;
    });

    Library:MakeDraggable(Outer, 25);

    local Inner = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor;
        BorderColor3 = Library.AccentColor;
        BorderMode = Enum.BorderMode.Inset;
        Position = UDim2.new(0, 1, 0, 1);
        Size = UDim2.new(1, -2, 1, -2);
        ZIndex = 1;
        Parent = Outer;
    });

    Library:AddToRegistry(Inner, {
        BackgroundColor3 = 'MainColor';
        BorderColor3 = 'AccentColor';
    });

    local WindowLabel = Library:CreateLabel({
        Position = UDim2.new(0, 7, 0, 0);
        Size = UDim2.new(0, 0, 0, 25);
        Text = Config.Title or '';
        TextXAlignment = Enum.TextXAlignment.Left;
        ZIndex = 1;
        Parent = Inner;
    });

    local MainSectionOuter = Library:Create('Frame', {
        BackgroundColor3 = Library.BackgroundColor;
        BorderColor3 = Library.OutlineColor;
        Position = UDim2.new(0, 8, 0, 25);
        Size = UDim2.new(1, -16, 1, -33);
        ZIndex = 1;
        Parent = Inner;
    });

    Library:AddToRegistry(MainSectionOuter, {
        BackgroundColor3 = 'BackgroundColor';
        BorderColor3 = 'OutlineColor';
    });

    local MainSectionInner = Library:Create('Frame', {
        BackgroundColor3 = Library.BackgroundColor;
        BorderColor3 = Color3.new(0, 0, 0);
        BorderMode = Enum.BorderMode.Inset;
        Position = UDim2.new(0, 0, 0, 0);
        Size = UDim2.new(1, 0, 1, 0);
        ZIndex = 1;
        Parent = MainSectionOuter;
    });

    Library:AddToRegistry(MainSectionInner, {
        BackgroundColor3 = 'BackgroundColor';
    });

    local TabArea = Library:Create('Frame', {
        BackgroundTransparency = 1;
        Position = UDim2.new(0, 8, 0, 8);
        Size = UDim2.new(1, -16, 0, 21);
        ZIndex = 1;
        Parent = MainSectionInner;
    });

    local TabListLayout = Library:Create('UIListLayout', {
        Padding = UDim.new(0, Config.TabPadding);
        FillDirection = Enum.FillDirection.Horizontal;
        SortOrder = Enum.SortOrder.LayoutOrder;
        Parent = TabArea;
    });

    local TabContainer = Library:Create('Frame', {
        BackgroundColor3 = Library.MainColor;
        BorderColor3 = Library.OutlineColor;
        Position = UDim2.new(0, 8, 0, 30);
        Size = UDim2.new(1, -16, 1, -38);
        ZIndex = 2;
        Parent = MainSectionInner;
    });
    

    Library:AddToRegistry(TabContainer, {
        BackgroundColor3 = 'MainColor';
        BorderColor3 = 'OutlineColor';
    });

    function Window:SetWindowTitle(Title)
        WindowLabel.Text = Title;
    end;

    function Window:AddTab(Name)
        local Tab = {
            Groupboxes = {};
            Tabboxes = {};
        };

        local TabButtonWidth = Library:GetTextBounds(Name, Library.Font, 16);

        local TabButton = Library:Create('Frame', {
            BackgroundColor3 = Library.BackgroundColor;
            BorderColor3 = Library.OutlineColor;
            Size = UDim2.new(0, TabButtonWidth + 8 + 4, 1, 0);
            ZIndex = 1;
            Parent = TabArea;
        });

        Library:AddToRegistry(TabButton, {
            BackgroundColor3 = 'BackgroundColor';
            BorderColor3 = 'OutlineColor';
        });

        local TabButtonLabel = Library:CreateLabel({
            Position = UDim2.new(0, 0, 0, 0);
            Size = UDim2.new(1, 0, 1, -1);
            Text = Name;
            ZIndex = 1;
            Parent = TabButton;
        });

        local Blocker = Library:Create('Frame', {
            BackgroundColor3 = Library.MainColor;
            BorderSizePixel = 0;
            Position = UDim2.new(0, 0, 1, 0);
            Size = UDim2.new(1, 0, 0, 1);
            BackgroundTransparency = 1;
            ZIndex = 3;
            Parent = TabButton;
        });

        Library:AddToRegistry(Blocker, {
            BackgroundColor3 = 'MainColor';
        });

        local TabFrame = Library:Create('Frame', {
            Name = 'TabFrame',
            BackgroundTransparency = 1;
            Position = UDim2.new(0, 0, 0, 0);
            Size = UDim2.new(1, 0, 1, 0);
            Visible = false;
            ZIndex = 2;
            Parent = TabContainer;
        });

        local LeftSide = Library:Create('ScrollingFrame', {
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Position = UDim2.new(0, 8 - 1, 0, 8 - 1);
            Size = UDim2.new(0.5, -12 + 2, 0, 507 + 2);
            CanvasSize = UDim2.new(0, 0, 0, 0);
            BottomImage = '';
            TopImage = '';
            ScrollBarThickness = 0;
            ZIndex = 2;
            Parent = TabFrame;
        });

        local RightSide = Library:Create('ScrollingFrame', {
            BackgroundTransparency = 1;
            BorderSizePixel = 0;
            Position = UDim2.new(0.5, 4 + 1, 0, 8 - 1);
            Size = UDim2.new(0.5, -12 + 2, 0, 507 + 2);
            CanvasSize = UDim2.new(0, 0, 0, 0);
            BottomImage = '';
            TopImage = '';
            ScrollBarThickness = 0;
            ZIndex = 2;
            Parent = TabFrame;
        });

        Library:Create('UIListLayout', {
            Padding = UDim.new(0, 8);
            FillDirection = Enum.FillDirection.Vertical;
            SortOrder = Enum.SortOrder.LayoutOrder;
            HorizontalAlignment = Enum.HorizontalAlignment.Center;
            Parent = LeftSide;
        });

        Library:Create('UIListLayout', {
            Padding = UDim.new(0, 8);
            FillDirection = Enum.FillDirection.Vertical;
            SortOrder = Enum.SortOrder.LayoutOrder;
            HorizontalAlignment = Enum.HorizontalAlignment.Center;
            Parent = RightSide;
        });

        for _, Side in next, { LeftSide, RightSide } do
            cheat.utility.new_connection(Side:WaitForChild('UIListLayout'):GetPropertyChangedSignal('AbsoluteContentSize'), function()
                Side.CanvasSize = UDim2.fromOffset(0, Side.UIListLayout.AbsoluteContentSize.Y);
            end);
        end;

        function Tab:ShowTab()
            for _, Tab in next, Window.Tabs do
                Tab:HideTab();
            end;

            Blocker.BackgroundTransparency = 0;
            TabButton.BackgroundColor3 = Library.MainColor;
            Library.RegistryMap[TabButton].Properties.BackgroundColor3 = 'MainColor';
            TabFrame.Visible = true;
        end;

        function Tab:HideTab()
            Blocker.BackgroundTransparency = 1;
            TabButton.BackgroundColor3 = Library.BackgroundColor;
            Library.RegistryMap[TabButton].Properties.BackgroundColor3 = 'BackgroundColor';
            TabFrame.Visible = false;
        end;

        function Tab:SetLayoutOrder(Position)
            TabButton.LayoutOrder = Position;
            TabListLayout:ApplyLayout();
        end;

        function Tab:AddGroupbox(Info)
            local Groupbox = {};

            local BoxOuter = Library:Create('Frame', {
                BackgroundColor3 = Library.BackgroundColor;
                BorderColor3 = Library.OutlineColor;
                BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, 0, 0, 507 + 2);
                ZIndex = 2;
                Parent = Info.Side == 1 and LeftSide or RightSide;
            });

            Library:AddToRegistry(BoxOuter, {
                BackgroundColor3 = 'BackgroundColor';
                BorderColor3 = 'OutlineColor';
            });

            local BoxInner = Library:Create('Frame', {
                BackgroundColor3 = Library.BackgroundColor;
                BorderColor3 = Color3.new(0, 0, 0);
                -- BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, -2, 1, -2);
                Position = UDim2.new(0, 1, 0, 1);
                ZIndex = 4;
                Parent = BoxOuter;
            });

            Library:AddToRegistry(BoxInner, {
                BackgroundColor3 = 'BackgroundColor';
            });

            local Highlight = Library:Create('Frame', {
                BackgroundColor3 = Library.AccentColor;
                BorderSizePixel = 0;
                Size = UDim2.new(1, 0, 0, 2);
                ZIndex = 5;
                Parent = BoxInner;
            });

            Library:AddToRegistry(Highlight, {
                BackgroundColor3 = 'AccentColor';
            });

            local GroupboxLabel = Library:CreateLabel({
                Size = UDim2.new(1, 0, 0, 18);
                Position = UDim2.new(0, 4, 0, 2);
                TextSize = 14;
                Text = Info.Name;
                TextXAlignment = Enum.TextXAlignment.Left;
                ZIndex = 5;
                Parent = BoxInner;
            });

            local Container = Library:Create('Frame', {
                BackgroundTransparency = 1;
                Position = UDim2.new(0, 4, 0, 20);
                Size = UDim2.new(1, -4, 1, -20);
                ZIndex = 1;
                Parent = BoxInner;
            });

            Library:Create('UIListLayout', {
                FillDirection = Enum.FillDirection.Vertical;
                SortOrder = Enum.SortOrder.LayoutOrder;
                Parent = Container;
            });

            function Groupbox:Resize()
                local Size = 0;

                for _, Element in next, Groupbox.Container:GetChildren() do
                    if (not Element:IsA('UIListLayout')) and Element.Visible then
                        Size = Size + Element.Size.Y.Offset;
                    end;
                end;

                BoxOuter.Size = UDim2.new(1, 0, 0, 20 + Size + 2 + 2);
            end;

            Groupbox.Container = Container;
            setmetatable(Groupbox, BaseGroupbox);

            Groupbox:AddBlank(3);
            Groupbox:Resize();

            Tab.Groupboxes[Info.Name] = Groupbox;

            return Groupbox;
        end;

        function Tab:AddLeftGroupbox(Name)
            return Tab:AddGroupbox({ Side = 1; Name = Name; });
        end;

        function Tab:AddRightGroupbox(Name)
            return Tab:AddGroupbox({ Side = 2; Name = Name; });
        end;

        function Tab:AddTabbox(Info)
            local Tabbox = {
                Tabs = {};
            };

            local BoxOuter = Library:Create('Frame', {
                BackgroundColor3 = Library.BackgroundColor;
                BorderColor3 = Library.OutlineColor;
                BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, 0, 0, 0);
                ZIndex = 2;
                Parent = Info.Side == 1 and LeftSide or RightSide;
            });

            Library:AddToRegistry(BoxOuter, {
                BackgroundColor3 = 'BackgroundColor';
                BorderColor3 = 'OutlineColor';
            });

            local BoxInner = Library:Create('Frame', {
                BackgroundColor3 = Library.BackgroundColor;
                BorderColor3 = Color3.new(0, 0, 0);
                -- BorderMode = Enum.BorderMode.Inset;
                Size = UDim2.new(1, -2, 1, -2);
                Position = UDim2.new(0, 1, 0, 1);
                ZIndex = 4;
                Parent = BoxOuter;
            });

            Library:AddToRegistry(BoxInner, {
                BackgroundColor3 = 'BackgroundColor';
            });

            local Highlight = Library:Create('Frame', {
                BackgroundColor3 = Library.AccentColor;
                BorderSizePixel = 0;
                Size = UDim2.new(1, 0, 0, 2);
                ZIndex = 10;
                Parent = BoxInner;
            });

            Library:AddToRegistry(Highlight, {
                BackgroundColor3 = 'AccentColor';
            });

            local TabboxButtons = Library:Create('Frame', {
                BackgroundTransparency = 1;
                Position = UDim2.new(0, 0, 0, 1);
                Size = UDim2.new(1, 0, 0, 18);
                ZIndex = 5;
                Parent = BoxInner;
            });

            Library:Create('UIListLayout', {
                FillDirection = Enum.FillDirection.Horizontal;
                HorizontalAlignment = Enum.HorizontalAlignment.Left;
                SortOrder = Enum.SortOrder.LayoutOrder;
                Parent = TabboxButtons;
            });

            function Tabbox:AddTab(Name)
                local Tab = {};

                local Button = Library:Create('Frame', {
                    BackgroundColor3 = Library.MainColor;
                    BorderColor3 = Color3.new(0, 0, 0);
                    Size = UDim2.new(0.5, 0, 1, 0);
                    ZIndex = 6;
                    Parent = TabboxButtons;
                });

                Library:AddToRegistry(Button, {
                    BackgroundColor3 = 'MainColor';
                });

                local ButtonLabel = Library:CreateLabel({
                    Size = UDim2.new(1, 0, 1, 0);
                    TextSize = 14;
                    Text = Name;
                    TextXAlignment = Enum.TextXAlignment.Center;
                    ZIndex = 7;
                    Parent = Button;
                });

                local Block = Library:Create('Frame', {
                    BackgroundColor3 = Library.BackgroundColor;
                    BorderSizePixel = 0;
                    Position = UDim2.new(0, 0, 1, 0);
                    Size = UDim2.new(1, 0, 0, 1);
                    Visible = false;
                    ZIndex = 9;
                    Parent = Button;
                });

                Library:AddToRegistry(Block, {
                    BackgroundColor3 = 'BackgroundColor';
                });

                local Container = Library:Create('Frame', {
                    BackgroundTransparency = 1;
                    Position = UDim2.new(0, 4, 0, 20);
                    Size = UDim2.new(1, -4, 1, -20);
                    ZIndex = 1;
                    Visible = false;
                    Parent = BoxInner;
                });

                Library:Create('UIListLayout', {
                    FillDirection = Enum.FillDirection.Vertical;
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    Parent = Container;
                });

                function Tab:Show()
                    for _, Tab in next, Tabbox.Tabs do
                        Tab:Hide();
                    end;

                    Container.Visible = true;
                    Block.Visible = true;

                    Button.BackgroundColor3 = Library.BackgroundColor;
                    Library.RegistryMap[Button].Properties.BackgroundColor3 = 'BackgroundColor';

                    Tab:Resize();
                end;

                function Tab:Hide()
                    Container.Visible = false;
                    Block.Visible = false;

                    Button.BackgroundColor3 = Library.MainColor;
                    Library.RegistryMap[Button].Properties.BackgroundColor3 = 'MainColor';
                end;

                function Tab:Resize()
                    local TabCount = 0;

                    for _, Tab in next, Tabbox.Tabs do
                        TabCount = TabCount + 1;
                    end;

                    for _, Button in next, TabboxButtons:GetChildren() do
                        if not Button:IsA('UIListLayout') then
                            Button.Size = UDim2.new(1 / TabCount, 0, 1, 0);
                        end;
                    end;

                    if (not Container.Visible) then
                        return;
                    end;

                    local Size = 0;

                    for _, Element in next, Tab.Container:GetChildren() do
                        if (not Element:IsA('UIListLayout')) and Element.Visible then
                            Size = Size + Element.Size.Y.Offset;
                        end;
                    end;

                    BoxOuter.Size = UDim2.new(1, 0, 0, 20 + Size + 2 + 2);
                end;

                cheat.utility.new_connection(Button.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 and not Library:MouseIsOverOpenedFrame() then
                        Tab:Show();
                        Tab:Resize();
                    end;
                end);

                Tab.Container = Container;
                Tabbox.Tabs[Name] = Tab;

                setmetatable(Tab, BaseGroupbox);

                Tab:AddBlank(3);
                Tab:Resize();

                -- Show first tab (number is 2 cus of the UIListLayout that also sits in that instance)
                if #TabboxButtons:GetChildren() == 2 then
                    Tab:Show();
                end;

                return Tab;
            end;

            Tab.Tabboxes[Info.Name or ''] = Tabbox;

            return Tabbox;
        end;

        function Tab:AddLeftTabbox(Name)
            return Tab:AddTabbox({ Name = Name, Side = 1; });
        end;

        function Tab:AddRightTabbox(Name)
            return Tab:AddTabbox({ Name = Name, Side = 2; });
        end;

        cheat.utility.new_connection(TabButton.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                Tab:ShowTab();
            end;
        end);

        -- This was the first tab added, so we show it by default.
        if #TabContainer:GetChildren() == 1 then
            Tab:ShowTab();
        end;

        Window.Tabs[Name] = Tab;
        return Tab;
    end;

    local ModalElement = Library:Create('TextButton', {
        BackgroundTransparency = 1;
        Size = UDim2.new(0, 0, 0, 0);
        Visible = true;
        Text = '';
        Modal = false;
        Parent = ScreenGui;
    });

    local TransparencyCache = {};
    local Toggled = false;
    local Fading = false;

    function Library:Toggle()
        if Fading then
            return;
        end;

        local FadeTime = Config.MenuFadeTime;
        Fading = true;
        Toggled = (not Toggled);
        ModalElement.Modal = Toggled;

        if Toggled then
            -- A bit scuffed, but if we're going from not toggled -> toggled we want to show the frame immediately so that the fade is visible.
            Outer.Visible = true;
        end;

        for _, Desc in next, Outer:GetDescendants() do
            local Properties = {};

            if Desc:IsA('ImageLabel') then
                table.insert(Properties, 'ImageTransparency');
                table.insert(Properties, 'BackgroundTransparency');
            elseif Desc:IsA('TextLabel') or Desc:IsA('TextBox') then
                table.insert(Properties, 'TextTransparency');
            elseif Desc:IsA('Frame') or Desc:IsA('ScrollingFrame') then
                table.insert(Properties, 'BackgroundTransparency');
            elseif Desc:IsA('UIStroke') then
                table.insert(Properties, 'Transparency');
            end;

            local Cache = TransparencyCache[Desc];

            if (not Cache) then
                Cache = {};
                TransparencyCache[Desc] = Cache;
            end;

            for _, Prop in next, Properties do
                if not Cache[Prop] then
                    Cache[Prop] = Desc[Prop];
                end;

                if Cache[Prop] == 1 then
                    continue;
                end;

                TweenService:Create(Desc, TweenInfo.new(FadeTime, Enum.EasingStyle.Linear), { [Prop] = Toggled and Cache[Prop] or 1 }):Play();
            end;
        end;

        task.wait(FadeTime);

        Outer.Visible = Toggled;

        Fading = false;
    end

    Library:GiveSignal(InputService.InputBegan:Connect(function(Input, Processed)
        if type(Library.ToggleKeybind) == 'table' and Library.ToggleKeybind.Type == 'KeyPicker' then
            if Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name == Library.ToggleKeybind.Value then
                task.spawn(Library.Toggle)
            end
        elseif Input.KeyCode == Enum.KeyCode.RightControl or (Input.KeyCode == Enum.KeyCode.RightShift and (not Processed)) then
            task.spawn(Library.Toggle)
        end
    end))

    if Config.AutoShow then task.spawn(Library.Toggle) end

    Window.Holder = Outer;

    return Window;
end;

local function OnPlayerChange()
    local PlayerList = GetPlayersString();

    for _, Value in next, Options do
        if Value.Type == 'Dropdown' and Value.SpecialType == 'Player' then
            Value:SetValues(PlayerList);
        end;
    end;
end;

cheat.utility.new_connection(Players.PlayerAdded, OnPlayerChange);
cheat.utility.new_connection(Players.PlayerRemoving, OnPlayerChange);

cheat.ui.library = Library
cheat.ui.toggles = Toggles
cheat.ui.options = Options
end

---# src\modules\cheat\ui\savemanager.lua
do
local httpService = cloneref(game:GetService('HttpService'))

local SaveManager = {} do
	SaveManager.Folder = 'villosus'
	SaveManager.Ignore = {}
	SaveManager.Parser = {
		Toggle = {
			Save = function(idx, object) 
				return { type = 'Toggle', idx = idx, value = object.Value } 
			end,
			Load = function(idx, data)
				if Toggles[idx] then 
					Toggles[idx]:SetValue(data.value)
				end
			end,
		},
		Slider = {
			Save = function(idx, object)
				return { type = 'Slider', idx = idx, value = tostring(object.Value) }
			end,
			Load = function(idx, data)
				if Options[idx] then 
					Options[idx]:SetValue(data.value)
				end
			end,
		},
		Dropdown = {
			Save = function(idx, object)
				return { type = 'Dropdown', idx = idx, value = object.Value, mutli = object.Multi }
			end,
			Load = function(idx, data)
				if Options[idx] then 
					Options[idx]:SetValue(data.value)
				end
			end,
		},
		ColorPicker = {
			Save = function(idx, object)
				return { type = 'ColorPicker', idx = idx, value = object.Value:ToHex(), transparency = object.Transparency }
			end,
			Load = function(idx, data)
				if Options[idx] then 
					Options[idx]:SetValueRGB(Color3.fromHex(data.value), data.transparency)
				end
			end,
		},
		KeyPicker = {
			Save = function(idx, object)
				return { type = 'KeyPicker', idx = idx, mode = object.Mode, key = object.Value }
			end,
			Load = function(idx, data)
				if Options[idx] then 
					Options[idx]:SetValue({ data.key, data.mode })
				end
			end,
		},

		Input = {
			Save = function(idx, object)
				return { type = 'Input', idx = idx, text = object.Value }
			end,
			Load = function(idx, data)
				if Options[idx] and type(data.text) == 'string' then
					Options[idx]:SetValue(data.text)
				end
			end,
		},
	}

	function SaveManager:SetIgnoreIndexes(list)
		for _, key in next, list do
			self.Ignore[key] = true
		end
	end

	function SaveManager:SetFolder(folder)
		self.Folder = folder;
		self:BuildFolderTree()
	end

	function SaveManager:Save(name)
		if (not name) then
			return false, 'no config file is selected'
		end

		local fullPath = self.Folder .. '/settings/' .. name .. '.json'

		local data = {
			objects = {}
		}

		for idx, toggle in next, Toggles do
			if self.Ignore[idx] then continue end

			table.insert(data.objects, self.Parser[toggle.Type].Save(idx, toggle))
		end

		for idx, option in next, Options do
			if not self.Parser[option.Type] then continue end
			if self.Ignore[idx] then continue end

			table.insert(data.objects, self.Parser[option.Type].Save(idx, option))
		end	

		local success, encoded = pcall(httpService.JSONEncode, httpService, data)
		if not success then
			return false, 'failed to encode data'
		end

		writefile(fullPath, encoded)
		return true
	end

	function SaveManager:Load(name)
		if (not name) then
			return false, 'no config file is selected'
		end
		
		local file = self.Folder .. '/settings/' .. name .. '.json'
		if not isfile(file) then return false, 'invalid file' end

		local success, decoded = pcall(httpService.JSONDecode, httpService, readfile(file))
		if not success then return false, 'decode error' end

		for _, option in next, decoded.objects do
			if self.Parser[option.type] then
				task.spawn(function() self.Parser[option.type].Load(option.idx, option) end) -- task.spawn() so the config loading wont get stuck.
			end
		end

		return true
	end

	function SaveManager:IgnoreThemeSettings()
		self:SetIgnoreIndexes({ 
			"BackgroundColor", "MainColor", "AccentColor", "OutlineColor", "FontColor", -- themes
			"ThemeManager_ThemeList", 'ThemeManager_CustomThemeList', 'ThemeManager_CustomThemeName', -- themes
		})
	end

	function SaveManager:BuildFolderTree()
		local paths = {
			self.Folder,
			self.Folder .. '/themes',
			self.Folder .. '/settings'
		}

		for i = 1, #paths do
			local str = paths[i]
			if not isfolder(str) then
				makefolder(str)
			end
		end
	end

	function SaveManager:RefreshConfigList()
		local list = listfiles(self.Folder .. '/settings')

		local out = {}
		for i = 1, #list do
			local file = list[i]
			if file:sub(-5) == '.json' then
				-- i hate this but it has to be done ...

				local pos = file:find('.json', 1, true)
				local start = pos

				local char = file:sub(pos, pos)
				while char ~= '/' and char ~= '\\' and char ~= '' do
					pos = pos - 1
					char = file:sub(pos, pos)
				end

				if char == '/' or char == '\\' then
					table.insert(out, file:sub(pos + 1, start - 1))
				end
			end
		end
		
		return out
	end

	function SaveManager:SetLibrary(library)
		self.Library = library
	end

	function SaveManager:LoadAutoloadConfig()
		if isfile(self.Folder .. '/settings/autoload.txt') then
			local name = readfile(self.Folder .. '/settings/autoload.txt')

			local success, err = self:Load(name)
			if not success then
				return self.Library:Notify('Failed to load autoload config: ' .. err)
			end

			self.Library:Notify(string.format('Auto loaded config %q', name))
		end
	end


	function SaveManager:BuildConfigSection(tab)
		assert(self.Library, 'Must set SaveManager.Library')

		local section = tab:AddRightGroupbox('Configuration')

		section:AddInput('SaveManager_ConfigName',    { Text = 'Config name' })
		section:AddDropdown('SaveManager_ConfigList', { Text = 'Config list', Values = self:RefreshConfigList(), AllowNull = true })

		section:AddDivider()

		section:AddButton('Create config', function()
			local name = Options.SaveManager_ConfigName.Value

			if name:gsub(' ', '') == '' then 
				return self.Library:Notify('Invalid config name (empty)', 2)
			end

			local success, err = self:Save(name)
			if not success then
				return self.Library:Notify('Failed to save config: ' .. err)
			end

			self.Library:Notify(string.format('Created config %q', name))

			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
			Options.SaveManager_ConfigList:SetValue(nil)
		end):AddButton('Load config', function()
			local name = Options.SaveManager_ConfigList.Value

			local success, err = self:Load(name)
			if not success then
				return self.Library:Notify('Failed to load config: ' .. err)
			end

			self.Library:Notify(string.format('Loaded config %q', name))
		end)

		section:AddButton('Overwrite config', function()
			local name = Options.SaveManager_ConfigList.Value

			local success, err = self:Save(name)
			if not success then
				return self.Library:Notify('Failed to overwrite config: ' .. err)
			end

			self.Library:Notify(string.format('Overwrote config %q', name))
		end)

		section:AddButton('Refresh list', function()
			Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())
			Options.SaveManager_ConfigList:SetValue(nil)
		end)

		section:AddButton('Set as autoload', function()
			local name = Options.SaveManager_ConfigList.Value
			writefile(self.Folder .. '/settings/autoload.txt', name)
			SaveManager.AutoloadLabel:SetText('Current autoload config: ' .. name)
			self.Library:Notify(string.format('Set %q to auto load', name))
		end)

		SaveManager.AutoloadLabel = section:AddLabel('Current autoload config: none', true)

		if isfile(self.Folder .. '/settings/autoload.txt') then
			local name = readfile(self.Folder .. '/settings/autoload.txt')
			SaveManager.AutoloadLabel:SetText('Current autoload config: ' .. name)
		end

		SaveManager:SetIgnoreIndexes({ 'SaveManager_ConfigList', 'SaveManager_ConfigName' })
	end

	function SaveManager:SetOptions(_Options, _Toggles)
		Options = _Options
		Toggles = _Toggles
	end

	SaveManager:BuildFolderTree()
end

cheat.ui.savemanager = SaveManager
end

---# src\modules\cheat\ui\thememanager.lua
do
local httpService = cloneref(game:GetService('HttpService'))
local ThemeManager = {} do
	ThemeManager.Folder = 'villosus'
	-- if not isfolder(ThemeManager.Folder) then makefolder(ThemeManager.Folder) end

	ThemeManager.Library = nil
	ThemeManager.BuiltInThemes = {
		['Default'] 		= { 1, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"1c1c1c","AccentColor":"0055ff","BackgroundColor":"141414","OutlineColor":"323232"}') },
		['BBot'] 			= { 2, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"1e1e1e","AccentColor":"7e48a3","BackgroundColor":"232323","OutlineColor":"141414"}') },
		['Fatality']		= { 3, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"1e1842","AccentColor":"c50754","BackgroundColor":"191335","OutlineColor":"3c355d"}') },
		['Jester'] 			= { 4, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"242424","AccentColor":"db4467","BackgroundColor":"1c1c1c","OutlineColor":"373737"}') },
		['Mint'] 			= { 5, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"242424","AccentColor":"3db488","BackgroundColor":"1c1c1c","OutlineColor":"373737"}') },
		['Tokyo Night'] 	= { 6, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"191925","AccentColor":"6759b3","BackgroundColor":"16161f","OutlineColor":"323232"}') },
		['Ubuntu'] 			= { 7, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"3e3e3e","AccentColor":"e2581e","BackgroundColor":"323232","OutlineColor":"191919"}') },
		['Quartz'] 			= { 8, httpService:JSONDecode('{"FontColor":"ffffff","MainColor":"232330","AccentColor":"426e87","BackgroundColor":"1d1b26","OutlineColor":"27232f"}') },
	}

	function ThemeManager:ApplyTheme(theme)
		local customThemeData = self:GetCustomTheme(theme)
		local data = customThemeData or self.BuiltInThemes[theme]

		if not data then return end

		-- custom themes are just regular dictionaries instead of an array with { index, dictionary }

		local scheme = data[2]
		for idx, col in next, customThemeData or scheme do
			self.Library[idx] = Color3.fromHex(col)
			
			if Options[idx] then
				Options[idx]:SetValueRGB(Color3.fromHex(col))
			end
		end

		self:ThemeUpdate()
	end

	function ThemeManager:ThemeUpdate()
		-- This allows us to force apply themes without loading the themes tab :)
		local options = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor" }
		for i, field in next, options do
			if Options and Options[field] then
				self.Library[field] = Options[field].Value
			end
		end

		self.Library.AccentColorDark = self.Library:GetDarkerColor(self.Library.AccentColor);
		self.Library:UpdateColorsUsingRegistry()
	end

	function ThemeManager:LoadDefault()		
		local theme = 'Default'
		local content = isfile(self.Folder .. '/themes/default.txt') and readfile(self.Folder .. '/themes/default.txt')

		local isDefault = true
		if content then
			if self.BuiltInThemes[content] then
				theme = content
			elseif self:GetCustomTheme(content) then
				theme = content
				isDefault = false;
			end
		elseif self.BuiltInThemes[self.DefaultTheme] then
		 	theme = self.DefaultTheme
		end

		if isDefault then
			Options.ThemeManager_ThemeList:SetValue(theme)
		else
			self:ApplyTheme(theme)
		end
	end

	function ThemeManager:SaveDefault(theme)
		writefile(self.Folder .. '/themes/default.txt', theme)
	end

	function ThemeManager:CreateThemeManager(groupbox)
		groupbox:AddLabel('Background color'):AddColorPicker('BackgroundColor', { Default = self.Library.BackgroundColor });
		groupbox:AddLabel('Main color')	:AddColorPicker('MainColor', { Default = self.Library.MainColor });
		groupbox:AddLabel('Accent color'):AddColorPicker('AccentColor', { Default = self.Library.AccentColor });
		groupbox:AddLabel('Outline color'):AddColorPicker('OutlineColor', { Default = self.Library.OutlineColor });
		groupbox:AddLabel('Font color')	:AddColorPicker('FontColor', { Default = self.Library.FontColor });

		local ThemesArray = {}
		for Name, Theme in next, self.BuiltInThemes do
			table.insert(ThemesArray, Name)
		end

		table.sort(ThemesArray, function(a, b) return self.BuiltInThemes[a][1] < self.BuiltInThemes[b][1] end)

		groupbox:AddDivider()
		groupbox:AddDropdown('ThemeManager_ThemeList', { Text = 'Theme list', Values = ThemesArray, Default = 1 })

		groupbox:AddButton('Set as default', function()
			self:SaveDefault(Options.ThemeManager_ThemeList.Value)
			self.Library:Notify(string.format('Set default theme to %q', Options.ThemeManager_ThemeList.Value))
		end)

		Options.ThemeManager_ThemeList:OnChanged(function()
			self:ApplyTheme(Options.ThemeManager_ThemeList.Value)
		end)

		groupbox:AddDivider()
		groupbox:AddInput('ThemeManager_CustomThemeName', { Text = 'Custom theme name' })
		groupbox:AddDropdown('ThemeManager_CustomThemeList', { Text = 'Custom themes', Values = self:ReloadCustomThemes(), AllowNull = true, Default = 1 })
		groupbox:AddDivider()
		
		groupbox:AddButton('Save theme', function() 
			self:SaveCustomTheme(Options.ThemeManager_CustomThemeName.Value)

			Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
			Options.ThemeManager_CustomThemeList:SetValue(nil)
		end):AddButton('Load theme', function() 
			self:ApplyTheme(Options.ThemeManager_CustomThemeList.Value) 
		end)

		groupbox:AddButton('Refresh list', function()
			Options.ThemeManager_CustomThemeList:SetValues(self:ReloadCustomThemes())
			Options.ThemeManager_CustomThemeList:SetValue(nil)
		end)

		groupbox:AddButton('Set as default', function()
			if Options.ThemeManager_CustomThemeList.Value ~= nil and Options.ThemeManager_CustomThemeList.Value ~= '' then
				self:SaveDefault(Options.ThemeManager_CustomThemeList.Value)
				self.Library:Notify(string.format('Set default theme to %q', Options.ThemeManager_CustomThemeList.Value))
			end
		end)

		ThemeManager:LoadDefault()

		local function UpdateTheme()
			self:ThemeUpdate()
		end

		Options.BackgroundColor:OnChanged(UpdateTheme)
		Options.MainColor:OnChanged(UpdateTheme)
		Options.AccentColor:OnChanged(UpdateTheme)
		Options.OutlineColor:OnChanged(UpdateTheme)
		Options.FontColor:OnChanged(UpdateTheme)
	end

	function ThemeManager:GetCustomTheme(file)
		local path = self.Folder .. '/themes/' .. file
		if not isfile(path) then
			return nil
		end

		local data = readfile(path)
		local success, decoded = pcall(httpService.JSONDecode, httpService, data)
		
		if not success then
			return nil
		end

		return decoded
	end

	function ThemeManager:SaveCustomTheme(file)
		if file:gsub(' ', '') == '' then
			return self.Library:Notify('Invalid file name for theme (empty)', 3)
		end

		local theme = {}
		local fields = { "FontColor", "MainColor", "AccentColor", "BackgroundColor", "OutlineColor" }

		for _, field in next, fields do
			theme[field] = Options[field].Value:ToHex()
		end

		writefile(self.Folder .. '/themes/' .. file .. '.json', httpService:JSONEncode(theme))
	end

	function ThemeManager:ReloadCustomThemes()
		local list = listfiles(self.Folder .. '/themes')

		local out = {}
		for i = 1, #list do
			local file = list[i]
			if file:sub(-5) == '.json' then
				-- i hate this but it has to be done ...

				local pos = file:find('.json', 1, true)
				local char = file:sub(pos, pos)

				while char ~= '/' and char ~= '\\' and char ~= '' do
					pos = pos - 1
					char = file:sub(pos, pos)
				end

				if char == '/' or char == '\\' then
					table.insert(out, file:sub(pos + 1))
				end
			end
		end

		return out
	end

	function ThemeManager:SetLibrary(lib)
		self.Library = lib
	end

	function ThemeManager:BuildFolderTree()
		local paths = {}

		-- build the entire tree if a path is like some-hub/phantom-forces
		-- makefolder builds the entire tree on Synapse X but not other exploits

		local parts = self.Folder:split('/')
		for idx = 1, #parts do
			paths[#paths + 1] = table.concat(parts, '/', 1, idx)
		end

		table.insert(paths, self.Folder .. '/themes')
		table.insert(paths, self.Folder .. '/settings')

		for i = 1, #paths do
			local str = paths[i]
			if not isfolder(str) then
				makefolder(str)
			end
		end
	end

	function ThemeManager:SetFolder(folder)
		self.Folder = folder
		self:BuildFolderTree()
	end

	function ThemeManager:CreateGroupBox(tab)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		return tab:AddLeftGroupbox('Themes')
	end

	function ThemeManager:ApplyToTab(tab)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		local groupbox = self:CreateGroupBox(tab)
		self:CreateThemeManager(groupbox)
	end

	function ThemeManager:ApplyToGroupbox(groupbox)
		assert(self.Library, 'Must set ThemeManager.Library first!')
		self:CreateThemeManager(groupbox)
	end

	function ThemeManager:SetOptions(_Options, _Toggles)
		Options = _Options
		Toggles = _Toggles
	end

	ThemeManager:BuildFolderTree()
end

cheat.ui.thememanager = ThemeManager
end

---# the_armory.lua
local armory = {
	entities = workspace:WaitForChild("Entities"),

	inputs_module = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("Inputs")),
	weapon_modules = require(ReplicatedStorage:WaitForChild("WeaponModulesClient")),
	weapon_stats = require(ReplicatedStorage:WaitForChild("WeaponStats")),
	firstperson_model_handler = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("FirstPersonModelHandler")),

	castprojectile_remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CastProjectileRequest"),
	verifyprojectile_remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("VerifyProjectile"),

	replicateprojectile_signal = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("ReplicateProjectileClient"),
	hitregistered_signal = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("ProjectileReplication"):WaitForChild("HitRegistered"),

	loaded_weapons = {}
}

local raycast_params = RaycastParams.new()
raycast_params.FilterType = Enum.RaycastFilterType.Exclude
raycast_params.IgnoreWater = false

cheat.is_position_visible = LPH_NO_VIRTUALIZE(function(origin, position, target, target_part)
	local ignore_list = game:GetService("CollectionService"):GetTagged("NoColProjectile")
	table.insert(ignore_list, armory.entities)
	
	raycast_params.FilterDescendantsInstances = ignore_list
	
	return not _Raycast(workspace, origin, position - origin, raycast_params)
end)

do
	local func = armory.inputs_module.BindToInput
	local input = armory.inputs_module.InputBegan
	for i, v in getupvalues(func) do
		if typeof(v) ~= "Instance" then continue end
		if v.ClassName ~= "BindableEvent" then continue end
		if v.Event ~= input then continue end
		
		armory.inputbegan = v
	end

	if not armory.inputbegan then
		return LocalPlayer:Kick("\n\n- villos.us -\n\nFatal error 0x1.")
	end
end

--[[
do
	local gc_res = utility.gc_sig_scan({

	})
	armory.gc = gc_res.gc
	armory.passed_tests = gc_res.passed_tests
end
]]

--[[
cheat.ui.library
cheat.ui.toggles
cheat.ui.options
cheat.ui.savemanager
cheat.ui.thememanager
]]

--[[
PRIMA_DiscordId
PRIMA_DiscordUser
PRIMA_SecondsLeft
PRIMA_Note
PRIMA_IsLifetime
]]

cheat.ui.window = cheat.ui.library:CreateWindow({
	Title=string.format(
		"villos%s",
		cheat.utility.rich_text(".us", Color3.fromHex("#7d996e"))
	),
	Center = true,
	AutoShow = true,
	TabPadding = 8
})

cheat.ui.tabs = {
	combat  = cheat.ui.window:AddTab("Combat"),
	visuals = cheat.ui.window:AddTab("Visuals"),
	world   = cheat.ui.window:AddTab("World"),
	misc    = cheat.ui.window:AddTab("Misc"),
	config  = cheat.ui.window:AddTab("Config"),
}
cheat.ui.box = {
	aimbot_main  = cheat.ui.tabs.combat:AddLeftTabbox(),
	aimbot_misc  = cheat.ui.tabs.combat:AddRightTabbox(),
	player_esp   = cheat.ui.tabs.visuals:AddLeftTabbox(),
	player_flags = cheat.ui.tabs.visuals:AddRightTabbox(),
	esp_settings = cheat.ui.tabs.visuals:AddRightTabbox(),
	world_main   = cheat.ui.tabs.world:AddLeftTabbox(),
	world_misc   = cheat.ui.tabs.world:AddRightTabbox(),
	movement     = cheat.ui.tabs.misc:AddLeftTabbox(),
	misc         = cheat.ui.tabs.misc:AddRightTabbox(),
	themeconfig  = cheat.ui.tabs.config:AddLeftGroupbox("theme config"),
}

---# cheat.esp_library
do
	local esp_table = {}
	local workspace = game:GetService("Workspace")
	local rservice = game:GetService("RunService")
	local plrs = game:GetService("Players")
	local lplr = plrs.LocalPlayer
	local container = cheat.utility.new_instance("ScreenGui", {
		IgnoreGuiInset = true,
		SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
	})
	container.Parent = game:GetService("CoreGui")

	if setfflag then
		esp_table.glowing = pcall(setfflag, "AdornShadingAPI", "True")
	end

	esp_table = {
		__loaded = false,
		registered_flags = {},
		settings = {
			enemy = {
				main_settings = {
					fade_time = 1,
					team_check = false,
					dead_check = false,
					dist_check = false,
					max_distance = 1000,
					skeleton_rate = 1e-10,
					gradient_spin = false,
					gradient_speed = 360, -- degrees per second, formula: tick() % 1 * speed
					holder_spin = false,
					holder_speed = 360 -- degrees per second, formula: tick() % 1 * speed
				},

				enabled = false,

				box = false,
				box_outline = false,
				health_bar = false,
				name = false,
				health_text = false,
				distance = false,
				weapon = false,
				skeleton = false,
				flags = false,
				highlight = false,
				chams = false,

				box_color = { Color3.new(1, 1, 1), Color3.new(1, 1, 1), 0 },
				box_outline_color = { Color3.new(0, 0, 0), 0 },
				box_outline_inner_color = { Color3.new(0, 0, 0), 0 },
				health_bar_color = { Color3.new(0, 1, 0), Color3.new(1, 0, 0) },
				name_color = { Color3.new(1, 1, 1), 0 },
				health_text_color = { Color3.new(1, 1, 1), 0 },
				distance_color = { Color3.new(1, 1, 1), 0 },
				weapon_color = { Color3.new(1, 1, 1), 0 },
				skeleton_color = { Color3.new(1, 1, 1), 0 },
				flags_color = { Color3.new(1, 1, 1), 0 },
				chams_color = { Color3.new(1, 1, 1), 0 },

				highlight_fill_color = { Color3.new(1, 1, 1), 0.5 },
				highlight_outline_color = { Color3.new(1, 1, 1), 0 },

				box_rotation = 0,
				chams_glow_factor = 5
			},
			crates = {
				enabled = false
			},
			item = {
				main_settings = {
					dist_check = true,
					max_distance = 100
				},

				enabled = true,

				distance = true,
				amount = true,
				durability = true,
				durability_bar = true,

				text_color = { Color3.new(1, 1, 1), 0.7 }
			},
			corpse = {
				main_settings = {
					dist_check = false,
					max_distance = 100
				},

				enabled = true,

				distance = true,

				text_color = { Color3.new(1, 1, 1), 0.5 }
			}
		}
	}

	local loaded_plrs = {}

	local VERTICES = {
		vector_create(-1, -1, -1),
		vector_create(-1, 1, -1),
		vector_create(-1, 1, 1),
		vector_create(-1, -1, 1),
		vector_create(1, -1, -1),
		vector_create(1, 1, -1),
		vector_create(1, 1, 1),
		vector_create(1, -1, 1)
	}

		local skeleton_order = {
		["LeftFoot"] = "LeftLowerLeg",
		["LeftLowerLeg"] = "LeftUpperLeg",
		["LeftUpperLeg"] = "LowerTorso",

		["RightFoot"] = "RightLowerLeg",
		["RightLowerLeg"] = "RightUpperLeg",
		["RightUpperLeg"] = "LowerTorso",

		["LeftHand"] = "LeftLowerArm",
		["LeftLowerArm"] = "LeftUpperArm",
		["LeftUpperArm"] = "UpperTorso",

		["RightHand"] = "RightLowerArm",
		["RightLowerArm"] = "RightUpperArm",
		["RightUpperArm"] = "UpperTorso",

		["LowerTorso"] = "UpperTorso",
		["UpperTorso"] = "Head"
	}
	local valid_parts = {
		["LeftFoot"] = true,
		["LeftLowerLeg"] = true,
		["LeftUpperLeg"] = true,
		["RightFoot"] = true,
		["RightLowerLeg"] = true,
		["RightUpperLeg"] = true,
		["LeftHand"] = true,
		["LeftLowerArm"] = true,
		["LeftUpperArm"] = true,
		["RightHand"] = true,
		["RightLowerArm"] = true,
		["RightUpperArm"] = true,
		["LowerTorso"] = true,
		["UpperTorso"] = true,

		["Left Leg"] = true,
		["Left Arm"] = true,
		["Right Leg"] = true,
		["Right Arm"] = true,
		["Torso"] = true,

		["Head"] = true
	}
	--[[
	local skeleton_order = {
		["leg1"] = "hip1",
		["hip1"] = "torso",

		["leg2"] = "hip2",
		["hip2"] = "torso",

		["arm1"] = "shoulder1",
		["shoulder1"] = "torso",

		["arm2"] = "shoulder2",
		["shoulder2"] = "torso",

		["torso"] = "head"
	}
	local valid_parts = {
		["leg1"] = true,
		["leg2"] = true,
		["arm1"] = true,
		["arm2"] = true,
		["shoulder1"] = true,
		["shoulder2"] = true,
		["torso"] = true,
		["head"] = true
	}
	]]

	local function isBodyPart(name)
		return valid_parts[name]
	end

	local function getBoundingBox(parts)
		local min, max
		for i, part in parts do
			local cframe, size = part[1], part[2]

			min = vector_min(min or cframe.Position, (cframe - size * 0.5).Position)
			max = vector_max(max or cframe.Position, (cframe + size * 0.5).Position)
		end

		local center = (min + max) * 0.5
		local front = vector_create(center.X, center.Y, max.Z)
		return _CFramenew(center, front), max - min
	end

	local function worldToScreen(world)
		local screen, inBounds = _WorldToViewportPoint(Camera, world)
		return _Vector2new(screen.X, screen.Y), inBounds, screen.Z
	end

	local function calculateCorners(cframe, size)
		local corners = tablecreate(#VERTICES)
		for i, vertice in VERTICES do
			corners[i] = worldToScreen((cframe + size * 0.5 * vertice).Position)
		end

		return _Vector2zeromin(Camera.ViewportSize, unpack(corners)), _Vector2zeromax(Vector2.zero, unpack(corners))
	end

	local create_obj = function(new, args, tbl)
		local obj = cheat.utility.new_instance(new, args)
		if tbl then table.insert(tbl, obj) end
		return obj
	end

	local function create_dynamic_handler(instance, properties, single_path, single_index)
		return function(bool, fade_time)
			local tween_goals = {}

			if type(properties) == "string" then
				tween_goals[properties] = bool and single_path[single_index] or 1
				if bool then
					instance[properties] = 1
				end
			elseif type(properties) == "table" then
				for prop_name, data in properties do
					local path = data[1]
					local idx = data[2]
					tween_goals[prop_name] = bool and path[idx] or 1
					if bool then
						instance[prop_name] = 1
					end
				end
			end
			
			return TweenService:Create(
				instance,
				TweenInfo.new(fade_time, Enum.EasingStyle.Linear),
				tween_goals
			)
		end
	end

	local create_esp, destroy_esp

	create_esp = function(plr_instance)
		loaded_plrs[plr_instance] = {
			obj = {},
			connections = {
				chams = {},
				highlight = {}
			},
			handlers = {},
			tweens = {}
		}

		local flags_table = {}
		local chams_table = {}

		local registered_flags = esp_table.registered_flags

		local plr = loaded_plrs[plr_instance]
		local obj = plr.obj
		local handlers = plr.handlers

		local settings = esp_table.settings.enemy
		local main_settings = settings.main_settings

		local main_holder = create_obj("Frame", {
			Parent = container,
			ZIndex = 2,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(0, 0),
			Position = UDim2.fromScale(0, 0),
			BackgroundTransparency = 1,
			Visible = false
		}, obj)
		local box_holder = create_obj("Frame", {
			Parent = main_holder,
			ZIndex = -1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, -2, 1, -2),
			Position = UDim2.new(0, 1, 0, 1),
			BackgroundTransparency = 1
		}, obj)
		local box_outline_holder = create_obj("Frame", {
			Parent = main_holder,
			ZIndex = -1,
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.new(1, 1, 1),
			Size = UDim2.new(1, -4, 1, -4),
			Position = UDim2.new(0, 2, 0, 2),
			BackgroundTransparency = 1
		}, obj)

		local main_box = create_obj("UIStroke", {
			Parent = box_holder,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new(1, 1, 1)
		}, obj)
		local main_box_color = create_obj("UIGradient", {
			Parent = main_box,
			Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
			}
		}, obj)
		local main_box_outline_1 = create_obj("UIStroke", {
			Parent = main_holder,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)
		local main_box_outline_2 = create_obj("UIStroke", {
			Parent = box_outline_holder,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)

		local main_name = create_obj("TextLabel", {
			Parent = main_holder,
			TextStrokeTransparency = 0,
			BorderSizePixel = 0,
			TextSize = 12,
			FontFace = Fonts.Get("TahomaXP"),
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Size = UDim2.new(0, 10000, 0, 13),
			Text = plr_instance.Name,
			Position = UDim2.new(0.5, 0, 0, -17)
		}, obj)

		local main_distance = create_obj("TextLabel", {
			Parent = main_holder,
			TextStrokeTransparency = 0,
			BorderSizePixel = 0,
			TextSize = 12,
			FontFace = Fonts.Get("TahomaXP"),
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Size = UDim2.new(0, 10000, 0, 13),
			Text = "0m",
			Position = UDim2.new(0.5, 0, 1, 1)
		}, obj)

		local main_weapon = create_obj("TextLabel", {
			Parent = main_holder,
			TextStrokeTransparency = 0,
			BorderSizePixel = 0,
			TextSize = 12,
			FontFace = Fonts.Get("TahomaXP"),
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Size = UDim2.new(0, 10000, 0, 13),
			Text = "",
			Position = UDim2.new(0.5, 0, 1, 14)
		}, obj)

		local name_stroke = create_obj("UIStroke", {
			Parent = main_name,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)

		local distance_stroke = create_obj("UIStroke", {
			Parent = main_distance,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)

		local weapon_stroke = create_obj("UIStroke", {
			Parent = main_weapon,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)

		local health_bar_holder = create_obj("Frame", {
			Parent = main_holder,
			BackgroundColor3 = Color3.new(0, 0, 0),
			Size = UDim2.new(0, 1, 1, 0),
			Position = UDim2.new(0, -5, 0, 0),
			BorderSizePixel = 0
		}, obj)

		local health_bar_outline = create_obj("UIStroke", {
			Parent = health_bar_holder,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)

		local main_health_bar = create_obj("Frame", {
			Parent = health_bar_holder,
			ZIndex = 2,
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.new(0, 0, 0),
			Size = UDim2.new(1, 0, 0, 0)
		}, obj)

		local main_health_text = create_obj("TextLabel", {
			Parent = main_health_bar,
			TextStrokeTransparency = 0,
			BorderSizePixel = 0,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			FontFace = Fonts.Get("TahomaXP"),
			TextColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0),
			Size = UDim2.new(50, 0, 0, 6),
			Text = "100",
			Position = UDim2.new(-2, 0, 1, 0)
		}, obj)

		local health_text_stroke = create_obj("UIStroke", {
			Parent = main_health_text,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
			LineJoinMode = Enum.LineJoinMode.Miter,
			Color = Color3.new()
		}, obj)
		

		local health_bar_thing = create_obj("Frame", {
			Parent = health_bar_holder,
			BorderSizePixel = 0,
			BackgroundColor3 = Color3.new(1, 1, 1),
			AnchorPoint = Vector2.new(0, 1),
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(0, 0, 1, 0)
		}, obj)

		local main_health_bar_color = create_obj("UIGradient", {
			Parent = health_bar_thing,
			Rotation = 90,
			Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
			}
		}, obj)

		local flag_holder = create_obj("Frame", {
			Parent = main_holder,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.new(1, 3, 0, -4),
			BackgroundTransparency = 1,
		}, obj)

		create_obj("UIListLayout", {
			Parent = flag_holder,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalFlex = Enum.UIFlexAlignment.None,
			Padding = UDim.new(0, -2)
		}, obj)


		for i, v in registered_flags do
			local flag = create_obj("TextLabel", {
				Parent = flag_holder,
				TextStrokeTransparency = 0,
				BorderSizePixel = 0,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				FontFace = Fonts.Get("SmallestPixel7"),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 10),
				Text = v[1],
				Position = UDim2.new(0, 0, 0, -1)
			}, flags_table)
			table.insert(obj, flag)
			local flag_stroke = create_obj("UIStroke", {
				Parent = flag,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
				LineJoinMode = Enum.LineJoinMode.Miter,
				Color = Color3.new()
			}, obj)
			handlers[flag] = create_dynamic_handler(flag, "TextTransparency", settings.flags_color, 2)
			handlers[flag_stroke] = create_dynamic_handler(flag_stroke, "Transparency", { 0 }, 1)
		end

		local main_wireframe = create_obj("WireframeHandleAdornment", {
			Parent = container,
			Color3 = Color3.new(1, 1, 1),
			Transparency = 0,
			AlwaysOnTop = true,
			CFrame = CFrame.new(),
			Scale = Vector3.one,
			Thickness = 1,
			AdornCullingMode = Enum.AdornCullingMode.Automatic
		}, obj)

		local main_highlight = create_obj("Highlight", {
			Parent = container,
			DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
			Enabled = false
		}, obj)

		handlers[main_health_bar] = create_dynamic_handler(main_health_bar, "BackgroundTransparency", { 0 }, 1)
		handlers[health_bar_thing] = create_dynamic_handler(health_bar_thing, "BackgroundTransparency", { 0 }, 1)
		handlers[health_bar_holder] = create_dynamic_handler(health_bar_holder, "BackgroundTransparency", { 0 }, 1)
		
		handlers[health_bar_outline] = create_dynamic_handler(health_bar_outline, "Transparency", { 0 }, 1)
		handlers[main_box_outline_1] = create_dynamic_handler(main_box_outline_1, "Transparency", settings.box_outline_color, 2)
		handlers[main_box_outline_2] = create_dynamic_handler(main_box_outline_2, "Transparency", settings.box_outline_inner_color, 2)

		handlers[name_stroke] = create_dynamic_handler(name_stroke, "Transparency", { 0 }, 1)
		handlers[distance_stroke] = create_dynamic_handler(distance_stroke, "Transparency", { 0 }, 1)
		handlers[weapon_stroke] = create_dynamic_handler(weapon_stroke, "Transparency", { 0 }, 1)
		handlers[health_text_stroke] = create_dynamic_handler(health_text_stroke, "Transparency", { 0 }, 1)

		handlers[main_box] = create_dynamic_handler(main_box, "Transparency", settings.box_color, 3)

		handlers[main_health_text] = create_dynamic_handler(main_health_text, "TextTransparency", settings.health_text_color, 2)
		handlers[main_name] = create_dynamic_handler(main_name, "TextTransparency", settings.name_color, 2)
		handlers[main_distance] = create_dynamic_handler(main_distance, "TextTransparency", settings.distance_color, 2)
		handlers[main_weapon] = create_dynamic_handler(main_weapon, "TextTransparency", settings.weapon_color, 2)

		handlers[main_wireframe] = create_dynamic_handler(main_wireframe, "Transparency", settings.skeleton_color, 2)

		handlers[main_highlight] = create_dynamic_handler(main_highlight, {
			["FillTransparency"]    = {settings.highlight_fill_color, 2},
			["OutlineTransparency"] = {settings.highlight_outline_color, 2}
		})

		local character, humanoid, head, root

		-- god forgive me
		local esp_enabled = settings.enabled

		local team_check, dead_check, dist_check = main_settings.team_check, main_settings.dead_check, main_settings.dist_check
		local skeleton_rate = main_settings.skeleton_rate <= 0 and 1e-10 or main_settings.skeleton_rate
		local max_distance, update_skeleton = main_settings.max_distance, settings.skeleton
		local weapon_enabled, box_rotation = settings.weapon, settings.box_rotation

		local gradient_spin, gradient_speed = main_settings.gradient_spin, main_settings.gradient_speed
		local holder_spin, holder_speed = main_settings.holder_spin, main_settings.holder_speed

		local get_team, get_gun = esp_table.get_team, esp_table.get_gun

		local setvis_cache, is_fading, fade_task, skeleton_tick = false, false, nil, 0

		function plr:forceupdate()
			esp_enabled = settings.enabled

			team_check, dead_check, dist_check = main_settings.team_check, main_settings.dead_check, main_settings.dist_check
			skeleton_rate = main_settings.skeleton_rate <= 0 and 1e-10 or main_settings.skeleton_rate
			max_distance, update_skeleton = main_settings.max_distance, settings.skeleton
			weapon_enabled, box_rotation = settings.weapon, settings.box_rotation

			gradient_spin, gradient_speed = main_settings.gradient_spin, main_settings.gradient_speed
			holder_spin, holder_speed = main_settings.holder_spin, main_settings.holder_speed

			main_box_outline_1.Enabled = settings.box_outline
			main_box_outline_1.Color = settings.box_outline_color[1]
			main_box_outline_1.Transparency = settings.box_outline_color[2]

			main_box_outline_2.Enabled = settings.box_outline
			main_box_outline_2.Color = settings.box_outline_inner_color[1]
			main_box_outline_2.Transparency = settings.box_outline_inner_color[2]

			main_box.Enabled = settings.box
			main_box.Transparency = settings.box_color[3]
			main_box_color.Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, settings.box_color[1]),
				ColorSequenceKeypoint.new(1, settings.box_color[2])
			}
			main_box_color.Rotation = box_rotation + (gradient_spin and tick() % 1 * gradient_speed or 0)

			health_bar_holder.Visible = settings.health_bar
			main_health_bar_color.Color = ColorSequence.new{
				ColorSequenceKeypoint.new(0, settings.health_bar_color[1]),
				ColorSequenceKeypoint.new(1, settings.health_bar_color[2])
			}

			main_health_text.Visible = settings.health_text
			main_health_text.TextColor3 = settings.health_text_color[1]
			main_health_text.TextTransparency = settings.health_text_color[2]

			main_name.Visible = settings.name
			main_name.TextColor3 = settings.name_color[1]
			main_name.TextTransparency = settings.name_color[2]

			main_distance.Visible = settings.distance
			main_distance.TextColor3 = settings.distance_color[1]
			main_distance.TextTransparency = settings.distance_color[2]

			main_weapon.Visible = settings.weapon
			main_weapon.TextColor3 = settings.weapon_color[1]
			main_weapon.TextTransparency = settings.weapon_color[2]

			main_wireframe.Visible = settings.skeleton
			main_wireframe.Color3 = settings.skeleton_color[1]
			main_wireframe.Transparency = settings.skeleton_color[2]

			main_highlight.FillColor = settings.highlight_fill_color[1]
			main_highlight.FillTransparency = settings.highlight_fill_color[2]
			main_highlight.OutlineColor = settings.highlight_outline_color[1]
			main_highlight.OutlineTransparency = settings.highlight_outline_color[2]

			flag_holder.Visible = settings.flags
			for _, flag in flags_table do
				flag.TextColor3 = settings.flags_color[1]
				flag.TextTransparency = settings.flags_color[2]
			end

			for part, cham in chams_table do
				cham.cham.Adornee = setvis_cache and settings.chams and part or nil
				cham.cham.Color3 = Color3.new(
					settings.chams_color[1].R * settings.chams_glow_factor,
					settings.chams_color[1].G * settings.chams_glow_factor,
					settings.chams_color[1].B * settings.chams_glow_factor
				)
			end
		end

		function plr:unload()
			if not loaded_plrs[plr_instance] then
				return --print("wtf?", plr_instance)
			end
			for i,v in plr.connections do
				if type(v) == "table" then
					if v.Disconnect then
						v:Disconnect()
						continue
					end
					for j, k in v do
						if k then k:Disconnect() end
						plr.connections[i][j] = nil
					end
					continue
				end
				if v then v:Disconnect() end
				plr.connections[i] = nil
			end
			for i, v in plr.tweens do
				v:Cancel()
			end
			for i, v in plr.handlers do
				plr.handlers[i] = nil
			end
			if fade_task then
				task.cancel(fade_task)
			end
			for i,v in plr.obj do
				v:Remove()
				plr.obj[i] = nil
			end
			for i,v in plr do
				plr[i] = nil
			end
			loaded_plrs[plr_instance] = nil
		end

		local create_cham_object = function(part)
			if not (_IsA(part, "BasePart") and isBodyPart(part.Name)) then return end
			if chams_table[part] then destroy_cham_object(part) end
			--print("hi", part)
			local cham = create_obj("BoxHandleAdornment", {
				Parent = container,
				Size = part.Size * .95,
				Adornee = setvis_cache and settings.chams and part or nil,
				Color3 = Color3.new(
					settings.chams_color[1].R * settings.chams_glow_factor,
					settings.chams_color[1].G * settings.chams_glow_factor,
					settings.chams_color[1].B * settings.chams_glow_factor
				),
				Transparency = -1,
				Shading = Enum.AdornShading.XRayShaded,
				ZIndex = -1,
				AlwaysOnTop = false
			}, obj)

			chams_table[part] = {
				cham = cham,
				connection = part:GetPropertyChangedSignal("Size"):Connect(function()
					cham.Size = part.Size * .95
				end)
			}

			handlers[cham] = create_dynamic_handler(cham, "Transparency", { -1 }, 1) -- Assuming index 2 is transparency here too
		end

		local destroy_cham_object = function(part)
			if not chams_table[part] then
				return --print("???????", part)
			end
			handlers[chams_table[part].cham] = nil
			chams_table[part].connection:Disconnect()
			chams_table[part].cham:Destroy()
			chams_table[part] = nil
		end

		local character_added = function(character)
			for _, part in character:GetChildren() do
				create_cham_object(part)
			end
			plr.connections["chams"]["character_childadded"] = character.ChildAdded:Connect(function(part)
				create_cham_object(part)
			end)
			plr.connections["chams"]["character_childremoved"] = character.ChildRemoved:Connect(function(part)
				destroy_cham_object(part)
			end)

			local function handle_highlight(descendant)
				if descendant:IsA("Highlight") and descendant ~= main_highlight then
					task.defer(function()
						if descendant.Parent then
							descendant:Destroy()
						end
					end)
				end
			end
			for _, desc in character:GetDescendants() do
				handle_highlight(desc)
			end
			plr.connections["highlight"]["descendant_added"] = character.DescendantAdded:Connect(handle_highlight)
		end

		local character_removing = function(character)
			if plr.connections["chams"]["character_childadded"] then plr.connections["chams"]["character_childadded"]:Disconnect() end
			if plr.connections["chams"]["character_childremoved"] then plr.connections["chams"]["character_childremoved"]:Disconnect() end
			if plr.connections["highlight"]["descendant_added"] then plr.connections["highlight"]["descendant_added"]:Disconnect() end
			for part, _ in chams_table do
				destroy_cham_object(part)
			end
		end

		if plr_instance.Character then character_added(plr_instance.Character) end
		plr.connections["chams"]["character_added"] = plr_instance.CharacterAdded:Connect(character_added)
		plr.connections["chams"]["character_removing"] = plr_instance.CharacterRemoving:Connect(character_removing)

		local function fade_instances(bool)
			if is_fading then
				for i, v in plr.tweens do
					v:Cancel()
				end
				table.clear(plr.tweens) 

				if fade_task then
					task.cancel(fade_task)
					fade_task = nil
				end

				is_fading = false
			end

			local fade_time = main_settings.fade_time
			is_fading = true

			local tweens = plr.tweens

			for object, handler in handlers do
				if not object then continue end

				local tween = handler(bool, fade_time)
				if tween then
					tween:Play()
					table.insert(tweens, tween)
				end
			end

			local finish_fade = function()
				main_holder.Visible = bool
				
				for part, cham in chams_table do
					cham.cham.Adornee = (bool and settings.chams) and part or nil
				end
				
				main_highlight.Enabled = bool and settings.highlight
				is_fading = false
			end

			if bool then
				finish_fade()
				is_fading = true
			end

			fade_task = task.delay(fade_time, finish_fade)
		end

		local function togglevis(bool, fade)
			if setvis_cache == bool and not (is_fading and not fade) then return end
			setvis_cache = bool

			if fade then
				return fade_instances(bool)
			end

			if is_fading then
				for i, v in plr.tweens do
					v:Cancel()
				end

				table.clear(plr.tweens) 

				if fade_task then
					task.cancel(fade_task)
					fade_task = nil
				end

				is_fading = false
			end

			for object, handler in handlers do
				if not object then continue end

				handler(bool, 0):Play()
			end

			main_holder.Visible = bool
				
			for part, cham in chams_table do
				cham.cham.Adornee = (bool and settings.chams) and part or nil
			end
				
			main_highlight.Enabled = bool and settings.highlight
		end

		local topLeft, bottomRight, cache = nil, nil, nil
		local humanoid_health, humanoid_max_health, root_position
		local points = tablecreate(15 * 2)

		plr.connections[#plr.connections + 1] = cheat.utility.new_renderstepped(Enum.RenderPriority.Camera.Value + 99, LPH_NO_VIRTUALIZE(function(delta)
			local camera_position = Camera.CFrame.Position
			local current_tick = tick()

			local is_invis_set = false

			skeleton_tick += delta

			if skeleton_tick > skeleton_rate then
				main_wireframe:Clear()
			end

			if not esp_enabled then
				return togglevis(false, false)
			end

			character = plr_instance.Character
			if character then
				local count = 0
				local new_cache = {}
				for _, part in character:GetChildren() do
					if _IsA(part, "BasePart") and isBodyPart(part.Name) then
						new_cache[part.Name] = {part.CFrame, part.Size}
						count += 1
					end
				end
				if count > 0 then
					cache = new_cache
				end
			end

			root = character and _FindFirstChild(character, "HumanoidRootPart")

			if root then
				root_position = root.Position
			end

			local _, on_screen
			if root_position then
				_, on_screen = _WorldToViewportPoint(Camera, root_position)
			end

			if not (on_screen and cache) then
				return togglevis(false, false)
			end

			topLeft, bottomRight = calculateCorners(getBoundingBox(cache))
			
			humanoid_distance = (camera_position - root_position).Magnitude


			humanoid = character and _FindFirstChildOfClass(character, "Humanoid")
			if humanoid then
				humanoid_health     = humanoid.Health
				humanoid_max_health = humanoid.MaxHealth
			end
			if not (humanoid_health or humanoid_max_health) then
				humanoid_health, humanoid_max_health = 100, 100
			end

			if (not is_invis_set) and (team_check) and get_team(plr_instance, character, humanoid) then
				togglevis(false, true)
				is_invis_set = true
			end

			if (not is_invis_set) and (dead_check) and (humanoid_health <= 0) then
				togglevis(false, true)
				is_invis_set = true
			end

			if (not is_invis_set) and (dist_check) and (humanoid_distance > max_distance) then
				togglevis(false, true)
				is_invis_set = true
			end

			if not is_invis_set then
				togglevis(true, false)
			end

			if main_highlight.Parent ~= container then
				main_highlight.Parent = container
			end
			if main_highlight.Adornee ~= character then
				main_highlight.Adornee = character
			end
			local target_enabled = (not is_invis_set) and settings.highlight
			if main_highlight.Enabled ~= target_enabled then
				main_highlight.Enabled = target_enabled
			end

			do
				main_holder.Rotation = holder_spin and current_tick * holder_speed % 360 or 0
				main_box_color.Rotation = box_rotation + (gradient_spin and current_tick * gradient_speed % 360 or 0)
			end

			do
				local pos = topLeft
				local size = bottomRight - topLeft
				main_holder.Position = UDim2.fromOffset(pos.X, pos.Y)
				--trash = main_holder.AbsolutePosition
				main_holder.Size = UDim2.fromOffset(size.X, size.Y)
			end

			local num_visible_flags = 0
			for i, v in registered_flags do
				local show_flag, flag_text, flag_color = v[2](plr_instance, character, humanoid)
				local flag = flags_table[i]
				if not show_flag then
					flag.Visible = false
					continue
				end
				flag.Visible = true
				if flag_text then flag.Text = flag_text end
				if flag_color then flag.TextColor3 = flag_color end
				if settings.flags then
					num_visible_flags += 1
				end
			end

			local offset = 1
			if num_visible_flags > 0 then
				local flags_height = 8 * num_visible_flags + 2
				local flags_bottom_y = -4 + flags_height
				local box_height = (bottomRight - topLeft).Y
				if flags_bottom_y > box_height then
					offset = math.max(1, flags_bottom_y - box_height + 2)
				end
			end

			do
				main_distance.Text = mathround(humanoid_distance) .. "m"
				main_distance.Position = UDim2.new(0.5, 0, 1, offset)
				if weapon_enabled then
					local gun = character and humanoid and get_gun(plr_instance, character, humanoid)
					if gun then
						main_weapon.Text = gun
						main_weapon.Position = main_distance.Visible and UDim2.new(0.5, 0, 1, offset + 13) or UDim2.new(0.5, 0, 1, offset)
						--trash = main_weapon.AbsolutePosition
						main_weapon.Visible = true
					else
						main_weapon.Visible = false
					end
				end
			end

			main_health_text.Text = tostring(mathfloor(humanoid_health))
			main_health_bar.Size = UDim2.fromScale(1, 1 - humanoid_health / humanoid_max_health)

			if update_skeleton and skeleton_tick > skeleton_rate then
				skeleton_tick = skeleton_tick % skeleton_rate
				main_wireframe.Adornee = root

				local root_cf = root.CFrame
				local root_pos = root_pos.Position
	
				local counter = 0
				for part_name, info in cache do
					if not (info) then
						continue
					end

					local parent_part = skeleton_order[part_name]
					local parent_info = parent_part and cache[parent_part]

					if not (parent_info) then
						continue
					end

					local part_pos, parent_pos = info.CFrame, parent_info.CFrame

					points[counter + 1] = _VectorToObjectSpace(root_cf, part_pos.Position - root_pos)
					points[counter + 2] = _VectorToObjectSpace(root_cf, parent_pos.Position - root_pos)

					counter += 2
				end

				main_wireframe:AddLines(points)
			end
		end))

		plr:forceupdate()
	end

	destroy_esp = function(plr_instance)
		if not loaded_plrs[plr_instance] then
			return --print("wtf?", plr_instance)
		end
		local plr = loaded_plrs[plr_instance]

		if plr.unload then
			return plr:unload()
		end

		for i,v in plr.connections do
			v:Disconnect()
			plr.connections[i] = nil
		end
		for i,v in plr.obj do
			v:Remove()
			plr.obj[i] = nil
		end
		for i,v in plr do
			plr[i] = nil
		end
		loaded_plrs[plr_instance] = nil
	end

	local crate_highlights = {}
	local crate_connections = {}

	local function getCrateColor(crate)
		local lid = crate and crate:FindFirstChild("Lid")
		local mesh = lid and lid:FindFirstChild("Meshes/updated_Cube.037")
		if mesh and mesh:IsA("BasePart") then
			return mesh.Color
		end
		return Color3.fromRGB(255, 165, 0) -- fallback color
	end

	local function add_crate_esp(crate)
		if not (crate:IsA("Model") or crate:IsA("BasePart")) then return end
		if crate_highlights[crate] then return end

		local color = getCrateColor(crate)
		local highlight = Instance.new("Highlight")
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.FillColor = color
		highlight.OutlineColor = color
		highlight.FillTransparency = 0.5
		highlight.OutlineTransparency = 0
		highlight.Adornee = crate
		highlight.Enabled = esp_table.settings.crates.enabled
		highlight.Parent = container

		local connection
		local function update_color()
			local new_color = getCrateColor(crate)
			highlight.FillColor = new_color
			highlight.OutlineColor = new_color
		end
		
		connection = crate.DescendantAdded:Connect(function(desc)
			if desc.Name == "Meshes/updated_Cube.037" or desc.Name == "Lid" then
				task.defer(update_color)
			end
		end)

		crate_highlights[crate] = {
			highlight = highlight,
			connection = connection
		}
	end

	local function remove_crate_esp(crate)
		local data = crate_highlights[crate]
		if data then
			if data.connection then
				data.connection:Disconnect()
			end
			if data.highlight then
				data.highlight:Destroy()
			end
			crate_highlights[crate] = nil
		end
	end

	local function update_crates()
		local enabled = esp_table.settings.crates.enabled
		for crate, data in crate_highlights do
			data.highlight.Enabled = enabled
			if enabled then
				local color = getCrateColor(crate)
				data.highlight.FillColor = color
				data.highlight.OutlineColor = color
			end
		end
	end

	local function start_crates_tracking()
		local spawned_crates = workspace:FindFirstChild("SpawnedCrates")
		if spawned_crates then
			for _, crate in spawned_crates:GetChildren() do
				task.spawn(add_crate_esp, crate)
			end
			table.insert(crate_connections, spawned_crates.ChildAdded:Connect(add_crate_esp))
			table.insert(crate_connections, spawned_crates.ChildRemoved:Connect(remove_crate_esp))
		end
	end

	esp_table.update_crates = update_crates

	function esp_table.load()
		assert(not esp_table.__loaded, "[ESP] already loaded")

		for _, player in plrs:GetPlayers() do
			if lplr ~= player then
				create_esp(player)
			end
		end

		esp_table.connections = {}
		table.insert(esp_table.connections, cheat.utility.new_connection(plrs.PlayerAdded, create_esp))
		table.insert(esp_table.connections, cheat.utility.new_connection(plrs.PlayerRemoving, destroy_esp))

		start_crates_tracking()

		esp_table.__loaded = true
	end

	function esp_table.unload()
		assert(esp_table.__loaded, "[ESP] not loaded yet")

		for player, v in loaded_plrs do
			destroy_esp(player)
		end

		for _, connection in esp_table.connections do
			connection:Disconnect()
		end

		for _, conn in crate_connections do
			conn:Disconnect()
		end
		table.clear(crate_connections)
		for crate, _ in crate_highlights do
			remove_crate_esp(crate)
		end

		esp_table.__loaded = false
	end

	esp_table.get_team = function(player, character, humanoid)
		return LocalPlayer.Team and player.Team and LocalPlayer.Team == player.Team
	end

	esp_table.get_gun = function(player, character, humanoid)
		if not character then
			return
		end
		local tool = _FindFirstChildOfClass(character, "Tool")
		return tool and tool.Name
	end

	function esp_table.icaca()
		for _, v in loaded_plrs do
			task.defer(function() v:forceupdate() end)
		end
	end

	function esp_table.register_flag(flag, func)
		assert(not esp_table.__loaded, "[ESP] tried adding flag after loading, add before loading")
		local registered_flags = esp_table.registered_flags
		registered_flags[#registered_flags + 1] = {flag, func}
	end

	cheat.esp_library = esp_table
end

cheat.player_list = {}
local hit_detection = function(...)end
do
	local player_list = cheat.player_list
	local add_player = function(player)
		player_list[player] = {}
		local player_object = player_list[player]
		local character, humanoid
		local old_health
		player_object.premium = player.MembershipType == Enum.MembershipType.Premium
		player_object.update_connection = cheat.utility.new_connection(RunService.Heartbeat, LPH_NO_VIRTUALIZE(function(delta)
			if player:GetAttribute("ClanTag") then
				player_object.current_clan = player:GetAttribute("ClanTag")
			end

			if character then
				local weapon_container = _FindFirstChild(character, "WeaponContainer")
				local weapon = weapon_container and _FindFirstChildOfClass(weapon_container, "Model")
				player_object.current_weapon = weapon and weapon.Name
			end

			character = player.Character
			if not character then return end

			humanoid = _FindFirstChildOfClass(character, "Humanoid")
			if not humanoid then return end
			if not old_health then old_health = humanoid.Health end
			local new_health = humanoid.Health
			if new_health ~= old_health then
				hit_detection(player, new_health, old_health)
				old_health = new_health
			end
		end))
		player_object.friend = player:IsFriendsWith(LocalPlayer.UserId)
	end

	for _, player in Players:GetPlayers() do
		task.spawn(add_player, player)
	end
	Players.PlayerAdded:Connect(add_player)

	Players.PlayerRemoving:Connect(function(player)
		local object = player_list[player]

		object.update_connection:Disconnect()
		for i, v in object do
			object[i] = nil
		end

		player_list[player] = nil
	end)

	local lp = player_list[LocalPlayer]

	cheat.esp_library.get_team = LPH_NO_VIRTUALIZE(function(player, character, humanoid)
		local tp = player_list[player]
		return tp and lp.current_clan and tp.current_clan and lp.current_clan == tp.current_clan
	end)

	cheat.esp_library.get_gun = LPH_NO_VIRTUALIZE(function(player, character, humanoid)
		local tp = player_list[player]
		local current_weapon = tp and tp.current_weapon
		return current_weapon
	end)
end



local get_targets_in_fov
do
	local cheat_player_list = cheat.player_list
	get_targets_in_fov = LPH_NO_VIRTUALIZE(function(
		fov_size,
		aimbot_part,
		aimbot_friend_check,
		aimbot_dist_check,
		aimbot_max_distance,
		aimbot_screen_check
	)
		local player_list = Players:GetPlayers()
		local target_list = table.create(#player_list)

		local maximum_distance = fov_size

		local mousepos = UserInputService:GetMouseLocation()
		local campos = Camera.CFrame.Position

		local get_team = cheat.esp_library.get_team

		for _, player in player_list do
			if not (player and player ~= LocalPlayer) then continue end

			local character = player.Character
			local humanoid = character and _FindFirstChildOfClass(character, "Humanoid")
			local aimpart = character and _FindFirstChild(character, aimbot_part)
			local mainpart = aimpart or character and _FindFirstChild(character, "HumanoidRootPart")

			if not (mainpart) then continue end

			if (player:GetAttribute("Protected") or _FindFirstChildOfClass(character, "Highlight")) then
				continue
			end
			if (not humanoid or humanoid.Health <= 0) then
				continue
			end
			if (aimbot_dist_check) and ((campos - mainpart.Position).Magnitude > aimbot_max_distance) then
				continue
			end
			if (aimbot_friend_check) then
				local player_object = cheat_player_list[player]
				if player_object and player_object.friend then
					continue
				end
			end

			local position, on_screen = _WorldToViewportPoint(Camera, mainpart.Position)
			local distance = (
				_Vector2new(
					position.X, position.Y
				) - mousepos
			).Magnitude

			if (aimbot_screen_check or on_screen) and distance <= maximum_distance then
				table.insert(target_list, {mainpart, player, character, distance})
			end
		end
		
		table.sort(target_list, function(a, b)
			return a[4] < b[4]
		end)
		return target_list
	end)
end

local aimbot_mode = "Camera"
local target_part, target_player, target_character
do
	local aimbot_enabled, aimbot_enabled_key, aimbot_part, aimbot_smoothness = false, false, "Head", 0.7
	local aimbot_friend_check, aimbot_dist_check, aimbot_max_distance, aimbot_screen_check = false, false, 600, false
	
	local aim_bind_enabled = false

	local fov_show, fov_color, fov_outline, fov_size, fov_sides = false, Color3.new(1,1,1), false, 10, 67

	local no_recoil, instant_bullet, instant_equip, rapid_fire, no_bullet_drop, auto_reload = false, false, false, false, false, false

	local ragebot, ragebot_key = false, false
	local manipulation, manipulation_range = false, 5
	local hitscan, hitscan_range = false, 5

	local origin_vectors, hit_vectors = {}, {}

	do
		local aimbox = cheat.ui.box.aimbot_main:AddTab("Aimbot")
		aimbox:AddToggle("aimbot_enabled", {Text = "Enabled",Default = false,Callback = function(bool)
			aimbot_enabled = bool
		end}):AddKeyPicker("aimbot_enabled_key", {Text = "Aimbot", Default = "MB2", SyncToggleState = false, Mode = "Hold", NoUI = false, Callback = function(bool)
			aimbot_enabled_key = bool
		end})
		aimbox:AddDropdown("aimbot_part", {Text = "Aim part", Values = {"Head", "Torso"}, Default = "Head", Multi = false, Callback = function(str)
			aimbot_part = str
		end})
		aimbox:AddDropdown("aimbot_mode", {Text = "Aim mode", Values = {"Camera", "Mouse", "Silent"}, Default = "Camera", Multi = false, Callback = function(str)
			aimbot_mode = str
		end})
		aimbox:AddSlider("aimbot_smoothness", {Text = "Aim smoothness", Default = 70, Min = 0, Max = 100, Float = 1, Compact = false, Suffix = "%", Callback = function(int)
			aimbot_smoothness = (100 - int) / 100
		end})
		aimbox:AddToggle("ragebot", {Text = "Ragebot", Default = false, Callback = function(bool)
			ragebot = bool
		end}):AddKeyPicker("ragebot_key", {Text = "Ragebot", Default = "G", SyncToggleState = false, Mode = "Toggle", NoUI = false, Callback = function(bool)
			ragebot_key = bool
		end})
		do
			local ragebot_depbox = aimbox:AddDependencyBox()
			ragebot_depbox:SetupDependencies({
				{cheat.ui.toggles.ragebot, true}
			})

			local manipulation_points, hitscan_points = 24, 24

			ragebot_depbox:AddToggle("ragebot_manipulation", {Text = "Origin scan", Default = false, Callback = function(bool)
				manipulation = bool
			end})
			do
				local function update_manip()
					for i = 1, #origin_vectors do
						local vec = origin_vectors[i]
						origin_vectors[i] = vec * manipulation_range
						table.insert(origin_vectors, vec * (manipulation_range / 2))
					end
				end

				local manipulation_depbox = aimbox:AddDependencyBox()
				manipulation_depbox:SetupDependencies({
					{cheat.ui.toggles.ragebot_manipulation, true}
				})
				manipulation_depbox:AddSlider("ragebot_manipulation_range", {Text = "Origin range", Default = 5, Min = 1, Max = 11, Float = 0.1, Compact = true, Callback = function(int)
					manipulation_range = int
					cheat.rage_helper.generate_vectors(origin_vectors, manipulation_points)
					update_manip()
				end})
				manipulation_depbox:AddSlider("ragebot_manipulation_points", {Text = "Origin points", Default = 6, Min = 1, Max = 32, Float = 1, Compact = true, Callback = function(int)
					manipulation_points = int
					cheat.rage_helper.generate_vectors(origin_vectors, manipulation_points)
					update_manip()
				end})
			end

			ragebot_depbox:AddToggle("ragebot_hitscan", {Text = "Hit scan", Default = false, Callback = function(bool)
				hitscan = bool
			end})
			do
				local function update_hit()
					for i = 1, #hit_vectors do
						local vec = hit_vectors[i]
						hit_vectors[i] = vec * hitscan_range
						table.insert(hit_vectors, vec * (hitscan_range / 2))
					end
				end

				local hitscan_depbox = aimbox:AddDependencyBox()
				hitscan_depbox:SetupDependencies({
					{cheat.ui.toggles.ragebot_hitscan, true}
				})
				hitscan_depbox:AddSlider("ragebot_hitscan_range", {Text = "Hit range", Default = 5, Min = 1, Max = 25, Float = 0.1, Compact = true, Callback = function(int)
					hitscan_range = int
					cheat.rage_helper.generate_vectors(hit_vectors, hitscan_points)
					update_hit()
				end})
				hitscan_depbox:AddSlider("ragebot_hitscan_points", {Text = "Hit points", Default = 24, Min = 1, Max = 32, Float = 1, Compact = true, Callback = function(int)
					hitscan_points = int
					cheat.rage_helper.generate_vectors(hit_vectors, hitscan_points)
					update_hit()
				end})
			end

			cheat.rage_helper.generate_vectors(origin_vectors, 24)
			cheat.rage_helper.generate_vectors(hit_vectors, 24)
			for i, v in origin_vectors do origin_vectors[i] = v * manipulation_range end
			for i, v in hit_vectors do hit_vectors[i] = v * hitscan_range end
		end
	end

	do
		local fovbox = cheat.ui.box.aimbot_main:AddTab("FOV")
		fovbox:AddToggle("fov_enabled", {Text = "Aimbot FOV", Default = false, Callback = function(bool)
			fov_show = bool
		end}):AddColorPicker("fov_color",{Default = Color3.new(1, 1, 1), Title = "FOV Color", Transparency = 0, Callback = function(color)
			fov_color = color
		end})
		fovbox:AddToggle("fov_outline", {Text = "FOV Outline", Default = false, Callback = function(bool)
			fov_outline = bool
		end})
		fovbox:AddSlider("fov_sides",{Text = "FOV Sides", Default = 67, Min = 3, Max = 100, Float = 1, Compact = true, Callback = function(int)
			fov_sides = int
		end})
	end

	do
		local mscbox = cheat.ui.box.aimbot_misc:AddTab("Misc")
		mscbox:AddDropdown("aimbot_checks", {Text = "Checks", Values = {"Friend check", "Distance check", "Include off-screen"}, Default = {}, Multi = true, Callback = function(tbl)
			aimbot_friend_check = tbl["Friend check"]
			aimbot_dist_check = tbl["Distance check"]
			aimbot_screen_check = tbl["Include off-screen"]
		end})

		mscbox:AddSlider("aimbot_max_distance", {Text = "Max distance", Default = 0, Min = 0, Max = 2000, Float = 10, Compact = false, Suffix = "", Callback = function(int)
			aimbot_max_distance = int * 3
		end})
		
		mscbox:AddSlider("aimbot_fov_size", {Text = "Aim size", Default = 10, Min = 0, Max = 180, Float = 1, Compact = false, Suffix = "\194\176", Callback = function(int)
			fov_size = int
		end})

		--[[
		chksec:Slider({Name = "Max distance", Min = 0, Max = 2000, Float = 10, Value = 200, Flag = "aimbot_max_distance", Callback = function(int)
			aimbot_max_distance = int * 3
		end})
		chksec:Slider({Name = "Aim size", Min = 0, Max = 180, Float = 1, Value = 10, Flag = "aimbot_fov_size", Suffix = "%s\194\176", Callback = function(int)
			fov_size = int
		end})
		]]
	end

	do
		local modbox = cheat.ui.box.aimbot_misc:AddTab("Gun mods")
		modbox:AddToggle("gunmods_no_recoil", {Text = "No recoil", Default = false, Callback = function(bool)
			no_recoil = bool
		end})
		modbox:AddToggle("gunmods_no_bullet_drop", {Text = "No bullet drop", Default = false, Callback = function(bool)
			no_bullet_drop = bool
		end})
		modbox:AddToggle("gunmods_instant_equip", {Text = "Instant equip", Default = false, Callback = function(bool)
			instant_equip = bool
		end})
		modbox:AddToggle("gunmods_instant_bullet", {Text = "Instant bullet", Default = false, Callback = function(bool)
			instant_bullet = bool
		end})
		modbox:AddToggle("gunmods_rapid_fire", {Text = "Rapid fire", Default = false, Callback = function(bool)
			rapid_fire = bool
		end})
		modbox:AddToggle("gunmods_auto_reload", {Text = "Auto reload", Default = false, Callback = function(bool)
			auto_reload = bool
		end})
	end


	local CircleOutline = cheat.utility.new_drawing("Circle", {
		Thickness = 3,
		Color = Color3.new(),
		ZIndex = 1
	})
	local CircleInline = cheat.utility.new_drawing("Circle", {
		Transparency = 1,
		Thickness = 1,
		ZIndex = 2
	})
	
	cheat.utility.new_connection(RunService.PreRender, LPH_NO_VIRTUALIZE(function()
		local mpos = UserInputService:GetMouseLocation()
		if fov_show then
			local viewportsize = Camera.ViewportSize
			local new_fov_size = (viewportsize.X * (fov_size / Camera.FieldOfView)) / 2

			CircleInline.Position = mpos
			CircleInline.Radius = new_fov_size
			CircleInline.Color = fov_color
			CircleInline.Visible = true
			CircleInline.NumSides = fov_sides

			CircleOutline.Position = mpos
			CircleOutline.Radius = new_fov_size
			CircleOutline.Visible = fov_outline
			CircleOutline.NumSides = fov_sides
		else
			CircleInline.Visible = false
			CircleOutline.Visible = false
		end
		if aimbot_enabled and aimbot_enabled_key and target_part and target_character then
			local new_pos = target_part.Position
			if aimbot_mode == "Mouse" then
				local pos = _WorldToViewportPoint(Camera, new_pos)
				local mpos = UserInputService:GetMouseLocation()
				mousemoverel(math.ceil((pos.X - mpos.X) * aimbot_smoothness), math.ceil((pos.Y - mpos.Y) * aimbot_smoothness))
			end
			if aimbot_mode == "Camera" then
				Camera.CFrame = Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position, new_pos), aimbot_smoothness)
			end
		end
	end))
	local get_manipulation_pos, get_simulation_pos, search_position = cheat.rage_helper.get_manipulation_pos, cheat.rage_helper.get_simulation_pos, cheat.rage_helper.search_position

	local firstperson_model_handler, weapon_stats = armory.firstperson_model_handler, armory.weapon_stats
	local deep_copy; deep_copy = LPH_NO_VIRTUALIZE(function(t)
		local nt = {}
		for i, v in pairs(t) do
			if type(v) == "table" then
				nt[i] = deep_copy(v)
			else
				nt[i] = v
			end
		end
		return nt
	end)


	local GetPositionAtTime = LPH_NO_VIRTUALIZE(function(Origin, Direction, TimeToHit, ProjectileSpeed, ProjectileGravity)
		return Origin + (Direction.Unit * (ProjectileSpeed * TimeToHit)) + (Vector3.yAxis * (-ProjectileGravity) * (TimeToHit ^ 2))
	end)
		
	local CalculateTimeQuadratic = LPH_NO_VIRTUALIZE(function(Origin, Destination, ProjectileSpeed, ProjectileGravity)
		local D = Destination - Origin
		local GravityMagnitude = ProjectileGravity
		local Acceleration = Vector3.new(0, -GravityMagnitude, 0)
					
		local a = GravityMagnitude ^ 2 

		if a < 0.001 then
			if ProjectileSpeed <= 0 then return nil end
			return D.Magnitude / ProjectileSpeed
		end
		local b = -((ProjectileSpeed ^ 2) + 2 * D:Dot(Acceleration))
		local c = D:Dot(D)
		local Discriminant = (b ^ 2) - (4 * a * c)
		if Discriminant < 0 then
			return nil, nil
		end
		local SqrtDisc = math.sqrt(Discriminant)

		local u1 = (-b - SqrtDisc) / (2 * a)
		local u2 = (-b + SqrtDisc) / (2 * a)

		local t1, t2 = nil, nil

		if u1 >= 0 then t1 = math.sqrt(u1) end
		if u2 >= 0 then t2 = math.sqrt(u2) end

		return t1 and t2 and math.min(t1, t2) or t1 or t2
	end)

	local CalculateLead = LPH_NO_VIRTUALIZE(function(Origin, Destination, ProjectileSpeed, BodyVelocity, TimeToHit)
		local t = TimeToHit or ((Destination - Origin).Magnitude / ProjectileSpeed)

		return BodyVelocity * t
	end)

	local CalculateDrop = LPH_NO_VIRTUALIZE(function(Origin, Destination, ProjectileSpeed, ProjectileGravity, TimeToHit)
		local t = TimeToHit or ((Destination - Origin).Magnitude / ProjectileSpeed)

		return Vector3.new(0, ProjectileGravity * (t ^ 2), 0)
	end)

	local CalculatePosition = LPH_NO_VIRTUALIZE(function(Origin, Destination, ProjectileSpeed, ProjectileGravity, BodyVelocity)
		local InitialTime = CalculateTimeQuadratic(Origin, Destination, ProjectileSpeed, ProjectileGravity) 

		if not InitialTime then
			InitialTime = (Destination - Origin).Magnitude / ProjectileSpeed
		end

		local PredictedFuturePos = Destination + (BodyVelocity * InitialTime)

		local RefinedTime = CalculateTimeQuadratic(Origin, PredictedFuturePos, ProjectileSpeed, ProjectileGravity) or InitialTime

		local Lead = CalculateLead(Origin, Destination, ProjectileSpeed, BodyVelocity, RefinedTime)
		local Drop = CalculateDrop(Origin, Destination, ProjectileSpeed, ProjectileGravity, RefinedTime)

		return Destination + Lead + Drop
	end)

	local BulletTracer = LPH_NO_VIRTUALIZE(function(Origin, Position, Destination)
		local main_wireframe = cheat.utility.new_instance("WireframeHandleAdornment", {
			Parent = game:GetService("CoreGui").RobloxGui,
			Adornee = workspace,
			Color3 = Color3.new(1, 1, 1),
			Transparency = 0,
			AlwaysOnTop = true,
			CFrame = CFrame.new(),
			Scale = Vector3.one,
			Thickness = 1,
			AdornCullingMode = Enum.AdornCullingMode.Automatic
		})

		main_wireframe:AddLine(Origin, Position)
		main_wireframe.Color3 = Color3.new(1, 0, 0)
		main_wireframe:AddLine(Origin, Destination)

		task.delay(1, function()
			main_wireframe:Destroy()
		end)
	end)
	

	local last_fire_time = 0
	local custom_fire = LPH_NO_VIRTUALIZE(function(weapon_object, weapon_stats, muzzle, update_event, origin, position, character)
		if last_fire_time + weapon_stats.FireRate > tick() then
			return
		end

		last_fire_time = tick()

		weapon_object.Ammo = weapon_object.Ammo - 1

		update_event:Fire()

		local projectile_info = deep_copy(weapon_stats.ProjectileParams)

		local new_position = CalculatePosition(origin, position, projectile_info.ProjectileSpeed, workspace.Gravity * projectile_info.Drop, Vector3.zero)
		do
			local InitialTime = CalculateTimeQuadratic(origin, position, projectile_info.ProjectileSpeed, workspace.Gravity * projectile_info.Drop) 
			if not InitialTime then
				InitialTime = (position - origin).Magnitude / projectile_info.ProjectileSpeed
				print('fallback')
			end

			local BulletPosition = GetPositionAtTime(origin, CFrame.lookAt(origin, new_position).LookVector, InitialTime, projectile_info.ProjectileSpeed, workspace.Gravity * projectile_info.Drop)
			BulletTracer(origin, BulletPosition, new_position)
		end

		projectile_info.StartTime = workspace:GetServerTimeNow()
		projectile_info.StartCF = CFrame.lookAt(origin, new_position)
		projectile_info.Caster = muzzle
		projectile_info.ModelsBlacklist = { LocalPlayer.Character }
		projectile_info.ToolTip = weapon_stats.Name

		armory.castprojectile_remote:FireServer(projectile_info)
		armory.replicateprojectile_signal:Fire(nil, projectile_info)
		--for i = 1, 10 do
			armory.verifyprojectile_remote:FireServer(projectile_info.StartTime, character, aimbot_part == "Head")
		--end
		armory.hitregistered_signal:Fire(aimbot_part == "Head")
	end)


	task.spawn(LPH_NO_VIRTUALIZE(function()
		local loaded_weapons = armory.loaded_weapons
		while task.wait() do
			new_origin, new_hitpos = nil, nil
			target_part, target_player, target_character = nil, nil, nil

			if not aimbot_enabled then
				continue
			end

			local viewport_size, field_of_view = Camera.ViewportSize, Camera.FieldOfView
			local new_fov_size = (viewport_size.X * (fov_size / field_of_view)) / 2

			local maximum_distance = math.huge
			local target_list = get_targets_in_fov(new_fov_size, aimbot_part, aimbot_friend_check, aimbot_dist_check, aimbot_max_distance, aimbot_screen_check)
			if #target_list > 0 then
				target_part, target_player, target_character = unpack(target_list[1])
			end

			if not (aimbot_mode == "Silent" and ragebot and ragebot_key and not ragebot_queue) then continue end
			
			local character = LocalPlayer.Character
			local weapon_container = character and _FindFirstChild(character, "WeaponContainer")
			local gun_model = weapon_container and _FindFirstChildOfClass(weapon_container, "Model")

			local muzzle

			if gun_model then
				local nodes = _FindFirstChild(gun_model, "Nodes")
				muzzle = nodes and _FindFirstChild(nodes, "Muzzle") or _FindFirstChild(gun_model, "Grip")
				local attachments = _FindFirstChild(gun_model, "Attachments")
				if attachments then
					for _, attachment in attachments:GetChildren() do
						local a_muzzle = _FindFirstChild(attachment, "Muzzle")
						if not a_muzzle then continue end

						muzzle = a_muzzle
						break
					end
				end
			end

			if not muzzle then
				continue
			end

			local weapon_object
			for _, weapon in loaded_weapons do
				if not weapon.Equipped then continue end
				if not (weapon.Ammo and weapon.Ammo > 0) then continue end
				if weapon_container and weapon_container:GetAttribute("ReloadState") then continue end
				
				weapon_object = weapon
			end

			if not weapon_object then
				continue
			end

			local hrp = character and _FindFirstChild(character, "HumanoidRootPart")
			local origin = hrp and hrp.Position
			if not origin then continue end
			
			local found = false

			for _, target in target_list do
				local part, player, character = unpack(target)
				local position = part.Position

				if manipulation and hitscan then
					new_origin, new_hitpos = search_position(origin, position, character, part, origin_vectors, hit_vectors)
					if not (new_origin and new_hitpos) then continue end
					
					target_part, target_player, target_character = part, player, character
					found = true
					break
				elseif manipulation then
					new_origin, new_hitpos = get_manipulation_pos(origin, position, character, part, origin_vectors), position
					if not new_origin then continue end

					target_part, target_player, target_character = part, player, character
					found = true
					break
				elseif hitscan then
					new_origin, new_hitpos = origin, get_simulation_pos(origin, position, character, part, hit_vectors)
					if not new_hitpos then continue end

					target_part, target_player, target_character = part, player, character
					found = true
					break
				elseif cheat.is_position_visible(origin, position, character, part) then
					new_origin, new_hitpos = origin, position

					target_part, target_player, target_character = part, player, character
					found = true
					break
				end
			end

			if found then
				custom_fire(weapon_object, weapon_object.__internal_stats, muzzle, weapon_object.__internal_update, new_origin, new_hitpos, target_character)
			end
		end
	end))
	
	local fake_castprojectile = {}
	function fake_castprojectile:FireServer(data, ...)
		if type(data) ~= "table" then return armory.castprojectile_remote:FireServer(data, ...) end

		if aimbot_enabled and aimbot_mode == "Silent" and target_part then
			local proj = rawget(data, 1)
			if proj and type(proj) == "table" and rawget(proj, "StartCF") then
				for i, j in data do
					local startcf, starttime = rawget(j, "StartCF"), rawget(j, "StartTime")
					if not (startcf and starttime) then continue end

					startcf = CFrame.lookAt(startcf.Position, target_part.Position)
					rawset(j, "StartCF", startcf)
					rawset(j, "StartTime", starttime)
				end
			end

			local startcf, starttime = rawget(data, "StartCF"), rawget(data, "StartTime")
			if (startcf and starttime) then
				startcf = CFrame.lookAt(startcf.Position, target_part.Position)
				rawset(data, "StartCF", startcf)
				rawset(data, "StartTime", starttime)
			end
		end

		armory.castprojectile_remote:FireServer(data, ...)

		local proj = rawget(data, 1)
		if proj and type(proj) == "table" and (rawget(proj, "ProjectileSpeed") or rawget(data, "Drop")) then
			for i, j in data do
				local proj_speed, proj_drop = rawget(data, "ProjectileSpeed"), rawget(data, "Drop")
				if not (proj_speed or proj_drop) then continue end

				if proj_speed and instant_bullet then
					rawset(data, "ProjectileSpeed", 1_000_00)
				end
				if proj_drop and no_bullet_drop then
					rawset(data, "Drop", 0)
				end
			end
		end

		local proj_speed, proj_drop = rawget(data, "ProjectileSpeed"), rawget(data, "Drop")
		if proj_speed and instant_bullet then
			rawset(data, "ProjectileSpeed", 1_000_00)
		end
		if proj_drop and no_bullet_drop then
			rawset(data, "Drop", 0)
		end
	end

	local empty_function = LPH_NO_VIRTUALIZE(function(...)end)
	
	local make_fake_spring = LPH_NO_VIRTUALIZE(function(target)
		local fake_spring = {}
		setmetatable(fake_spring, {
			__index = function(t, key)
				if key == "Impulse" and no_recoil then
					return empty_function
				end
				return target[key]
			end,
			__newindex = function(t, key, value)
				target[key] = value
			end
		})
		return fake_spring
	end)

	for name, weapon in armory.weapon_modules do
		print(`hooking {name}`)
		
		local weapon_new; weapon_new = cheat.utility.new_hook(weapon.new, newlclosure(function(...)
			local weapon_object = weapon_new(...)
		
			local equip_func = rawget(weapon_object, "Equip")		
			if not equip_func then
				print(`{name} {weapon} no equip`)
				return weapon_object
			end

			local update_func, fire_func
			for _, v in getupvalues(equip_func) do
				if type(v) ~= "function" then continue end
				if debug.info(v, "n") == "updateFunc" then
					update_func = v
					break
				end
			end

			if not update_func then
				print(`{name} {weapon} no update`)
				return weapon_object
			end

			for _, v in getupvalues(update_func) do
				if type(v) ~= "function" then continue end
				if debug.info(v, "n") == "fire" then
					fire_func = v
					break
				end
			end

			if not fire_func then
				print(`{name} {weapon} no fire`)
				return weapon_object
			end


			local weapon_stats, update_event
			for i, v in getupvalues(fire_func) do
				if v == armory.castprojectile_remote then
					setupvalue(fire_func, i, fake_castprojectile)
				end
				if type(v) == "table" then
					if rawget(v, "_velocity0") and rawget(v, "_position0") then
						setupvalue(fire_func, i, make_fake_spring(v))
					end
					if rawget(v, "EquipTime") and rawget(v, "FireRate") then
						local new_stats = deep_copy(v)
						setupvalue(fire_func, i, new_stats)
						weapon_stats = new_stats
					end
				end
				if typeof(v) == "Instance" and v.ClassName == "BindableEvent" then
					update_event = v
				end
			end

			local old_equiptime, old_firerate = weapon_stats.EquipTime, weapon_stats.FireRate
			local old_update; old_update = cheat.utility.new_hook(update_func, newlclosure(function(...)
				if auto_reload and weapon_object.Ammo <= 0 then
					armory.inputbegan:Fire("Reload")
				end

				if weapon_stats then

					weapon_stats.FireRate = rapid_fire and old_firerate * 0.51 or old_firerate
					weapon_stats.EquipTime = instant_equip and 0 or old_equiptime
				end

				old_update(...)
			end))

			weapon_object.__internal_fire = fire_func
			weapon_object.__internal_stats = weapon_stats
			weapon_object.__internal_update = update_event
			table.insert(armory.loaded_weapons, weapon_object)

			return weapon_object
		end))
		local weapon_destroy; weapon_destroy = cheat.utility.new_hook(weapon.Destroy, newlclosure(function(self)

			local equip_func = rawget(self, "Equip")		
			if not equip_func then
				print(`{self} no equip`)
				return weapon_destroy(self)
			end

			local update_func, fire_func
			for _, v in getupvalues(equip_func) do
				if type(v) ~= "function" then continue end
				if debug.info(v, "n") == "updateFunc" then
					update_func = v
					break
				end
			end

			if not update_func then
				print(`{self} no update`)
				return weapon_destroy(self)
			end

			for _, v in getupvalues(update_func) do
				if type(v) ~= "function" then continue end
				if debug.info(v, "n") == "fire" then
					fire_func = v
					break
				end
			end

			if not fire_func then
				print(`{self} no fire`)
				return weapon_destroy(self)
			end

			cheat.utility.unhook(fire_func)

			table.remove(armory.loaded_weapons, table.find(armory.loaded_weapons, self))

			return weapon_destroy(self)
		end))
	end
end

local fov_changer, fov_changer_size = false, 100
local zoom, zoom_key, zoom_size = false, false, 20
local aspect_ratio, aspect_ratio_x, aspect_ratio_y = false, 1, 1

do
	-- TODO: add fucking misc esp...
	local espbox = cheat.ui.box.player_esp:AddTab("Player ESP")
	local flgbox = cheat.ui.box.player_flags:AddTab("ESP Flags")
	local setbox = cheat.ui.box.esp_settings:AddTab("Player settings")
	local cratebox = cheat.ui.box.player_esp:AddTab("Crate ESP")
	--[[local itmbox = cheat.ui.box.item_esp
	local othbox = cheat.ui.box.other_esp]]
	local lclbox = cheat.ui.box.world_misc:AddTab("Local")
	local mscbox = cheat.ui.box.world_misc:AddTab("Misc")
	

	local enemy_sets = cheat.esp_library.settings.enemy
	local enemy_main_sets = cheat.esp_library.settings.enemy.main_settings

	--[[local item_sets = cheat.esp_library.settings.item
	local item_main_sets = cheat.esp_library.settings.item.main_settings]]


	do -- espbox (Elements)
		espbox:AddToggle('esp_enabled', {
			Text = 'Enabled',
			Default = false,
			Callback = function(bool)
				enemy_sets.enabled = bool
				cheat.esp_library.icaca()
			end
		})

		espbox:AddToggle('esp_box', {
			Text = 'Box',
			Default = false,
			Callback = function(bool)
				enemy_sets.box = bool
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_box_color_left', {
			Default = Color3.new(1, 1, 1),
			Transparency = 0,
			Title = 'Box color left',
			Callback = function(color)
				if not cheat.ui.options.esp_box_color_left then return end
				enemy_sets.box_color[1] = color
				enemy_sets.box_color[3] = cheat.ui.options.esp_box_color_left.Transparency
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_box_color_right', {
			Default = Color3.new(1, 1, 1),
			Title = 'Box color right',
			Callback = function(color)
				enemy_sets.box_color[2] = color
				cheat.esp_library.icaca()
			end
		})

		espbox:AddSlider('esp_box_rotation', {
			Text = 'Box rotation',
			Default = 0,
			Min = 0,
			Max = 20,
			Float = 1,
			Callback = function(int)
				enemy_sets.box_rotation = int * 18
				cheat.esp_library.icaca()
			end
		})

		espbox:AddToggle('esp_box_outline', {
			Text = 'Box outline',
			Default = false,
			Callback = function(bool)
				enemy_sets.box_outline = bool
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_box_outline_color_left', {
			Default = Color3.new(0, 0, 0),
			Transparency = 0,
			Title = 'Outline left',
			Callback = function(color)
				if not cheat.ui.options.esp_box_outline_color_left then return end
				enemy_sets.box_outline_color[1] = color
				enemy_sets.box_outline_color[2] = cheat.ui.options.esp_box_outline_color_left.Transparency
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_box_outline_color_right', {
			Default = Color3.new(0, 0, 0),
			Transparency = 0,
			Title = 'Outline right',
			Callback = function(color)
				if not cheat.ui.options.esp_box_outline_color_right then return end
				enemy_sets.box_outline_color[3] = color
				enemy_sets.box_outline_color[4] = cheat.ui.options.esp_box_outline_color_right.Transparency
				cheat.esp_library.icaca()
			end
		})

		espbox:AddToggle('esp_health_bar', {
			Text = 'Health bar',
			Default = false,
			Callback = function(bool)
				enemy_sets.health_bar = bool
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_health_bar_color_top', {
			Default = Color3.new(0, 1, 0),
			Title = 'Top color',
			Callback = function(color)
				enemy_sets.health_bar_color[1] = color
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_health_bar_color_bottom', {
			Default = Color3.new(1, 0, 0),
			Title = 'Bottom color',
			Callback = function(color)
				enemy_sets.health_bar_color[2] = color
				cheat.esp_library.icaca()
			end
		})

		-- Dynamically generate the remaining toggles
		for _, element in {
			{"Name", "name"},
			{"Distance", "distance"},
			{"Weapon", "weapon"},
			{"Health text", "health_text"},
			{"Flags", "flags"}
		} do
			local element_name = element[1]
			local element_var = element[2]
			
			espbox:AddToggle('esp_' .. element_var, {
				Text = element_name,
				Default = false,
				Callback = function(bool)
					enemy_sets[element_var] = bool
					cheat.esp_library.icaca()
				end
			}):AddColorPicker('esp_' .. element_var .. '_color', {
				Default = Color3.new(1, 1, 1),
				Transparency = 0,
				Title = element_name .. ' color',
				Callback = function(color)
					-- Options references require the exact string passed as the identifier
					if not cheat.ui.options['esp_' .. element_var .. '_color'] then return end
					local transparency = cheat.ui.options['esp_' .. element_var .. '_color'].Transparency
					enemy_sets[element_var .. "_color"] = {color, transparency}
					cheat.esp_library.icaca()
				end
			})
		end
		
		espbox:AddToggle('esp_highlight', {
			Text = 'Highlight',
			Default = false,
			Callback = function(bool)
				enemy_sets.highlight = bool
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_highlight_fill_color', {
			Default = Color3.new(1, 1, 1),
			Transparency = 0.5,
			Title = 'Highlight fill color',
			Callback = function(color)
				if not cheat.ui.options.esp_highlight_fill_color then return end
				enemy_sets.highlight_fill_color[1] = color
				enemy_sets.highlight_fill_color[2] = cheat.ui.options.esp_highlight_fill_color.Transparency
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_highlight_outline_color', {
			Default = Color3.new(1, 1, 1),
			Transparency = 0,
			Title = 'Highlight outline color',
			Callback = function(color)
				if not cheat.ui.options.esp_highlight_outline_color then return end
				enemy_sets.highlight_outline_color[1] = color
				enemy_sets.highlight_outline_color[2] = cheat.ui.options.esp_highlight_outline_color.Transparency
				cheat.esp_library.icaca()
			end
		})

		espbox:AddToggle('esp_chams', {
			Text = 'Chams',
			Default = false,
			Callback = function(bool)
				enemy_sets.chams = bool
				cheat.esp_library.icaca()
			end
		}):AddColorPicker('esp_chams_color', {
			Default = Color3.new(1, 1, 1),
			Transparency = 0,
			Title = 'Chams color',
			Callback = function(color)
				if not cheat.ui.options.esp_chams_color then return end
				enemy_sets.chams_color[1] = color
				--enemy_sets.chams_color[2] = cheat.ui.options.esp_chams_color.Transparency
				cheat.esp_library.icaca()
			end
		})
		espbox:AddSlider('esp_chams_glow_factor', {
			Text = 'Chams glow factor',
			Default = 1,
			Min = 0,
			Max = 10,
			Float = .1,
			Callback = function(int)
				enemy_sets.chams_glow_factor = int
				cheat.esp_library.icaca()
			end
		})
	end

	do -- cratebox (Elements)
		cratebox:AddToggle('esp_crates_enabled', {
			Text = 'Enabled',
			Default = false,
			Callback = function(bool)
				cheat.esp_library.settings.crates.enabled = bool
				cheat.esp_library.update_crates()
			end
		})
	end

	do -- set box (flags)
		local player_list = cheat.player_list
		local flag_settings = {
			["Target"] = false,
			["Team"] = false,
			["Friend"] = false,
			["Visible"] = false,
		}
		
		flgbox:AddDropdown('esp_selected_flags', {
			Text = 'Flags',
			Values = {"Target", "Team", "Friend", "Clan"},
			Default = 0, 
			Multi = true,
			Callback = function(tbl)
				for flag, _ in flag_settings do
					flag_settings[flag] = false
				end
				for flag, is_enabled in tbl do
					flag_settings[flag] = not not is_enabled
				end
			end
		})
		
		local get_team = cheat.esp_library.get_team
		cheat.esp_library.register_flag("TARGET", LPH_NO_VIRTUALIZE(function(player, character, humanoid)
			if not flag_settings["Target"] then return false end
			return player == target_player
		end))
		
		cheat.esp_library.register_flag("TEAM", LPH_NO_VIRTUALIZE(function(player, character, humanoid)
			if not flag_settings["Team"] then return false end
			return get_team(player)
		end))
		
		cheat.esp_library.register_flag("FRIEND", LPH_NO_VIRTUALIZE(function(player, character, humanoid)
			if not flag_settings["Friend"] then return false end
			local tp = player_list[player]
			return tp and tp.friend
		end))
		
		cheat.esp_library.register_flag("CLAN", LPH_NO_VIRTUALIZE(function(player, character, humanoid)
			if not flag_settings["Clan"] then return false end
			local tp = player_list[player]
			local clan = tp and tp.current_clan
			return not not clan, `[{clan}]`
		end))
	end

	do -- set box (settings)
		setbox:AddDropdown('esp_checks', {
			Text = 'Checks',
			Values = {"Team check", "Dead check", "Distance check", "NPC check"},
			Default = 0,
			Multi = true,
			Callback = function(tbl)
				local funny = {
					["Team check"] = "team_check",
					["Dead check"] = "dead_check",
					["Distance check"] = "dist_check",
					["NPC check"] = "npc_check"
				}
				
				for flag_text, esp_var in funny do
					enemy_main_sets[esp_var] = false
				end
				
				for flag_text, esp_var in funny do
					if tbl[flag_text] then
						enemy_main_sets[esp_var] = true
					end
				end
				cheat.esp_library.icaca()
			end
		})

		setbox:AddSlider('esp_max_distance', {
			Text = 'Max distance',
			Default = 200,
			Min = 0,
			Max = 2000,
			Float = 10,
			Callback = function(int)
				enemy_main_sets.max_distance = int
				cheat.esp_library.icaca()
			end
		})

		setbox:AddToggle('esp_gradient_spin', {
			Text = 'Gradient spin',
			Default = false,
			Callback = function(bool)
				enemy_main_sets.gradient_spin = bool
				cheat.esp_library.icaca()
			end
		})

		setbox:AddSlider('esp_gradient_speed', {
			Text = 'Gradient speed',
			Default = 0,
			Min = -360,
			Max = 360,
			Float = 20,
			Callback = function(int)
				enemy_main_sets.gradient_speed = int
				cheat.esp_library.icaca()
			end
		})

		setbox:AddToggle('esp_holder_spin', {
			Text = 'Holder spin',
			Default = false,
			Callback = function(bool)
				enemy_main_sets.holder_spin = bool
				cheat.esp_library.icaca()
			end
		})

		setbox:AddSlider('esp_holder_speed', {
			Text = 'Holder speed',
			Default = 0,
			Min = -360,
			Max = 360,
			Float = 20,
			Callback = function(int)
				enemy_main_sets.holder_speed = int
				cheat.esp_library.icaca()
			end
		})
	end
	--[[do -- itm box
		itmbox:Toggle({Name = "Item ESP", Value = false, Flag = "esp_item", Callback = function(bool)
			item_sets.enabled = bool
			cheat.esp_library.icaca()
		end}):Colorpicker({Name = "Item Color", Value = Color3.new(1, 1, 1), Usealpha = true, Flag = "esp_item_color", Callback = function(color)
			item_sets.text_color = {color.c, color.a}
			cheat.esp_library.icaca()
		end})
		itmbox:Toggle({Name = "Show distance", Value = false, Flag = "esp_item_distance", Callback = function(bool)
			item_sets.distance = bool
			cheat.esp_library.icaca()
		end})
		itmbox:Toggle({Name = "Show amount", Value = false, Flag = "esp_item_amount", Callback = function(bool)
			item_sets.amount = bool
			cheat.esp_library.icaca()
		end})
		itmbox:Toggle({Name = "Show durability", Value = false, Flag = "esp_item_durability", Callback = function(bool)
			item_sets.durability = bool
			cheat.esp_library.icaca()
		end})
		itmbox:Toggle({Name = "Show durability bar", Value = false, Flag = "esp_item_durability_bar", Callback = function(bool)
			item_sets.durability_bar = bool
			cheat.esp_library.icaca()
		end})
		itmbox:Slider({Name = "Max distance (0 = inf)", Min = 0, Max = 200, Float = 1, Value = 10, Flag = "esp_item_max_distance", Callback = function(int)
			item_main_sets.dist_check = int > 0
			item_main_sets.max_distance = int * 3
			cheat.esp_library.icaca()
		end})
	end]]

	-- TODO:
	do -- msc box
		local old_fov = Camera.FieldOfView

		mscbox:AddToggle('view_fov_changer', {
			Text = 'FOV Changer', 
			Default = false, 
			Callback = function(bool)
				fov_changer = bool
				Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size) or old_fov
			end
		})
		
		mscbox:AddSlider('view_fov_changer_size', {
			Text = 'Desired FOV', 
			Min = 50, Max = 120, Default = 100, Float = 1,
			Callback = function(int)
				fov_changer_size = int
				Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size) or old_fov
			end
		})

		mscbox:AddToggle('view_zoom', {
			Text = 'Zoom', 
			Default = false,
			Callback = function(bool)
				zoom = bool
				Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size) or old_fov
			end
		}):AddKeyPicker('view_zoom_keybind', {
			Default = 'Z', 
			Mode = 'Toggle', 
			Text = 'Zoom', 
			NoUI = false, 
			Callback = function(bool)
				zoom_key = zoom and Options.view_zoom_keybind:GetState()
				Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size) or old_fov
			end
		})

		mscbox:AddSlider('view_zoom_size', {
			Text = 'Desired zoom', 
			Min = 1, Max = 50, Default = 20, Float = 1,
			Callback = function(int)
				zoom_size = int
				Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size) or old_fov
			end
		})
		
		do -- Freecam
			local freecam, freecam_key, freecam_speed = false, false, 750

			mscbox:AddToggle('view_freecam', {
				Text = 'Freecam', 
				Default = false, 
				Callback = function(bool)
					freecam = bool
				end
			}):AddKeyPicker('view_freecam_keybind', {
				Default = 'L', 
				Mode = 'Toggle', 
				Text = 'Freecam', 
				Callback = function(bool)
					freecam_key = freecam and Options.view_freecam_keybind:GetState()
				end
			})
			
			mscbox:AddSlider('view_freecam_speed', {
				Text = 'Freecam speed', 
				Min = 100, Max = 1000, Default = 750, Float = 10, 
				Callback = function(int)
					freecam_speed = int
				end
			})

			local new_camera_pos

			cheat.utility.new_renderstepped(Enum.RenderPriority.Camera.Value - 1, LPH_NO_VIRTUALIZE(function(delta)
				local character = LocalPlayer.Character
				local hrp = character and _FindFirstChild(character, "HumanoidRootPart")

				if not (freecam and freecam_key) then
					new_camera_pos = nil
					if hrp then
						hrp.Anchored = false
					end
					return
				end
				
				if not new_camera_pos then
					new_camera_pos = Camera.CFrame.Position
				end

				local cameralook = Camera.CFrame.LookVector
				local direction = vector_zero
				
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.W)          and direction + cameralook or direction
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.S)          and direction - cameralook or direction
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.D)          and direction + vector_create(-cameralook.Z, 0, cameralook.X) or direction
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.A)          and direction + vector_create(cameralook.Z, 0, -cameralook.X) or direction
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.Space)      and direction + vector_yaxis or direction
				direction = _IsKeyDown(UserInputService, Enum.KeyCode.LeftControl) and direction - vector_yaxis or direction
				
				if direction.Magnitude > 0 then direction = direction.Unit end
				new_camera_pos += direction * delta * (_IsKeyDown(UserInputService, Enum.KeyCode.LeftShift) and freecam_speed / 10 or freecam_speed)
				Camera.CFrame = CFrame.new(new_camera_pos) * Camera.CFrame.Rotation
				if hrp then
					hrp.Anchored = true
				end
			end))
		end
		
		

		mscbox:AddToggle('view_aspect_ratio', {
			Text = 'Aspect ratio', 
			Default = false, 
			Callback = function(bool)
				aspect_ratio = bool
			end
		})
		
		mscbox:AddSlider('aspect_ratio_x', {
			Text = 'Aspect X', 
			Min = 0.5, Max = 1.1, Default = 1, Float = 0.01, 
			Callback = function(int)
				aspect_ratio_x = int
			end
		})
		
		mscbox:AddSlider('aspect_ratio_y', {
			Text = 'Aspect Y', 
			Min = 0.5, Max = 1.1, Default = 1, Float = 0.01, 
			Callback = function(int)
				aspect_ratio_y = int
			end
		})

		local avatar_changer = false
		local avatar_changer_used = false

		local change_avatar = function()
			if not avatar_changer then return end

			avatar_changer_used = true

			local user_id = Options.view_avatar_userid.Value
			local success, result = pcall(tonumber, user_id)
			if not success then
				return Library:Notify("Invalid number inputted", 2.5)
			end

			local valid_parts = {
				["Head"] = true, ["LeftFoot"] = true, ["LeftHand"] = true,
				["LeftLowerArm"] = true, ["LeftLowerLeg"] = true, ["LeftUpperArm"] = true,
				["LeftUpperLeg"] = true, ["RightFoot"] = true, ["RightHand"] = true,
				["RightLowerArm"] = true, ["RightLowerLeg"] = true, ["RightUpperArm"] = true,
				["RightUpperLeg"] = true, ["LowerTorso"] = true, ["UpperTorso"] = true
			}


			--[[local HumanoidDescription = Players:GetHumanoidDescriptionFromUserId(RandomId)
			local HumanoidModel = Players:CreateHumanoidModelFromDescription(HumanoidDescription, Enum.HumanoidRigType.R6)

			HumanoidModel.Parent = workspace
			HumanoidModel.HumanoidRootPart.CFrame = Players.LocalPlayer.Character.HumanoidRootPart.CFrame + vector_create(5, 10, 0)]]

			local success_description, humanoid_description = pcall(Players.GetHumanoidDescriptionFromUserId, Players, user_id)
			if not success_description then
				return Library:Notify("Invalid UserId inputted or try again later. (Failed to fetch humanoid description)", 5)
			end

			local success_model, wanted_plr_model = pcall(Players.CreateHumanoidModelFromDescription, Players, humanoid_description, Enum.HumanoidRigType.R6)
			if not success_model then
				return Library:Notify("Invalid UserId inputted or try again later. (Failed to fetch humanoid model)", 5)
			end

			local character = LocalPlayer.Character
			if not character then return end

			for _, child in character:GetChildren() do
				local class = child.ClassName
				if class == "Accessory" then
					child:Destroy()
				end
				if child:GetAttribute("ItemType") then
					child:Destroy()
				end
			end

			for _, child in wanted_plr_model:GetChildren() do
				local class = child.ClassName
				
				if class == "Shirt" or class == "Pants" then
					local stuff = character:FindFirstChildOfClass(class)
					if not stuff then continue end
					stuff[class.."Template"] = child[class.."Template"]
				end

				if class == "Accessory" then
					local handle = child:FindFirstChild("Handle")
					local weld = handle and handle:FindFirstChild("AccessoryWeld")
					if not weld then continue end
					
					local weld_part = character:FindFirstChild(weld.Part1.Name)
					if not weld_part then continue end

					weld.Part1 = weld_part
					child.Parent = character
				end

				if class == "MeshPart" and valid_parts[child.Name] then
					local grrr = character:FindFirstChild(child.Name)
					if not grrr then continue end
					grrr.Color = child.Color
				end
			end

			wanted_plr_model:Destroy()
		end

		mscbox:AddToggle('view_avatar_changer', {
			Text = 'Avatar changer', 
			Default = false, 
			Callback = function(bool)
				avatar_changer = bool
				task.spawn(change_avatar)
			end
		})
		
		mscbox:AddInput('view_avatar_userid', {
			Default = '1134675514',
			Numeric = true,
			Finished = true,
			Text = 'Avatar UserId',
			Callback = function()
				task.spawn(change_avatar)
			end
		})

		local character_childadded
		if LocalPlayer.Character then
			task.spawn(change_avatar)
			character_childadded = LocalPlayer.Character.ChildAdded:Connect(function(child)
				--if avatar_changer_used and child:GetAttribute("ItemType") then child:Destroy() end
			end)
		end
		
		LocalPlayer.CharacterAdded:Connect(function(character)
			avatar_changer_used = false
			task.spawn(change_avatar)
			character_childadded = character.ChildAdded:Connect(function(child)
				--if avatar_changer_used and child:GetAttribute("ItemType") then child:Destroy() end
			end)
		end)

		LocalPlayer.CharacterRemoving:Connect(function(character)
			if character_childadded then character_childadded:Disconnect() end
		end)

		Camera:GetPropertyChangedSignal("FieldOfView"):Connect(function()
			if Camera.FieldOfView ~= zoom_size and Camera.FieldOfView ~= fov_changer_size then
				old_fov = Camera.FieldOfView
			end
			if not (zoom and zoom_key or fov_changer) then return end 
			Camera.FieldOfView = (zoom and zoom_key and zoom_size) or (fov_changer and fov_changer_size)
		end)
	end
end

---# world tab
do
	cheat.world_builder.build_section(cheat.ui.box.world_main)
end


do
	do -- misc box (server/chat)
		local miscbox = cheat.ui.box.misc:AddTab("Misc")

		miscbox:AddButton({
			Text = 'Rejoin',
			DoubleClick = true, -- Replaces Confirm = true
			Func = function()
				if #Players:GetPlayers() <= 1 then
					LocalPlayer:Kick("\nRejoining...")
					task.wait()
					game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
				else
					pcall(game:GetService("TeleportService").TeleportToPlaceInstance, game:GetService("TeleportService"), game.PlaceId, game.JobId, LocalPlayer)
					task.wait(1)
					pcall(game:GetService("TeleportService").Teleport, game:GetService("TeleportService"), game.PlaceId, LocalPlayer)
				end
			end
		})

		miscbox:AddToggle('hide_server_info', {
			Text = 'Hide server info', 
			Default = false, 
			Callback = function(bool)
				-- game:GetService("Players").LocalPlayer.PlayerGui.ServerID.TextLabel
				local playergui = LocalPlayer.PlayerGui
				local serverinfo = _FindFirstChild(playergui, "ServerID")
				local textlabel = serverinfo and _FindFirstChild(serverinfo, "TextLabel")
				if textlabel then
					textlabel.Visible = not bool
				end
			end
		})
	end

	do -- movement
		local movebox = cheat.ui.box.movement:AddTab("Movement")

		local speedhack, speedhack_speed = false, 24

		local jumphack, jumphack_height = false, 5
		local flyhack, flyhack_key, flyhack_speed, flyhack_speed_y = false, false, 100, 200

		movebox:AddToggle('speedhack', {
			Text = 'Speedhack', 
			Default = false, 
			Callback = function(bool) speedhack = bool end
		}):AddKeyPicker('speedhack_key', {
			Default = 'V', Mode = 'Toggle', Text = 'Speedhack', SyncToggleState = false,
			Callback = function(bool)
				speedhack_key = bool
			end
		})
		movebox:AddSlider('speedhack_speed', {
			Text = 'Speedhack speed',
			Min = 24, Max = 100, Float = 0.1, Default = 24,
			Callback = function(int) speedhack_speed = int end
		})

		movebox:AddToggle('jumphack', {
			Text = 'Jumphack', 
			Default = false, 
			Callback = function(bool) jumphack = bool end
		})
		movebox:AddSlider('jumphack_height', {
			Text = 'Jumphack height', 
			Min = 1, Max = 50, Float = 0.1, Default = 15, 
			Callback = function(int) jumphack_height = int end
		})

		movebox:AddToggle('flyhack', {
			Text = 'Flyhack', 
			Default = false, 
			Callback = function(bool) flyhack = bool end
		}):AddKeyPicker('flyhack_key', {
			Default = 'X', Mode = 'Toggle', Text = 'Flyhack', SyncToggleState = false,
			Callback = function(bool)
				flyhack_key = bool
			end
		})
		
		movebox:AddSlider('flyhack_speed', {
			Text = 'Flyhack speed', 
			Min = 0, Max = 500, Float = 1, Default = 100, 
			Callback = function(int) flyhack_speed = int end
		})
		movebox:AddSlider('flyhack_speed_y', {
			Text = 'Flyhack speed Y', 
			Min = 0, Max = 500, Float = 1, Default = 200, 
			Callback = function(int) flyhack_speed_y = int end
		})

		cheat.utility.new_connection(RunService.Heartbeat, LPH_NO_VIRTUALIZE(function(delta)
			local char = LocalPlayer.Character
			local hrp = char and _FindFirstChild(char, "HumanoidRootPart")
			local hum = char and _FindFirstChildOfClass(char, "Humanoid")

			if not (hrp and hum) then return end

			local calcspeed = speedhack_speed

			if speedhack and speedhack_key then
				hum.WalkSpeed = calcspeed-- > 24 and 24 or calcspeed
			end
			if jumphack then
				hum.JumpHeight = jumphack_height
			end

			local cameralook = vector_normalize(vector_xzaxis * Camera.CFrame.LookVector)
			local direction = vector_zero
			direction = _IsKeyDown(UserInputService, Enum.KeyCode.W) and direction + cameralook or direction;
			direction = _IsKeyDown(UserInputService, Enum.KeyCode.S) and direction - cameralook or direction;
			direction = _IsKeyDown(UserInputService, Enum.KeyCode.D) and direction + vector_create(-cameralook.Z, 0, cameralook.X) or direction;
			direction = _IsKeyDown(UserInputService, Enum.KeyCode.A) and direction + vector_create(cameralook.Z, 0, -cameralook.X) or direction;
			if direction ~= vector_zero then
				direction = direction.Unit
			end
			
			if flyhack and flyhack_key then
				local ydir = vector_zero
				ydir = _IsKeyDown(UserInputService, Enum.KeyCode.Space)       and ydir + vector_yaxis or ydir;
				ydir = _IsKeyDown(UserInputService, Enum.KeyCode.LeftControl) and ydir - vector_yaxis or ydir;
				hrp.AssemblyLinearVelocity = vector_zero
				hrp.CFrame = hrp.CFrame + (vector_xzaxis * direction * flyhack_speed * delta + flyhack_speed_y * ydir * delta)
			elseif speedhack and speedhack_key then
				local hmm = direction * calcspeed
				hrp.AssemblyLinearVelocity = vector_create(hmm.X, hrp.AssemblyLinearVelocity.Y, hmm.Z)
			end
		end))
	end

	do -- antiaim
		local antibox = cheat.ui.box.movement:AddTab("Antiaim")

		local antiaim, antiaim_pitch, antiaim_pitch_value = false, false, 0
		local antiaim_yaw, antiaim_jitter, antiaim_spin = false, false, false
		local antiaim_yaw_value, antiaim_jitter_value, antiaim_spin_value = 180, 0, 0

		antibox:AddToggle('antiaim_enabled', {
			Text = 'Enabled', 
			Default = false, 
			Callback = function(bool) antiaim = bool end
		})

		antibox:AddToggle('antiaim_pitch', {
			Text = 'Pitch modifier', 
			Default = false, 
			Callback = function(bool) antiaim_pitch = bool end
		})
		antibox:AddSlider('antiaim_pitch_value', {
			Text = 'Pitch value', 
			Min = -1, Max = 1, Float = 0.05, Default = 0, 
			Callback = function(int) antiaim_pitch_value = int end
		})

		antibox:AddToggle('antiaim_yaw', {
			Text = 'Yaw modifier', 
			Default = false, 
			Callback = function(bool) antiaim_yaw = bool end
		})
		antibox:AddSlider('antiaim_yaw_value', {
			Text = 'Yaw value', 
			Min = -180, Max = 180, Float = 5, Default = 0, 
			Callback = function(int) antiaim_yaw_value = math.rad(int) end
		})

		antibox:AddToggle('antiaim_jitter', {
			Text = 'Yaw jitter', 
			Default = false, 
			Callback = function(bool) antiaim_jitter = bool end
		})
		antibox:AddSlider('antiaim_jitter_value', {
			Text = 'Jitter strength', 
			Min = 0, Max = 90, Float = 1, Default = 45, 
			Callback = function(int) antiaim_jitter_value = math.rad(int) end
		})

		antibox:AddToggle('antiaim_spin', {
			Text = 'Yaw spin', 
			Default = false, 
			Callback = function(bool) antiaim_spin = bool end
		})
		antibox:AddSlider('antiaim_spin_value', {
			Text = 'Spin speed', 
			Min = -10, Max = 10, Float = 0.1, Default = 0, 
			Callback = function(int) antiaim_spin_value = math.rad(int * 36) end
		})

		local jitter_side, jitter_timer, spin_timer = false, 0, 0
		
		cheat.utility.new_connection(RunService.Heartbeat, LPH_NO_VIRTUALIZE(function(delta)
			local char = LocalPlayer.Character
			local hrp = char and _FindFirstChild(char, "HumanoidRootPart")
			local hum = char and _FindFirstChildOfClass(char, "Humanoid")

			if not (hrp and hum) then return end

			hum.AutoRotate = not antiaim
			if antiaim then
				local _, calc_yaw, _ = Camera.CFrame:ToOrientation()

				if antiaim_pitch then
					--updatetilt_remote:FireServer(antiaim_pitch_value, 0)
				end
				if antiaim_yaw then
					calc_yaw += antiaim_yaw_value
				end
				if antiaim_jitter then
					jitter_timer += delta
					if jitter_side then
						calc_yaw += antiaim_jitter_value
					else
						calc_yaw -= antiaim_jitter_value
					end
					if jitter_timer > 1/32 then
						jitter_side = not jitter_side
						jitter_timer = jitter_timer % (1/32)
					end
				end
				if antiaim_spin then
					calc_yaw += ((tick() * antiaim_spin_value) % 1) * (math.pi * 2)
				end

				local hrp_x, _, hrp_z = hrp.CFrame:ToOrientation()
				hrp.CFrame = _CFramenew(hrp.Position) * CFrame.Angles(hrp_x, calc_yaw, hrp_z)
			end
		end))
	end
end

do
	local Camera__newindex; Camera__newindex = cheat.utility.new_meta_hook(Camera, "__newindex", newcclosure(LPH_NO_VIRTUALIZE(function(self, idx, val)
		if idx == "CFrame" then
			if aspect_ratio then
				val *= _CFramenew(
					0, 0, 0,
					aspect_ratio_x, 0, 0,
					0, aspect_ratio_y, 0,
					0, 0, 1
				)
				changed_frame = frame
			end
		end
		return Camera__newindex(self, idx, val)
	end)))
end

cheat.ui.box.themeconfig:AddToggle("show_keybinds", {Text = "show keybinds", Default = false, Callback = function(bool)
	cheat.ui.library.KeybindFrame.Visible = bool
end})

cheat.ui.thememanager:SetLibrary(cheat.ui.library)
cheat.ui.thememanager:SetOptions(cheat.ui.options, cheat.ui.toggles)
cheat.ui.thememanager:SetFolder('villosus')
cheat.ui.thememanager:ApplyToGroupbox(cheat.ui.box.themeconfig)

cheat.ui.savemanager:SetLibrary(cheat.ui.library)
cheat.ui.savemanager:SetOptions(cheat.ui.options, cheat.ui.toggles)
cheat.ui.savemanager:IgnoreThemeSettings()
cheat.ui.savemanager:SetFolder('villosus')
cheat.ui.savemanager:BuildConfigSection(cheat.ui.tabs.config)

cheat.esp_library.load()
