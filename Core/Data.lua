-- ----------------------------------------------------------------------------
-- Midnight data for Atlas addon.
-- ----------------------------------------------------------------------------

local _, private = ...
local LibStub = _G.LibStub
local BZ = Atlas_GetLocaleLibBabble("LibBabble-SubZone-3.0")
local L = LibStub("AceLocale-3.0"):GetLocale(private.addon_name)
local ALC = LibStub("AceLocale-3.0"):GetLocale("Atlas")
---@type AtlasAddon
local Atlas = LibStub("AceAddon-3.0"):GetAddon("Atlas")
---@type AtlasDataModule
local addon = Atlas:GetModule(private.module_name)

local db = {}
addon.db = db

local constants = Atlas.constants
local labelcolors = constants.colors.labels
local BLUE = labelcolors.BLUE
local GREN = labelcolors.GREN
local GREY = labelcolors.GREY
local LBLU = labelcolors.LBLU
local _RED = labelcolors._RED
local ORNG = labelcolors.ORNG
local PINK = labelcolors.PINK
local PURP = labelcolors.PURP
local WHIT = labelcolors.WHIT
local YLOW = labelcolors.YLOW
local INDENT = labelcolors.INDENT

-- Use https://wago.tools/db2/areatable for ids
local z = C_Map.GetAreaInfo
-- Use https://wago.tools/db2/JournalInstance for ids
local function i(id)
	local temp = EJ_GetInstanceInfo(id)
	return temp
end

-- local helper functions
local function getBossName(bossname, encounterID, creatureIndex)
	return Atlas:GetBossName(bossname, encounterID, creatureIndex, private.module_name)
end

local function getCreatureName(creatureName, creatureID)
	return Atlas:GetCreatureName(creatureName, creatureID)
end

local function getQuestTitlebyID(title, id)
	return Atlas:GetQuestTitlebyID(title, id)
end

local function getItemTitlebyID(title, id)
	return Atlas:GetItemTitlebyID(title, id)
end

-- local constants for easier access
local SLASH = ALC["Slash"]
local COLON = ALC["Colon"]
local COMMA = ALC["Comma"]
local L_PAREN = ALC["L-Parenthesis"]
local R_PAREN = ALC["R-Parenthesis"]
local ENTRANCE = ALC["Entrance"]
local WANDERS = ALC["Wanders"]
local UPPER = ALC["Upper"]
local CONNECTION = ALC["Connection"]
local RARE = ALC["Rare"]
local RANDOM = ALC["Random"]
local HYPHEN = ALC["Hyphen"]

