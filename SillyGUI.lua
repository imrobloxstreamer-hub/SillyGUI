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
	TwistedDioda = "TwistedDioda",

	-- CHRISTMAS

	BlueBobette = "BlueBobette",
	CoalSatchel = "CoalSatchel",

	Ornament = "OrnamentCollectibleItem",

	Present = "Present",
	ChristmasTree = "Christmas26GiftTree",

	-- DOGMA

	Watcher = "Watcher",
	SapienMoze = "SapienMoze",
	ReflectedIco = "ReflectedIco",
	SapienIco = "SapienIco",

	Nix = "Nix",
	Mine = "Mine",
	Key = "Key",
	Coin = "Coin",
	Heart = "Heart"

}

local ExactLookup = {}

for Category, ObjectName in pairs(ExactObjects) do

	ExactLookup[ObjectName] = Category

end

--====================================================
-- REMOVE OLD GUI
--====================================================

local OldGUI = PlayerGui:FindFirstChild("SillyGUI")

if OldGUI then
	OldGUI:Destroy()
end

--====================================================
-- UI HELPERS
--====================================================

local function Round(Object, Radius)

	local Corner = Instance.new("UICorner")

	Corner.CornerRadius = UDim.new(0, Radius)
	Corner.Parent = Object

end

local function MakeButton(Name, Text, Parent, Color)

	local Button = Instance.new("TextButton")

	Button.Name = Name
	Button.Text = Text

	Button.BackgroundColor3 = Color
	Button.TextColor3 = Color3.new(1, 1, 1)

	Button.Font = Enum.Font.GothamBold
	Button.TextSize = TEXT_SIZE

	Button.BorderSizePixel = 0
	Button.AutoButtonColor = true

	Button.Parent = Parent

	Round(Button, 9)

	return Button

end

local function UpdateButton(Button, Enabled, Name)

	Button.Text = Name .. (Enabled and ": ON" or ": OFF")

	Button.BackgroundColor3 =
		Enabled and Colors.On or Colors.Off

end

local function MakeLabel(Name, Text, Parent)

	local Label = Instance.new("TextLabel")

	Label.Name = Name
	Label.Size = UDim2.new(1, -12, 0, 35)

	Label.BackgroundTransparency = 1

	Label.Text = Text
	Label.TextColor3 = Colors.Accent

	Label.TextWrapped = true

	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 17

	Label.Parent = Parent

	return Label

end

--====================================================
-- SCREEN GUI
--====================================================

local ScreenGui = Instance.new("ScreenGui")

ScreenGui.Name = "SillyGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 100

ScreenGui.Parent = PlayerGui

--====================================================
-- OPEN BUTTON
--====================================================

local OpenButton = MakeButton(
	"OpenButton",
	"Open Silly GUI",
	ScreenGui,
	Colors.Panel
)

OpenButton.Size = UDim2.fromOffset(155, 44)

OpenButton.Position =
	UDim2.new(0, 15, 0.5, -22)

local OpenStroke = Instance.new("UIStroke")

OpenStroke.Color = Colors.Accent
OpenStroke.Thickness = 1.5

OpenStroke.Parent = OpenButton

--====================================================
-- MAIN WINDOW
--====================================================

local MainFrame = Instance.new("Frame")

MainFrame.Name = "MainFrame"

MainFrame.Size = UDim2.fromOffset(440, 520)

MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)

MainFrame.Position =
	UDim2.fromScale(0.5, 0.5)

MainFrame.BackgroundColor3 = Colors.Background

MainFrame.BorderSizePixel = 0

MainFrame.Visible = false
MainFrame.Active = true

MainFrame.Parent = ScreenGui

Round(MainFrame, 14)

local MainStroke = Instance.new("UIStroke")

MainStroke.Color = Colors.Accent
MainStroke.Thickness = 2

MainStroke.Parent = MainFrame

--====================================================
-- RESPONSIVE SCALING
--====================================================

local WindowScale = Instance.new("UIScale")

WindowScale.Parent = MainFrame

