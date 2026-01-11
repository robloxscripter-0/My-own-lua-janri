-- Steal a Brainrot Loading Screen (10 Minutes)
-- LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local TOTAL_TIME = 600 -- 10 minutes in seconds
local STEPS = 100
local STEP_TIME = TOTAL_TIME / STEPS -- 6 seconds per %

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "BrainrotLoading"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
bg.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.2, 0)
title.Position = UDim2.new(0, 0, 0.25, 0)
title.BackgroundTransparency = 1
title.Text = "STEAL A BRAINROT"
title.TextColor3 = Color3.fromRGB(255, 70, 70)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = bg

-- Please wait text
local waitText = Instance.new("TextLabel")
waitText.Size = UDim2.new(1, 0, 0.1, 0)
waitText.Position = UDim2.new(0, 0, 0.45, 0)
waitText.BackgroundTransparency = 1
waitText.Text = "PLEASE WAIT"
waitText.TextColor3 = Color3.fromRGB(255, 255, 255)
waitText.TextScaled = true
waitText.Font = Enum.Font.Gotham
waitText.Parent = bg

-- Percentage text
local percentText = Instance.new("TextLabel")
percentText.Size = UDim2.new(1, 0, 0.1, 0)
percentText.Position = UDim2.new(0, 0, 0.55, 0)
percentText.BackgroundTransparency = 1
percentText.Text = "Loading... 1%"
percentText.TextColor3 = Color3.fromRGB(200, 200, 200)
percentText.TextScaled = true
percentText.Font = Enum.Font.Gotham
percentText.Parent = bg

-- Loading loop (1% to 100%)
for percent = 1, STEPS do
	percentText.Text = "Loading... " .. percent .. "%"
	task.wait(STEP_TIME)
end

-- Fade out
for i = 1, 20 do
	bg.BackgroundTransparency = i / 20
	title.TextTransparency = i / 20
	waitText.TextTransparency = i / 20
	percentText.TextTransparency = i / 20
	task.wait(0.05)
end

gui:Destroy()