db.AtlasMaps = {
	-- ///////////////////////////////////////
	-- Instances
	WindrunnerSpire = {
		ZoneName = { i(1299) },
		Location = { z(15968) },
		DungeonID = 2739,
		DungeonHeroicID = 2740,
		DungeonMythicID = 2743,
		WorldMapID = 2492,
		JournalInstanceID = 1299,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Emberdawn", 2655),              2655 },
		{ WHIT.." 2) "..getBossName("Derelict Duo", 2656),           2656 },
		{ WHIT..INDENT..getBossName("Kalis", 2656, 1),               2656 },
		{ WHIT..INDENT..getBossName("Latch", 2656, 2),               2656 },
		{ WHIT.." 3) "..getBossName("Commander Kroluk", 2657),       2657 },
		{ WHIT..INDENT..getBossName("Phantasmal Mystic", 2657, 2),   2657 },
		{ WHIT..INDENT..getBossName("Spectral Axethrower", 2657, 3), 2657 },
		{ WHIT..INDENT..getBossName("Haunting Grunt", 2657, 4),      2657 },
		{ WHIT.." 4) "..getBossName("The Restless Heart", 2658),     2658 },
	},
	MagistersTerraceMidnight = {
		ZoneName = { i(1300) },
		Location = { z(15968) },
		DungeonID = 3085,
		DungeonHeroicID = 3086,
		DungeonMythicID = 3087,
		WorldMapID = 2511,
		JournalInstanceID = 1300,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Arcanotron Custos", 2659), 2659 },
		{ WHIT.." 2) "..getBossName("Seranel Sunlash", 2661),   2661 },
		{ WHIT.." 3) "..getBossName("Gemellus", 2660),          2660 },
		{ WHIT.." 4) "..getBossName("Degentrius", 2662),        2662 },
	},
	MurderRow = {
		ZoneName = { i(1304) },
		Location = { z(15969) },
		DungeonID = 3090,
		DungeonHeroicID = 3091,
		DungeonMythicID = 3092,
		WorldMapID = 2433,
		JournalInstanceID = 1304,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Kystia Manaheart", 2679),        2679 },
		{ WHIT..INDENT..getBossName("Nibbles", 2679, 2),              2679 },
		{ WHIT.." 2) "..getBossName("Zaen Bladesorrow", 2680),        2680 },
		{ WHIT..INDENT..getBossName("Forbidden Freight", 2680, 2),    2680 },
		{ WHIT.." 3) "..getBossName("Xathuux the Annihilator", 2681), 2681 },
		{ WHIT.." 4) "..getBossName("Lithiel Cinderfury", 2682),      2682 },
		{ WHIT..INDENT..getBossName("Furious Vilefiend", 2682, 2),    2682 },
		{ WHIT..INDENT..getBossName("Wild Imp", 2682, 3),             2682 },
		{ WHIT..INDENT..getBossName("Infernal", 2682, 4),             2682 },
	},
	DenOfNalorakk = {
		ZoneName = { i(1311) },
		Location = { z(15947) },
		DungeonID = 3051,
		DungeonHeroicID = 3052,
		DungeonMythicID = 3053,
		WorldMapID = 2513,
		JournalInstanceID = 1311,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("The Hoardmonger", 2776),         2776 },
		{ WHIT..INDENT..getBossName("Rotten Mushroom", 2776, 2),      2776 },
		{ WHIT.." 2) "..getBossName("Sentinel of Winter", 2777),      2777 },
		{ WHIT..INDENT..getBossName("Fractured Shivercore", 2777, 2), 2777 },
		{ WHIT.." 3) "..getBossName("Nalorakk", 2778),                2778 },
		{ WHIT..INDENT..getBossName("Zul'jarra", 2778, 2),            2778 },
	},
	MaisaraCaverns = {
		ZoneName = { i(1315) },
		Location = { z(15947) },
		DungeonID = 3097,
		DungeonHeroicID = 3100,
		DungeonMythicID = 3099,
		WorldMapID = 2501,
		JournalInstanceID = 1315,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Muro'jin and Nekraxx", 2810),     2810 },
		{ WHIT..INDENT..getBossName("Muro'jin", 2810, 1),              2810 },
		{ WHIT..INDENT..getBossName("Nekraxx", 2810, 2),               2810 },
		{ WHIT.." 2) "..getBossName("Vordaza", 2811),                  2811 },
		{ WHIT..INDENT..getBossName("Unstable Phantom", 2811, 2),      2811 },
		{ WHIT.." 3) "..getBossName("Rak'tul, Vessel of Souls", 2812), 2812 },
		{ WHIT..INDENT..getBossName("Soulbind Totem", 2812, 2),        2812 },
		{ WHIT..INDENT..getBossName("Lost Soul", 2812, 3),             2812 },
		{ WHIT..INDENT..getBossName("Malignant Soul", 2812, 4),        2812 },
	},
	BlindingVale = {
		ZoneName = { i(1309) },
		Location = { z(15355) },
		DungeonID = 3102,
		DungeonHeroicID = 3105,
		DungeonMythicID = 3104,
		WorldMapID = 2500,
		JournalInstanceID = 1309,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Lightblossom Trinity", 2769),   2769 },
		{ WHIT..INDENT..getBossName("Meittik", 2769, 1),             2769 },
		{ WHIT..INDENT..getBossName("Lekshi", 2769, 2),              2769 },
		{ WHIT..INDENT..getBossName("Kezkitt", 2769, 3),             2769 },
		{ WHIT..INDENT..getBossName("Lightblossom", 2769, 4),        2769 },
		{ WHIT.." 2) "..getBossName("Ikuzz the Light Hunter", 2770), 2770 },
		{ WHIT..INDENT..getBossName("Bloodthorn Roots", 2770, 2),    2770 },
		{ WHIT.." 3) "..getBossName("Lightwarden Ruia", 2771),       2771 },
		{ WHIT.." 4) "..getBossName("Ziekket", 2772),                2772 },
		{ WHIT..INDENT..getBossName("Lightspawn Lasher", 2772, 2),   2772 },
	},
	NexusPointXenas = {
		ZoneName = { i(1316) },
		Location = { z(15458) },
		DungeonID = 3056,
		DungeonHeroicID = 3057,
		DungeonMythicID = 3058,
		WorldMapID = 2556,
		JournalInstanceID = 1316,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Chief Corewright Kasreth", 2813), 2813 },
		{ WHIT.." 2) "..getBossName("Corewarden Nysarra", 2814),       2814 },
		{ WHIT..INDENT..getBossName("Grand Nullifier", 2814, 2),       2814 },
		{ WHIT..INDENT..getBossName("Dreadflail", 2814, 3),            2814 },
		{ WHIT.." 3) "..getBossName("Lothraxion", 2815),               2815 },
		{ WHIT..INDENT..getBossName("Fractured Image", 2815, 2),       2815 },
	},
	VoidscarArena = {
		ZoneName = { i(1313) },
		Location = { z(15458) },
		DungeonID = 3106,
		DungeonHeroicID = 3109,
		DungeonMythicID = 3108,
		WorldMapID = 2572,
		JournalInstanceID = 1313,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Taz'Rah", 2791),  2791 },
		{ WHIT.." 2) "..getBossName("Atroxus", 2792),  2792 },
		{ WHIT.." 3) "..getBossName("Charonus", 2793), 2793 },
	},
	AltarOfFangs = {
		ZoneName = { i(1322) },
		Location = { z(16365) },
		DungeonID = 3191,
		DungeonHeroicID = 3192,
		DungeonMythicID = 3193,
		WorldMapID = 2588,
		JournalInstanceID = 1322,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Rav'i", 2878),             2878 },
		{ WHIT.." 2) "..getBossName("The Writhing Coil", 2879), 2879 },
		{ WHIT.." 3) "..getBossName("Zul'jan", 2880),           2880 },
	},
	VoidspireA = {
		ZoneName = { i(1307)..ALC["MapA"] },
		Location = { z(15458) },
		DungeonID = 3094,
		DungeonHeroicID = 3161,
		DungeonMythicID = 3162,
		WorldMapID = 2529,
		JournalInstanceID = 1307,
		Module = "Atlas_Midnight",
		NextMap = "VoidspireB",
		{ WHIT.." 1) "..getBossName("Imperator Averzian", 2733),            2733 },
		{ WHIT..INDENT..getBossName("Abyssal Voidshaper", 2733, 2),         2733 },
		{ WHIT..INDENT..getBossName("Voidmaw", 2733, 3),                    2733 },
		{ WHIT..INDENT..getBossName("Shadowguard Stalwart", 2733, 4),       2733 },
		{ WHIT..INDENT..getBossName("Obscurion Endwalker", 2733, 5),        2733 },
		{ WHIT..INDENT..getBossName("Abyssal Malus", 2733, 6),              2733 },
		{ WHIT..INDENT..getBossName("Voidbound Annihilator", 2733, 7),      2733 },
		{ WHIT.." 2) "..getBossName("Vorasius", 2734),                      2734 },
		{ WHIT..INDENT..getBossName("Blistercreep", 2734, 2),               2734 },
		{ WHIT.." 3) "..getBossName("Fallen-King Salhadaar", 2736),         2736 },
		{ WHIT..INDENT..getBossName("Concentrated Void", 2736, 2),          2736 },
		{ WHIT..INDENT..getBossName("Fractured Image", 2736, 3),            2736 },
		{ WHIT..INDENT..getBossName("Enduring Void", 2736, 4),              2736 },
		{ WHIT.." 4) "..getBossName("Vaelgor & Ezzorak", 2735),             2735 },
		{ WHIT..INDENT..getBossName("Vaelgor", 2735, 1),                    2735 },
		{ WHIT..INDENT..getBossName("Ezzorak", 2735, 2),                    2735 },
		{ WHIT.." 5) "..getBossName("Lightblinded Vanguard", 2737),         2737 },
		{ WHIT..INDENT..getBossName("War Chaplain Senn", 2737, 1),          2737 },
		{ WHIT..INDENT..getBossName("General Amias Bellamy", 2737, 2),      2737 },
		{ WHIT..INDENT..getBossName("Commander Venel Lightblood", 2737, 3), 2737 },
	},
	VoidspireB = {
		ZoneName = { i(1307)..ALC["MapB"] },
		Location = { z(15458) },
		DungeonID = 3094,
		DungeonHeroicID = 3161,
		DungeonMythicID = 3162,
		-- WorldMapID = 2539, -- Causes an error for some reason
		JournalInstanceID = 1307,
		Module = "Atlas_Midnight",
		PrevMap = "VoidspireA",
		{ WHIT.." 6) "..getBossName("Crown of the Cosmos", 2738),   2738 },
		{ WHIT..INDENT..getBossName("Alleria Windrunner", 2738, 1), 2738 },
		{ WHIT..INDENT..getBossName("Morium", 2738, 2),             2738 },
		{ WHIT..INDENT..getBossName("Demiar", 2738, 3),             2738 },
		{ WHIT..INDENT..getBossName("Vorelus", 2738, 4),            2738 },
	},
	Dreamrift = {
		ZoneName = { i(1314) },
		Location = { z(15355) },
		DungeonID = 3165,
		DungeonHeroicID = 3166,
		DungeonMythicID = 3167,
		WorldMapID = 2531,
		JournalInstanceID = 1314,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Chimaerus the Undreamt God", 2795), 2795 },
		{ WHIT..INDENT..getBossName("Colossal Horror", 2795, 2),         2795 },
		{ WHIT..INDENT..getBossName("Haunting Essence", 2795, 3),        2795 },
		{ WHIT..INDENT..getBossName("Swarming Shade", 2795, 4),          2795 },
	},
	MarchOnQuelDanas = {
		ZoneName = { i(1308) },
		Location = { z(15968) },
		DungeonID = 3095,
		DungeonHeroicID = 3163,
		DungeonMythicID = 3164,
		WorldMapID = 2533,
		JournalInstanceID = 1308,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Belo'ren, Child of Al'ar", 2739), 2739 },
		{ WHIT..INDENT..getBossName("Light Ember", 2739, 2),           2739 },
		{ WHIT..INDENT..getBossName("Void Ember", 2739, 3),            2739 },
		{ WHIT.." 2) "..getBossName("Midnight Falls", 2740),           2740 },
		{ WHIT..INDENT..getBossName("L'ura", 2740, 1),                 2740 },
		{ WHIT..INDENT..getBossName("Midnight Crystal", 2740, 2),      2740 },
		{ WHIT..INDENT..getBossName("Dusk Crystal", 2740, 3),          2740 },
		{ WHIT..INDENT..getBossName("Dawn Crystal", 2740, 4),          2740 },
	},
	Sporefall = {
		ZoneName = { i(1305) },
		Location = { z(15355) },
		DungeonID = 3214,
		DungeonHeroicID = 3265,
		DungeonMythicID = 3266,
		WorldMapID = 2427,
		JournalInstanceID = 1305,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Rotmire", 2711),       2711 },
		{ WHIT..INDENT..getBossName("Sporecap", 2711, 2),   2711 },
		{ WHIT..INDENT..getBossName("Shroomling", 2711, 3), 2711 },
		{ WHIT..INDENT..getBossName("Fungling", 2711, 4),   2711 },
	},
	VenomousAbyss = {
		ZoneName = { i(1320) },
		Location = { z(16365) },
		DungeonID = 3313,
		DungeonHeroicID = 3311,
		DungeonMythicID = 3312,
		WorldMapID = 2606,
		JournalInstanceID = 1320,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Nek'zali the Soulcoiler", 2888),   2888 },
		{ WHIT..INDENT..getBossName("Raised Amani", 2888, 2),           2888 },
		{ WHIT..INDENT..getBossName("Latent Cultist", 2888, 3),         2888 },
		{ WHIT..INDENT..getBossName("Echo of Jawae", 2888, 4),          2888 },
		{ WHIT.." 2) "..getBossName("Entombed Sentinels", 2874),        2874 },
		{ WHIT..INDENT..getBossName("Breath of Ula'tek", 2874, 1),      2874 },
		{ WHIT..INDENT..getBossName("Blood of Ula'tek", 2874, 2),       2874 },
		{ WHIT.." 3) "..getBossName("The Lost Explorers", 2894),        2894 },
		{ WHIT..INDENT..getBossName("Mor'zahi", 2894, 1),               2894 },
		{ WHIT..INDENT..getBossName("Scrollsage Iku", 2894, 2),         2894 },
		{ WHIT..INDENT..getBossName("First Mate Nama", 2894, 3),        2894 },
		{ WHIT..INDENT..getBossName("Trader Gebbo", 2894, 4),           2894 },
		{ WHIT.." 4) "..getBossName("Vashnik the Malignant", 2882),     2882 },
		{ WHIT..INDENT..getBossName("Clotting Venom", 2882, 2),         2882 },
		{ WHIT..INDENT..getBossName("Shrouded Venom", 2882, 3),         2882 },
		{ WHIT..INDENT..getBossName("Burning Venom", 2882, 4),          2882 },
		{ WHIT.." 5) "..getBossName("Sszorak", 2871),                   2871 },
		{ WHIT.." 6) "..getBossName("The Twin Fangs", 2887),            2887 },
		{ WHIT..INDENT..getBossName("Vexhul", 2887, 1),                 2887 },
		{ WHIT..INDENT..getBossName("Ithraz", 2887, 2),                 2887 },
		{ WHIT..INDENT..getBossName("Spawn of Vexhul", 2887, 3),        2887 },
		{ WHIT..INDENT..getBossName("Barbed Bulwark", 2887, 4),         2887 },
		{ WHIT..INDENT..getBossName("Broodling of Ithraz", 2887, 5),    2887 },
		{ WHIT.." 7) "..getBossName("The Coiled Altar", 2883),          2883 },
		{ WHIT..INDENT..getBossName("Zul'jan", 2883, 1),                2883 },
		{ WHIT..INDENT..getBossName("Hex Lord Malacrass", 2883, 2),     2883 },
		{ WHIT..INDENT..getBossName("Manifestation of Dread", 2883, 3), 2883 },
		{ WHIT..INDENT..getBossName("Spiteful Soulcoiler", 2883, 4),    2883 },
		{ WHIT..INDENT..getBossName("Fragment of Malacrass", 2883, 5),  2883 },
		{ WHIT.." 8) "..getBossName("Ula'tek", 2895),                   2895 },
		{ WHIT..INDENT..getBossName("Gore Rattle", 2895, 2),            2895 },
		{ WHIT..INDENT..getBossName("Blightscale Rawling", 2895, 3),    2895 },
		{ WHIT..INDENT..getBossName("Blightscale Viper", 2895, 4),      2895 },
		{ WHIT..INDENT..getBossName("Doomscale Warden", 2895, 5),       2895 },
		{ WHIT..INDENT..getBossName("Blightscale Wretch", 2895, 6),     2895 },
		{ WHIT..INDENT..getBossName("Blightscale Shrieker", 2895, 7),   2895 },
		{ WHIT..INDENT..getBossName("Blightscale Spawn", 2895, 8),      2895 },
		{ WHIT..INDENT..getBossName("Blightscale Clutch", 2895, 9),     2895 },
		{ WHIT..INDENT..getBossName("Slithering Clutch", 2895, 10),     2895 },
	},
	TideboundGrotto = {
		ZoneName = { i(1317) },
		Location = { z(16365) },
		DungeonID = 3277,
		DungeonHeroicID = 3360,
		DungeonMythicID = 3361,
		WorldMapID = 2632,
		JournalInstanceID = 1317,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Nymrissa Wavecaller", 2849),      2849 },
		{ WHIT..INDENT..getBossName("Bubblefin Shorerunner", 2849, 2), 2849 },
		{ WHIT..INDENT..getBossName("Bubblefin Frostscale", 2849, 3),  2849 },
		{ WHIT..INDENT..getBossName("Bubblefin Berserker", 2849, 4),   2849 },
	},
	TheUnbindingOfKithix = {
		ZoneName = { i(1324) },
		Location = { z(16365) },
		DungeonID = 3262,
		DungeonHeroicID = 3396,
		DungeonMythicID = 3397,
		WorldMapID = 2669,
		JournalInstanceID = 1324,
		Module = "Atlas_Midnight",
		{ WHIT.." 1) "..getBossName("Kith'ix", 2896),          2896 },
		{ WHIT..INDENT..getBossName("Venomous Hulk", 2896, 2), 2896 },
		{ WHIT..INDENT..getBossName("Voidweaver", 2896, 3),    2896 },
	},
}