local function UpdateWindowScale()

	local Camera = Workspace.CurrentCamera

	if not Camera then
		return
	end

	local Viewport = Camera.ViewportSize

	local XScale = (Viewport.X - 24) / 440
	local YScale = (Viewport.Y - 24) / 520

	WindowScale.Scale = math.clamp(
		math.min(XScale, YScale, 1),
		0.45,
		1
	)

end

local CameraConnection

local function ConnectCamera()

	if CameraConnection then
		CameraConnection:Disconnect()
	end

	local Camera = Workspace.CurrentCamera

	if Camera then

		CameraConnection =
			Camera:GetPropertyChangedSignal(
				"ViewportSize"
			):Connect(UpdateWindowScale)

	end

	UpdateWindowScale()

end

Workspace:GetPropertyChangedSignal(
	"CurrentCamera"
):Connect(ConnectCamera)

ConnectCamera()

--====================================================
-- TITLE
--====================================================

local Title = MakeLabel(
	"Title",
	"!! SILLY GUI !!",
	MainFrame
)

Title.Size = UDim2.new(1, -65, 0, 50)
Title.Position = UDim2.new(0, 12, 0, 0)

Title.TextSize = 23
Title.Active = true

--====================================================
-- CLOSE BUTTON
--====================================================

local CloseButton = MakeButton(
	"CloseButton",
	"X",
	MainFrame,
	Color3.fromRGB(200, 55, 65)
)

CloseButton.Size = UDim2.fromOffset(34, 34)

CloseButton.Position =
	UDim2.new(1, -42, 0, 8)

CloseButton.TextSize = 18

OpenButton.Activated:Connect(function()

	MainFrame.Visible = true
	OpenButton.Visible = false

end)

CloseButton.Activated:Connect(function()

	MainFrame.Visible = false
	OpenButton.Visible = true

end)

--====================================================
-- DRAGGABLE GUI
--====================================================

local Dragging = false

local DragStart
local StartPosition
local ActiveInput

Title.InputBegan:Connect(function(Input)

	if Input.UserInputType == Enum.UserInputType.MouseButton1
		or Input.UserInputType == Enum.UserInputType.Touch then

		Dragging = true

		DragStart = Input.Position

		StartPosition = MainFrame.Position

		ActiveInput = Input

	end

end)

UIS.InputChanged:Connect(function(Input)

	if not Dragging then
		return
	end

	if Input.UserInputType == Enum.UserInputType.MouseMovement
		or Input == ActiveInput then

		local Delta = Input.Position - DragStart

		local Scale = WindowScale.Scale

		MainFrame.Position = UDim2.new(

			StartPosition.X.Scale,
			StartPosition.X.Offset + Delta.X / Scale,

			StartPosition.Y.Scale,
			StartPosition.Y.Offset + Delta.Y / Scale

		)

	end

end)

UIS.InputEnded:Connect(function(Input)

	if Input == ActiveInput
		or Input.UserInputType == Enum.UserInputType.MouseButton1 then

		Dragging = false
		ActiveInput = nil

	end

end)

--====================================================
-- MAIN TABS
--====================================================

local DandyTab = MakeButton(
	"DandyTab",
	"Dandy's World",
	MainFrame,
	Colors.Accent
)

DandyTab.Size = UDim2.new(0.44, 0, 0, 42)

DandyTab.Position =
	UDim2.new(0.04, 0, 0, 60)

local DOGMATab = MakeButton(
	"DOGMATab",
	"DOGMA",
	MainFrame,
	Colors.Inactive
)

DOGMATab.Size = UDim2.new(0.44, 0, 0, 42)

DOGMATab.Position =
	UDim2.new(0.52, 0, 0, 60)

--====================================================
-- DANDY CONTAINER
--====================================================

local DandyContainer = Instance.new("Frame")

DandyContainer.Name = "DandyContainer"

DandyContainer.Size =
	UDim2.new(1, -30, 1, -210)

DandyContainer.Position =
	UDim2.new(0, 15, 0, 115)

DandyContainer.BackgroundTransparency = 1

DandyContainer.Parent = MainFrame

--====================================================
-- SIDEBAR
--====================================================

local Sidebar = Instance.new("ScrollingFrame")

Sidebar.Name = "SeasonSidebar"

Sidebar.Size = UDim2.new(0, 125, 1, 0)

Sidebar.BackgroundColor3 = Colors.Sidebar

