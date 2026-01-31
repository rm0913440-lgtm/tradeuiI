-- EXTREMELY CLOSE Adopt Me–Style Trade UI
-- Visual-only popup | Legit LocalScript | Mobile friendly

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "KellensExclusiveTrade"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Open Trade Button
local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.fromScale(0.22, 0.08)
openBtn.Position = UDim2.fromScale(0.05, 0.85)
openBtn.Text = "Trade"
openBtn.TextScaled = true
openBtn.Font = Enum.Font.GothamBold
openBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
openBtn.TextColor3 = Color3.new(1,1,1)
openBtn.Parent = gui
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0,20)

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.fromScale(0.78, 0.68)
main.Position = UDim2.fromScale(0.11, 0.16)
main.BackgroundColor3 = Color3.fromRGB(245,248,250)
main.Visible = false
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0,28)

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.fromScale(1, 0.1)
header.BackgroundTransparency = 1
header.Text = "KELLEN'S EXCLUSIVE TRADE"
header.Font = Enum.Font.GothamBlack
header.TextScaled = true
header.TextColor3 = Color3.fromRGB(70,70,70)
header.Parent = main

-- Create trade side
local function createSide(pos, name)
	local side = Instance.new("Frame")
	side.Size = UDim2.fromScale(0.44, 0.58)
	side.Position = pos
	side.BackgroundColor3 = Color3.fromRGB(255,255,255)
	side.Parent = main
	Instance.new("UICorner", side).CornerRadius = UDim.new(0,22)

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 0.14)
	label.BackgroundTransparency = 1
	label.Text = name
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.TextColor3 = Color3.fromRGB(90,90,90)
	label.Parent = side

	local grid = Instance.new("UIGridLayout")
	grid.CellSize = UDim2.fromScale(0.28, 0.28)
	grid.CellPadding = UDim2.fromScale(0.04, 0.04)
	grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
	grid.VerticalAlignment = Enum.VerticalAlignment.Center
	grid.Parent = side

	return side
end

local leftSide = createSide(UDim2.fromScale(0.03, 0.18), player.Name)
local rightSide = createSide(UDim2.fromScale(0.53, 0.18), "Other Player")

-- Add visible pet
local function addPet(parent)
	local pet = Instance.new("ImageLabel")
	pet.Size = UDim2.fromScale(0.28, 0.28)
	pet.BackgroundColor3 = Color3.fromRGB(235,235,235)
	pet.BorderSizePixel = 0
	pet.Image = "rbxassetid://7072718361"
	pet.Parent = parent
	Instance.new("UICorner", pet).CornerRadius = UDim.new(0,18)
end

-- Populate pets (both sides)
for i = 1, 4 do
	addPet(leftSide)
	addPet(rightSide)
end

-- Buttons
local function makeButton(text)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromScale(0.32, 0.1)
	b.Position = UDim2.fromScale(0.34, 0.82)
	b.Text = text
	b.TextScaled = true
	b.Font = Enum.Font.GothamBold
	b.BackgroundColor3 = Color3.fromRGB(0,200,120)
	b.TextColor3 = Color3.new(1,1,1)
	b.Parent = main
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,18)
	return b
end

local acceptBtn = makeButton("Accept")
local confirmBtn = makeButton("Confirm")
confirmBtn.Visible = false

-- Completed popup
local completed = Instance.new("TextLabel")
completed.Size = UDim2.fromScale(0.6, 0.25)
completed.Position = UDim2.fromScale(0.2, 0.38)
completed.BackgroundColor3 = Color3.fromRGB(255,255,255)
completed.Text = "TRADE COMPLETED!"
completed.TextScaled = true
completed.Font = Enum.Font.GothamBlack
completed.TextColor3 = Color3.fromRGB(0,200,120)
completed.Visible = false
completed.Parent = main
Instance.new("UICorner", completed).CornerRadius = UDim.new(0,30)

-- Flow logic
acceptBtn.MouseButton1Click:Connect(function()
	acceptBtn.Text = "Accepted ✔"
	task.delay(1, function()
		acceptBtn.Visible = false
		confirmBtn.Visible = true
	end)
end)

confirmBtn.MouseButton1Click:Connect(function()
	confirmBtn.Visible = false
	completed.Visible = true
	task.delay(2, function()
		main.Visible = false
		completed.Visible = false
		acceptBtn.Visible = true
		acceptBtn.Text = "Accept"
	end)
end)

-- Toggle UI
openBtn.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)
