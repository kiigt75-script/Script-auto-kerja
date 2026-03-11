-- Roblox GUI Hub Template

local ScreenGui = Instance.new('ScreenGui')
local Frame = Instance.new('Frame')

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.new(1, 1, 1)
Frame.Position = UDim2.new(0.5, -100, 0.5, -100)
Frame.Size = UDim2.new(0, 200, 0, 200)

-- Customize your frame and add more GUI elements as needed