Sidebar.BorderSizePixel = 0

Sidebar.ScrollBarThickness = 4

Sidebar.ScrollBarImageColor3 = Colors.Accent

Sidebar.AutomaticCanvasSize =
	Enum.AutomaticSize.Y

Sidebar.CanvasSize = UDim2.new()

Sidebar.ScrollingDirection =
	Enum.ScrollingDirection.Y

Sidebar.Parent = DandyContainer

Round(Sidebar, 10)

local SidebarLayout = Instance.new("UIListLayout")

SidebarLayout.Padding = UDim.new(0, 8)

SidebarLayout.HorizontalAlignment =
	Enum.HorizontalAlignment.Center

SidebarLayout.SortOrder =
	Enum.SortOrder.LayoutOrder

SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")

SidebarPadding.PaddingTop = UDim.new(0, 10)
SidebarPadding.PaddingBottom = UDim.new(0, 10)

SidebarPadding.Parent = Sidebar

--====================================================
-- SIDEBAR SECTIONS
--====================================================

local SidebarSections = {

	"Gardenview",
	"Labs",
	"Christmas",
	"Easter",
	"Summer",
	"Halloween"

}

local SidebarButtons = {}
local SectionFrames = {}

local SidebarHeading = MakeLabel(
	"SidebarHeading",
	"MAPS",
	Sidebar
)

SidebarHeading.LayoutOrder = 0
SidebarHeading.TextSize = 14

for Index, Section in ipairs(SidebarSections) do

	local Button = MakeButton(
		Section .. "Button",
		Section,
		Sidebar,
		Colors.Inactive
	)

	Button.Size =
		UDim2.new(1, -12, 0, 40)

	Button.LayoutOrder = Index

	SidebarButtons[Section] = Button

end

--====================================================
-- CREATE SCROLLING FRAME
--====================================================

local function CreateScroll(Name, Parent)

	local Frame = Instance.new("ScrollingFrame")

	Frame.Name = Name

	Frame.BackgroundColor3 = Colors.Panel
	Frame.BorderSizePixel = 0

	Frame.ScrollBarThickness = 5
	Frame.ScrollBarImageColor3 = Colors.Accent

	Frame.AutomaticCanvasSize =
		Enum.AutomaticSize.Y

	Frame.CanvasSize = UDim2.new()

	Frame.ScrollingDirection =
		Enum.ScrollingDirection.Y

	Frame.Parent = Parent

	Round(Frame, 10)

	local Layout = Instance.new("UIListLayout")

	Layout.Padding = UDim.new(0, 8)

	Layout.HorizontalAlignment =
		Enum.HorizontalAlignment.Center

	Layout.SortOrder =
		Enum.SortOrder.LayoutOrder

	Layout.Parent = Frame

	local Padding = Instance.new("UIPadding")

	Padding.PaddingTop = UDim.new(0, 10)
	Padding.PaddingBottom = UDim.new(0, 10)

	Padding.Parent = Frame

	return Frame

end

--====================================================
-- CREATE ALL SEASON FRAMES
--====================================================

for _, Section in ipairs(SidebarSections) do

	local Frame = CreateScroll(
		Section .. "Frame",
		DandyContainer
	)

	Frame.Size =
		UDim2.new(1, -137, 1, 0)

	Frame.Position =
		UDim2.new(0, 137, 0, 0)

	Frame.Visible = false

	SectionFrames[Section] = Frame

end

--====================================================
-- W.I.P TABS
--====================================================

for _, Season in ipairs({
	"Easter",
	"Summer",
	"Halloween"
}) do

	local Frame = SectionFrames[Season]

	local Heading = MakeLabel(
		Season .. "WIP",
		Season .. " - W.I.P",
		Frame
	)

	Heading.Size =
		UDim2.new(1, -12, 0, 65)

	Heading.TextSize = 18

	local Message = MakeLabel(
		Season .. "Message",
		"Coming Soon!",
		Frame
	)

	Message.TextColor3 =
		Color3.fromRGB(200, 200, 215)

	Message.TextSize = 13

end

--====================================================
-- DOGMA FRAME
--====================================================

local DOGMAFrame = CreateScroll(
	"DOGMAFrame",
	MainFrame
)

