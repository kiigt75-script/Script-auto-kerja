-- Roblox GUI Hub Template

local ScreenGui = Instance.new('ScreenGui')
local Frame = Instance.new('Frame')

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.new(1, 1, 1)
Frame.Position = UDim2.new(0.5, -100, 0.5, -100)
Frame.Size = UDim2.new(0, 200, 0, 200)

-- Customize your frame and add more GUI elements as needed
-- Simple Copy-Paste Hub (Learning Template)

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,320,0,260)
frame.Position = UDim2.new(0.5,-160,0.5,-130)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "Rizky Hub"
title.BackgroundColor3 = Color3.fromRGB(35,35,35)
title.TextColor3 = Color3.new(1,1,1)

local minimize = Instance.new("TextButton", frame)
minimize.Size = UDim2.new(0,40,0,40)
minimize.Position = UDim2.new(1,-40,0,0)
minimize.Text = "-"
minimize.BackgroundColor3 = Color3.fromRGB(60,60,60)

local tabFrame = Instance.new("Frame", frame)
tabFrame.Position = UDim2.new(0,0,0,40)
tabFrame.Size = UDim2.new(1,0,0,35)
tabFrame.BackgroundColor3 = Color3.fromRGB(30,30,30)

local mainTab = Instance.new("TextButton", tabFrame)
mainTab.Size = UDim2.new(0,100,1,0)
mainTab.Text = "Main"
mainTab.BackgroundColor3 = Color3.fromRGB(50,50,50)

local tpTab = Instance.new("TextButton", tabFrame)
tpTab.Size = UDim2.new(0,100,1,0)
tpTab.Position = UDim2.new(0,100,0,0)
tpTab.Text = "Teleport"
tpTab.BackgroundColor3 = Color3.fromRGB(50,50,50)

local infoTab = Instance.new("TextButton", tabFrame)
infoTab.Size = UDim2.new(0,100,1,0)
infoTab.Position = UDim2.new(0,200,0,0)
infoTab.Text = "Info"
infoTab.BackgroundColor3 = Color3.fromRGB(50,50,50)

local pageFrame = Instance.new("Frame", frame)
pageFrame.Position = UDim2.new(0,0,0,75)
pageFrame.Size = UDim2.new(1,0,1,-75)
pageFrame.BackgroundTransparency = 1

local mainPage = Instance.new("Frame", pageFrame)
mainPage.Size = UDim2.new(1,0,1,0)
mainPage.BackgroundTransparency = 1

local tpPage = mainPage:Clone()
tpPage.Parent = pageFrame
tpPage.Visible = false

local infoPage = mainPage:Clone()
infoPage.Parent = pageFrame
infoPage.Visible = false

local function createButton(parent,text,y)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.new(0.9,0,0,35)
	b.Position = UDim2.new(0.05,0,0,y)
	b.Text = text
	b.BackgroundColor3 = Color3.fromRGB(60,60,60)
	b.TextColor3 = Color3.new(1,1,1)
	return b
end

local auto1 = createButton(mainPage,"Auto Feature 1",10)
local auto2 = createButton(mainPage,"Auto Feature 2",55)
local auto3 = createButton(mainPage,"Auto Feature 3",100)

local tp = createButton(tpPage,"Teleport Example",10)

local info = Instance.new("TextLabel", infoPage)
info.Size = UDim2.new(1,0,1,0)
info.Text = "Rizky Hub Template"
info.TextColor3 = Color3.new(1,1,1)
info.BackgroundTransparency = 1

local function show(p)
	mainPage.Visible=false
	tpPage.Visible=false
	infoPage.Visible=false
	p.Visible=true
end

mainTab.MouseButton1Click:Connect(function()
	show(mainPage)
end)

tpTab.MouseButton1Click:Connect(function()
	show(tpPage)
end)

infoTab.MouseButton1Click:Connect(function()
	show(infoPage)
end)

local minimized=false

minimize.MouseButton1Click:Connect(function()
	minimized = not minimized
	
	for _,v in pairs(frame:GetChildren()) do
		if v~=title and v~=minimize then
			v.Visible = not minimized
		end
	end
	
	frame.Size = minimized and UDim2.new(0,320,0,40) or UDim2.new(0,320,0,260)
end)