--[[ /////////////////////////////////////////
 Atlas Map NPC Description Data
 zoneID = {
	{ ID or letter mark, encounterID or customizedID, x, y, color of the letter mark };
	{ "A", 10001, 241, 460 };
	{ 1, 1694, 373, 339 };
 };
/////////////////////////////////////////////]]
db.AtlasMaps_NPC_DB = {
	--[[ WindrunnerSpire = {
		{ 1, 2655, 0, 0 },
		{ 2, 2656, 0, 0 },
		{ 3, 2657, 0, 0 },
		{ 4, 2658, 0, 0 },
	}, ]]
	MagistersTerraceMidnight = {
		{ 1, 2659, 252, 244 },
		{ 2, 2661, 281, 180 },
		{ 3, 2660, 202, 319 },
		{ 4, 2662, 184, 352 },
	},
	MurderRow = {
		{ 1, 2679, 158, 280 },
		{ 2, 2680, 83,  238 },
		{ 3, 2681, 319, 471 },
		{ 4, 2682, 246, 76 },
	},
	DenOfNalorakk = {
		{ 1, 2776, 242, 407 },
		{ 2, 2777, 231, 251 },
		{ 3, 2778, 62,  58 },
	},
	MaisaraCaverns = {
		{ 1, 2810, 210, 373 },
		{ 2, 2811, 407, 320 },
		{ 3, 2812, 407, 60 },
	},
	BlindingVale = {
		{ 1, 2769, 220, 159 },
		{ 2, 2770, 221, 300 },
		{ 3, 2771, 441, 236 },
		{ 4, 2772, 151, 265 },
	},
	NexusPointXenas = {
		{ 1, 2813, 72,  192 },
		{ 2, 2814, 426, 197 },
		{ 3, 2815, 247, 165 },
	},
	VoidscarArena = {
		{ 1, 2791, 249, 351 },
		{ 2, 2792, 247, 240 },
		{ 3, 2793, 247, 94 },
	},
	AltarOfFangs = {
		{ 1, 2878, 251, 230 },
		{ 2, 2879, 331, 366 },
		{ 3, 2880, 252, 287 },
	},
	VoidspireA = {
		{ 1, 2733, 153, 358 },
		{ 2, 2734, 175, 185 },
		{ 3, 2736, 357, 402 },
		{ 4, 2735, 277, 240 },
		{ 5, 2737, 441, 85 },
	},
	--[[ VoidspireB = {
		{ 6, 2738, 0,   0 },
	}, ]]
	Dreamrift = {
		{ 1, 2795, 258, 348 },
	},
	MarchOnQuelDanas = {
		{ 1, 2739, 265, 232 },
		{ 2, 2740, 264, 99 },
	},
	Sporefall = {
		{ 1, 2711, 294, 266 },
	},
	VenomousAbyss = {
		{ 1, 2888, 276, 427 },
		{ 2, 2874, 375, 291 },
		{ 3, 2894, 149, 295 },
		{ 4, 2882, 338, 356 },
		{ 5, 2871, 166, 379 },
		{ 6, 2887, 276, 298 },
		{ 7, 2883, 275, 170 },
		{ 8, 2895, 276, 63 },
	},
	TideboundGrotto = {
		{ 1, 2849, 274, 315 },
	},
	TheUnbindingOfKithix = {
		{ 1, 2896, 181, 168 },
	},
}

--[[
	AssocDefaults{}

	Default map to be auto-selected when no SubZone data is available.

	For example, "Dire Maul" has a subzone called "Warpwood Quarter" located in East Dirl Maul, however, there are also
	some areas which have not been named with any subzone, and we would like to pick a proper default map in this condition.

	Define this table entries only when the instance has multiple maps.

	Table index is zone name, it need to be localized value, but we will handle the localization with BabbleSubZone library.
	The table value is map's key-name.
]]
db.AssocDefaults = {
	--	[BZ["Black Rook Hold"]] = 		"BlackRookHoldA",
}

--[[
	SubZoneData{}

	Define SubZone data for default map to be selected for instance which has multiple maps.
	Subzone data should be able to be pulled out from WMOAreaTable for indoor areas, or from AreaTable for outdoor areas.

	Array Syntax:
	["localized zone name"] = {
		["atlas map name"] = {
			["localized subzone name 1"],
			["localized subzone name 2"],
		},
	},
]]
db.SubZoneData = {
	--	[BZ["Trial of Valor"]] = {
	--		["TrialofValorA"] = {
	--
	--		},
	--		["TrialofValorB"] = {
	--
	--		},
	--	},
}

--[[
	OutdoorZoneToAtlas{}

	Maps to auto-select to from outdoor zones.

	Table index is sub-zone name, it need to be localized value, but we will handle
	the localization with BabbleSubZone library.
	The table value is map's key-name.

	Duplicates are commented out.
	Not for localization.
]]
db.OutdoorZoneToAtlas = {
	--	[BZ["Dalaran"]] = 			"AssaultonVioletHold",
}

db.EntToInstMatches = {
	--	["TheNightholdEnt"] = 			{"TheNightholdA", "TheNightholdB", "TheNightholdC", "TheNightholdD", "TheNightholdE", "TheNightholdF", "TheNightholdG" },
}

db.InstToEntMatches = {
	--	["TheArcway"] = 			{"TheArcwayEnt"},
}

db.MapSeries = {
	["VoidspireA"] = { "VoidspireA", "VoidspireB" },
	["VoidspireB"] = { "VoidspireA", "VoidspireB" },
}

db.SubZoneAssoc = {
	--	["BlackRookHoldA"] = 			BZ["Black Rook Hold"],
}

db.DropDownLayouts_Order = {
	[ATLAS_DDL_CONTINENT] = {
		ATLAS_DDL_CONTINENT_QUELTHALAS,
	},
	[ATLAS_DDL_LEVEL] = {
		ATLAS_DDL_LEVEL_80TO90,
	},
	[ATLAS_DDL_EXPANSION] = {
		ATLAS_DDL_EXPANSION_MIDNIGHT,
	},
	[ATLAS_DDL_PARTYSIZE] = {
		ATLAS_DDL_PARTYSIZE_5,
		ATLAS_DDL_PARTYSIZE_10,
		ATLAS_DDL_PARTYSIZE_20TO40,
	},
	[ATLAS_DDL_TYPE] = {
		ATLAS_DDL_TYPE_INSTANCE,
	},
}
db.DropDownLayouts = {
	[ATLAS_DDL_CONTINENT] = {
		[ATLAS_DDL_CONTINENT_QUELTHALAS] = {
			"WindrunnerSpire",
			"MagistersTerraceMidnight",
			"MurderRow",
			"DenOfNalorakk",
			"MaisaraCaverns",
			"BlindingVale",
			"NexusPointXenas",
			"VoidscarArena",
			"AltarOfFangs",
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		}
	},
	[ATLAS_DDL_EXPANSION] = {
		[ATLAS_DDL_EXPANSION_MIDNIGHT] = {
			"WindrunnerSpire",
			"MagistersTerraceMidnight",
			"MurderRow",
			"DenOfNalorakk",
			"MaisaraCaverns",
			"BlindingVale",
			"NexusPointXenas",
			"VoidscarArena",
			"AltarOfFangs",
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		},
	},
	[ATLAS_DDL_LEVEL] = {
		[ATLAS_DDL_LEVEL_80TO90] = {
			"WindrunnerSpire",
			"MagistersTerraceMidnight",
			"MurderRow",
			"DenOfNalorakk",
			"MaisaraCaverns",
			"BlindingVale",
			"NexusPointXenas",
			"VoidscarArena",
			"AltarOfFangs",
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		},
	},
	[ATLAS_DDL_PARTYSIZE] = {
		[ATLAS_DDL_PARTYSIZE_5] = {
			"WindrunnerSpire",
			"MagistersTerraceMidnight",
			"MurderRow",
			"DenOfNalorakk",
			"MaisaraCaverns",
			"BlindingVale",
			"NexusPointXenas",
			"VoidscarArena",
			"AltarOfFangs",
		},
		[ATLAS_DDL_PARTYSIZE_10] = {
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		},
		[ATLAS_DDL_PARTYSIZE_20TO40] = {
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		},
	},
	[ATLAS_DDL_TYPE] = {
		[ATLAS_DDL_TYPE_INSTANCE] = {
			"WindrunnerSpire",
			"MagistersTerraceMidnight",
			"MurderRow",
			"DenOfNalorakk",
			"MaisaraCaverns",
			"BlindingVale",
			"NexusPointXenas",
			"VoidscarArena",
			"AltarOfFangs",
			"VoidspireA",
			"VoidspireB",
			"Dreamrift",
			"MarchOnQuelDanas",
			"Sporefall",
			"VenomousAbyss",
			"TideboundGrotto",
			"TheUnbindingOfKithix",
		},
	},
}