DOGMAFrame.Size =
	UDim2.new(1, -30, 1, -210)

DOGMAFrame.Position =
	UDim2.new(0, 15, 0, 115)

DOGMAFrame.Visible = false

--====================================================
-- SIDEBAR NAVIGATION
--====================================================

local function SwitchSeason(SelectedSection)

	for Section, Frame in pairs(SectionFrames) do

		local Selected =
			Section == SelectedSection

		Frame.Visible = Selected

		SidebarButtons[Section].BackgroundColor3 =
			Selected and Colors.Accent or Colors.Inactive

	end

end

for Section, Button in pairs(SidebarButtons) do

	Button.Activated:Connect(function()

		SwitchSeason(Section)

	end)

end

--====================================================
-- MAIN TAB NAVIGATION
--====================================================

local function SwitchMainTab(IsDandy)

	DandyContainer.Visible = IsDandy
	DOGMAFrame.Visible = not IsDandy

	DandyTab.BackgroundColor3 =
		IsDandy and Colors.Accent or Colors.Inactive

	DOGMATab.BackgroundColor3 =
		IsDandy and Colors.Inactive or Colors.Accent

end

DandyTab.Activated:Connect(function()
	SwitchMainTab(true)
end)

DOGMATab.Activated:Connect(function()
	SwitchMainTab(false)
end)

SwitchSeason("Gardenview")
SwitchMainTab(true)

--====================================================
-- ESP STORAGE
--====================================================

local ESP = {}

local Buttons = {}

local AllCategories = {}

--====================================================
-- CREATE ESP BUTTON
--====================================================

local function SetupCategory(Name, Frame, Order)

	local DisplayName =
		DisplayNames[Name] or Name

	local Button = MakeButton(
		Name .. "ESPButton",
		DisplayName .. " ESP: OFF",
		Frame,
		Colors.Off
	)

	Button.Size =
		UDim2.new(1, -16, 0, BUTTON_HEIGHT)

	Button.TextSize = 12
	Button.TextWrapped = true

	Button.LayoutOrder = Order

	Buttons[Name] = Button

	ESP[Name] = {

		Enabled = false,

		Objects = {},
		Index = {},

		Generation = 0

	}

	table.insert(AllCategories, Name)

end

--====================================================
-- CREATE DANDY ESP BUTTONS
--====================================================

for _, Section in ipairs(SidebarSections) do

	local CategoryList = Categories[Section]

	local Frame = SectionFrames[Section]

	for Index, Name in ipairs(CategoryList) do

		SetupCategory(
			Name,
			Frame,
			Index
		)

	end

end

--====================================================
-- CREATE DOGMA ESP BUTTONS
--====================================================

for Index, Name in ipairs(Categories.DOGMA) do

	SetupCategory(
		Name,
		DOGMAFrame,
		Index
	)

end

--====================================================
-- FULLBRIGHT BUTTON
--====================================================

local FullbrightButton = MakeButton(
	"FullbrightButton",
	"Fullbright: OFF",
	MainFrame,
	Colors.Off
)

FullbrightButton.Size =
	UDim2.new(1, -30, 0, 42)

FullbrightButton.Position =
	UDim2.new(0, 15, 1, -77)

--====================================================
-- FOOTER
--====================================================

local Footer = MakeLabel(
	"Footer",
	"Silly GUI v" .. VERSION .. " | Twisted Labs",
	MainFrame
)

Footer.Size = UDim2.new(1, 0, 0, 20)

Footer.Position =
	UDim2.new(0, 0, 1, -25)

Footer.TextSize = 11

--====================================================
-- DETECT ESP CATEGORY
--====================================================

