--====================================================
-- SILLY GUI v4.0
-- TWISTED LABS UPDATE
--
-- DANDY'S WORLD
-- DOGMA
-- SEASONAL TABS
-- PLAYERS ESP
-- FULLBRIGHT
--====================================================

--====================================================
-- SERVICES
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

--====================================================
-- CONFIGURATION
--====================================================

local VERSION = "4.0"

local BUTTON_HEIGHT = 43
local TEXT_SIZE = 12

--====================================================
-- COLORS
--====================================================

local Colors = {

	Background = Color3.fromRGB(27, 27, 37),
	Panel = Color3.fromRGB(38, 38, 52),
	Sidebar = Color3.fromRGB(33, 33, 47),

	Accent = Color3.fromRGB(255, 150, 215),

	Inactive = Color3.fromRGB(60, 60, 80),
	On = Color3.fromRGB(40, 160, 90),
	Off = Color3.fromRGB(155, 55, 65),

	-- GARDENVIEW

	Twisted = Color3.fromRGB(255, 45, 45),
	Generator = Color3.fromRGB(255, 255, 0),
	DualGenerator = Color3.fromRGB(255, 140, 0),
	StarPillow = Color3.fromRGB(170, 65, 255),

	Bandage = Color3.fromRGB(120, 255, 160),
	HealthKit = Color3.fromRGB(255, 65, 85),
	ResearchCapsule = Color3.fromRGB(100, 200, 255),

	PlayersDandy = Color3.fromRGB(0, 255, 180),

	-- LABS

	IchorlingCage = Color3.fromRGB(175, 75, 255),
	PowerBox = Color3.fromRGB(50, 130, 255),

	-- NEW TWISTED LABS ESPS

	TwistedDessa = Color3.fromRGB(255, 100, 210),
	TwistedDioda = Color3.fromRGB(80, 225, 255),

	-- CHRISTMAS

	BlueBobette = Color3.fromRGB(65, 185, 255),
	CoalSatchel = Color3.fromRGB(120, 120, 140),
	Ornament = Color3.fromRGB(0, 255, 255),
	Present = Color3.fromRGB(255, 75, 100),
	ChristmasTree = Color3.fromRGB(50, 255, 100),

	-- DOGMA

	Watcher = Color3.fromRGB(255, 55, 55),
	SapienMoze = Color3.fromRGB(255, 145, 40),
	ReflectedIco = Color3.fromRGB(175, 85, 255),
	SapienIco = Color3.fromRGB(225, 100, 255),

	Nix = Color3.fromRGB(70, 230, 255),
	Mine = Color3.fromRGB(255, 245, 65),
	Key = Color3.fromRGB(255, 190, 45),
	Coin = Color3.fromRGB(65, 255, 115),
	Heart = Color3.fromRGB(255, 95, 165),

	PlayersDOGMA = Color3.fromRGB(0, 255, 180)

}

--====================================================
-- ESP CATEGORIES
--====================================================

local Categories = {

	Gardenview = {

		"Twisted",
		"Generator",
		"DualGenerator",
		"StarPillow",

		"Bandage",
		"HealthKit",
		"ResearchCapsule",

		"PlayersDandy"

	},

	Labs = {

		"IchorlingCage",
		"PowerBox",

		-- NEW LABS ESPS

		"TwistedDessa",
		"TwistedDioda"

	},

	Christmas = {

		"BlueBobette",
		"CoalSatchel",
		"Ornament",
		"Present",
		"ChristmasTree"

	},

	Easter = {},

	Summer = {},

	Halloween = {},

	DOGMA = {

		"Watcher",
		"SapienMoze",
		"ReflectedIco",
		"SapienIco",

		"Nix",
		"Mine",
		"Key",
		"Coin",
		"Heart",

		"PlayersDOGMA"

	}

}

--====================================================
-- DISPLAY NAMES
--====================================================

local DisplayNames = {

	DualGenerator = "Dual Generator",
	StarPillow = "Star Pillow",

	ResearchCapsule = "Research Capsule",

	IchorlingCage = "Ichorling Cage",
	PowerBox = "Power Box",

	TwistedDessa = "Twisted Dessa",
	TwistedDioda = "Twisted Dioda",

	BlueBobette = "Blue Bobette",
	CoalSatchel = "Coal Satchel",

	ChristmasTree = "Christmas Tree",

	PlayersDandy = "Players",
	PlayersDOGMA = "Players"

}

--====================================================
-- EXACT OBJECT NAMES
--====================================================

local ExactObjects = {

	Bandage = "Bandage",
	HealthKit = "HealthKit",
	ResearchCapsule = "ResearchCapsule",

	IchorlingCage = "IchorlingCage",
	PowerBox = "PowerBox",

	-- NEW TWISTED LABS OBJECTS

	TwistedDessa = "TwistedDessa",
	TwistedDioda = "TwistedDioda