local function GetCategory(Object)

	if not Object:IsA("Model")
		and not Object:IsA("BasePart") then

		return nil

	end

	local Name = Object.Name

	--================================================
	-- EXACT OBJECT DETECTION
	--================================================

	local ExactCategory = ExactLookup[Name]

	if ExactCategory then

		-- Christmas presents and trees
		-- are model objects.

		if ExactCategory == "Present"
			or ExactCategory == "ChristmasTree" then

			if Object:IsA("Model") then

				return ExactCategory

			end

			return nil

		end

		-- Twisted Dessa and Twisted Dioda
		-- have their own independent ESPs.

		return ExactCategory

	end

	--================================================
	-- MODEL DETECTION
	--================================================

	if Object:IsA("Model") then

		if Players:GetPlayerFromCharacter(Object) then
			return nil
		end

		-- Generic Twisted detection

		if Name:match("Monster$") then

			return "Twisted"

		end

		local Parent = Object.Parent

		-- Generator detection

		if Parent and Parent.Name == "Generators" then

			if Name == "Generator" then

				return "Generator"

			end

			if Name:match("^DualGen_") then

				return "DualGenerator"

			end

		end

		-- Star Pillow detection

		if Parent
			and Parent.Name == "StarPillows"
			and Name == "StarPillow" then

			return "StarPillow"

		end

	end

	return nil

end

--====================================================
-- GET OBJECT PART
--====================================================

local function GetPart(Object)

	if Object:IsA("BasePart") then

		return Object

	end

	if Object:IsA("Model") then

		return Object.PrimaryPart

			or Object:FindFirstChild(
				"HumanoidRootPart",
				true
			)

			or Object:FindFirstChildWhichIsA(
				"BasePart",
				true
			)

	end

	return nil

end

--====================================================
-- ESP DISPLAY NAME
--====================================================

local function GetDisplayName(Category, Object)

	if Category == "Twisted" then

		return "Twisted "
			.. Object.Name:gsub("Monster$", "")

	end

	return DisplayNames[Category] or Category

end

--====================================================
-- CREATE HIGHLIGHT
--====================================================

local function CreateHighlight(Object, Category)

	local Highlight = Instance.new("Highlight")

	Highlight.Name = "SillyESP_" .. Category

	Highlight.Adornee = Object

	Highlight.FillColor = Colors[Category]

	Highlight.OutlineColor = Colors[Category]

	Highlight.FillTransparency =
		Category == "StarPillow" and 0.2 or 0.4

	Highlight.OutlineTransparency = 0

	Highlight.DepthMode =
		Enum.HighlightDepthMode.AlwaysOnTop

	Highlight.Parent = ScreenGui

	return Highlight

end

--====================================================
-- CREATE FLOATING NAME
--====================================================

local function CreateLabel(Object, Category, CustomName)

	local Part = GetPart(Object)

	if not Part then
		return nil
	end

	local Billboard = Instance.new("BillboardGui")

	Billboard.Name = "SillyName_" .. Category

	Billboard.Adornee = Part

	Billboard.Size =
		UDim2.fromOffset(170, 28)

	Billboard.StudsOffset =
		Vector3.new(0, 4, 0)

	Billboard.AlwaysOnTop = true

	Billboard.Parent = ScreenGui

	local Label = Instance.new("TextLabel")

	Label.Size = UDim2.fromScale(1, 1)

	Label.BackgroundTransparency = 1

	Label.Text = CustomName
		or GetDisplayName(Category, Object)

	Label.TextColor3 = Colors[Category]

	Label.TextStrokeColor3 =
		Color3.new(0, 0, 0)

	Label.TextStrokeTransparency = 0

	Label.Font = Enum.Font.GothamBold

	Label.TextSize = 13
	Label.TextWrapped = true

	Label.Parent = Billboard

	return Billboard

end

--====================================================
-- REMOVE ESP
--====================================================

local function RemoveESP(Category, Object)

	local Data = ESP[Category]

	if not Data then
		return
	end

	local Items = Data.Objects[Object]

	if not Items then
		return
	end

	for _, Item in ipairs(Items) do

		if Item then

			Item:Destroy()

		end

	end

	Data.Objects[Object] = nil

end

--====================================================
-- ADD ESP
--====================================================

local function AddESP(Category, Object, CustomName)

	local Data = ESP[Category]

	if not Data or not Data.Enabled then
		return
	end

	if not Object:IsDescendantOf(Workspace) then
		return
	end

	local IsPlayerESP =
		Category == "PlayersDandy"
		or Category == "PlayersDOGMA"

	if not IsPlayerESP then

		if GetCategory(Object) ~= Category then
			return
		end

	end

	local Items = Data.Objects[Object]

	if not Items then

		Items = {}

		local Highlight =
			CreateHighlight(Object, Category)

		table.insert(Items, Highlight)

		Data.Objects[Object] = Items

	end

	local HasLabel = false

	for _, Item in ipairs(Items) do

		if Item:IsA("BillboardGui") then

			HasLabel = true
			break

		end

	end

	if not HasLabel then

		local Label = CreateLabel(
			Object,
			Category,
			CustomName
		)

		if Label then

			table.insert(Items, Label)

		end

	end

end

--====================================================
-- INDEX OBJECT
--====================================================

local function IndexObject(Object)

	if not Object:IsDescendantOf(Workspace) then
		return
	end

	local Category = GetCategory(Object)

	if not Category then
		return
	end

	local Data = ESP[Category]

	if not Data then
		return
	end

	Data.Index[Object] = true

	if Data.Enabled then

		AddESP(Category, Object)

	end

end

--====================================================
-- PLAYER ESP SYSTEM
--====================================================

local PlayerCategories = {

	"PlayersDandy",
	"PlayersDOGMA"

}

local CharacterOwners = {}

local function IndexPlayerCharacter(Player, Character)

	if Player == LocalPlayer then
		return
	end

	CharacterOwners[Character] = Player.Name

	for _, Category in ipairs(PlayerCategories) do

		local Data = ESP[Category]

		Data.Index[Character] = Player.Name

		if Data.Enabled then

			AddESP(
				Category,
				Character,
				Player.Name
			)

		end

	end

end

local function RemovePlayerCharacter(Character)

	CharacterOwners[Character] = nil

	for _, Category in ipairs(PlayerCategories) do

		local Data = ESP[Category]

		Data.Index[Character] = nil

		RemoveESP(Category, Character)

	end

end

local PlayerConnections = {}

local function TrackPlayer(Player)

	if Player == LocalPlayer then
		return
	end

	if PlayerConnections[Player] then
		return
	end

	local Connections = {}

	PlayerConnections[Player] = Connections

	table.insert(
		Connections,

		Player.CharacterAdded:Connect(function(Character)

			IndexPlayerCharacter(
				Player,
				Character
			)

		end)
	)

	table.insert(
		Connections,

		Player.CharacterRemoving:Connect(function(Character)

			RemovePlayerCharacter(Character)

		end)
	)

	if Player.Character then

		IndexPlayerCharacter(
			Player,
			Player.Character
		)

	end

end

for _, Player in ipairs(Players:GetPlayers()) do

	TrackPlayer(Player)

end

Players.PlayerAdded:Connect(TrackPlayer)

Players.PlayerRemoving:Connect(function(Player)

	if Player.Character then

		RemovePlayerCharacter(
			Player.Character
		)

	end

	local Connections = PlayerConnections[Player]

	if Connections then

		for _, Connection in ipairs(Connections) do

			Connection:Disconnect()

		end

		PlayerConnections[Player] = nil

	end

end)

--====================================================
-- ENABLE ESP
--====================================================

local function EnableESP(Category)

	local Data = ESP[Category]

	Data.Enabled = true

	Data.Generation += 1

	local Generation = Data.Generation

	task.spawn(function()

		local Count = 0

		for Object, CustomName in pairs(Data.Index) do

			if not Data.Enabled
				or Data.Generation ~= Generation then

				return

			end

			if Object:IsDescendantOf(Workspace) then

				local NameOverride = nil

				if type(CustomName) == "string" then

					NameOverride = CustomName

				end

				AddESP(
					Category,
					Object,
					NameOverride
				)

			else

				Data.Index[Object] = nil

			end

			Count += 1

			if Count % 20 == 0 then

				task.wait()

			end

		end

	end)

end

--====================================================
-- DISABLE ESP
--====================================================

local function DisableESP(Category)

	local Data = ESP[Category]

	Data.Enabled = false

	Data.Generation += 1

	for Object in pairs(Data.Objects) do

		RemoveESP(Category, Object)

	end

end

--====================================================
-- CONNECT ALL ESP BUTTONS
--====================================================

for _, Category in ipairs(AllCategories) do

	local Button = Buttons[Category]

	local DisplayName =
		DisplayNames[Category] or Category

	Button.Activated:Connect(function()

		local Data = ESP[Category]

		if Data.Enabled then

			DisableESP(Category)

		else

			EnableESP(Category)

		end

		UpdateButton(
			Button,
			Data.Enabled,
			DisplayName .. " ESP"
		)

	end)

end

--====================================================
-- INITIAL WORKSPACE SCAN
--====================================================

task.spawn(function()

	local Objects = Workspace:GetDescendants()

	for Index, Object in ipairs(Objects) do

		IndexObject(Object)

		if Index % 150 == 0 then

			task.wait()

		end

	end

	print("Silly GUI: Initial ESP scan complete!")

end)

--====================================================
-- AUTOMATIC OBJECT DETECTION
--====================================================

Workspace.DescendantAdded:Connect(function(Object)

	IndexObject(Object)

	-- Player characters can enter Workspace
	-- after CharacterAdded first fires.

	if Object:IsA("Model") then

		local Player = Players:GetPlayerFromCharacter(Object)

		if Player and Player ~= LocalPlayer then

			IndexPlayerCharacter(Player, Object)

		end

	end

	if CharacterOwners[Object] then

		for _, Category in ipairs(PlayerCategories) do

			AddESP(
				Category,
				Object,
				CharacterOwners[Object]
			)

		end

	end

	if Object:IsA("BasePart") then

		local Parent = Object.Parent

		while Parent and Parent ~= Workspace do

			local Category = GetCategory(Parent)

			if Category then

				IndexObject(Parent)

				AddESP(Category, Parent)

			end

			-- Retry floating labels after parts load.

			for _, PlayerCategory in ipairs(PlayerCategories) do

				if ESP[PlayerCategory].Index[Parent] then

					AddESP(
						PlayerCategory,
						Parent,
						ESP[PlayerCategory].Index[Parent]
					)

				end

			end

			Parent = Parent.Parent

		end

	end

end)

--====================================================
-- REMOVE DESTROYED OBJECTS
--====================================================

Workspace.DescendantRemoving:Connect(function(Object)

	for _, Category in ipairs(AllCategories) do

		local Data = ESP[Category]

		if Data.Index[Object] ~= nil then

			Data.Index[Object] = nil

			RemoveESP(Category, Object)

		end

	end

end)

--====================================================
-- FULLBRIGHT
--====================================================

local FullbrightEnabled = false

local OriginalLighting = {}

FullbrightButton.Activated:Connect(function()

	FullbrightEnabled = not FullbrightEnabled

	if FullbrightEnabled then

		OriginalLighting = {

			Brightness = Lighting.Brightness,

			ClockTime = Lighting.ClockTime,

			Ambient = Lighting.Ambient,

			OutdoorAmbient =
				Lighting.OutdoorAmbient,

			GlobalShadows =
				Lighting.GlobalShadows,

			ExposureCompensation =
				Lighting.ExposureCompensation

		}

		Lighting.Brightness = 3
		Lighting.ClockTime = 14

		Lighting.Ambient =
			Color3.new(1, 1, 1)

		Lighting.OutdoorAmbient =
			Color3.new(1, 1, 1)

		Lighting.GlobalShadows = false

		Lighting.ExposureCompensation = 0.5

	else

		for Property, Value in pairs(OriginalLighting) do

			Lighting[Property] = Value

		end

	end

	UpdateButton(
		FullbrightButton,
		FullbrightEnabled,
		"Fullbright"
	)

end)

--====================================================
-- SILLY GUI v4.0 COMPLETE
--====================================================

print("====================================")
print("SILLY GUI v4.0 LOADED!")
print("====================================")

print("GARDENVIEW: READY")

print("LABS:")
print("IchorlingCage ESP: READY")
print("PowerBox ESP: READY")
print("Twisted Dessa ESP: READY")
print("Twisted Dioda ESP: READY")

print("CHRISTMAS: READY")

print("EASTER: W.I.P")
print("SUMMER: W.I.P")
print("HALLOWEEN: W.I.P")

print("DOGMA: READY")

print("PLAYERS ESP: READY")
print("FULLBRIGHT: READY")

print("====================================")

--====================================================
-- END OF SILLY GUI v4.0
--====================================================
