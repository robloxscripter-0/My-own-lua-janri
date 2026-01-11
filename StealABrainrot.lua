-- Steal a Brainrot Loading Screen
-- 5 Minutes total, stuck at 99%, bar MOVES
-- LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- SETTINGS
local TOTAL_TIME = 300 -- 5 minutes
local MAX_PERCENT = 99
local STEP_TIME = TOTAL_TIME / MAX_PERCENT -- ~3.03 seconds per %

-- ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "Brainrot5MinLoading"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Background
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
bg.BorderSizePixel = 0
bg.Parent = gui

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.2, 0)
title.Position = UDim2.new(0, 0, 0.22, 0)
title.BackgroundTransparency = 1
title.Text = "STEAL A BRAINROT"
title.TextColor3 = Color3.fromRGB(255, 80, 80)
title.Font = Enum.Font.GothamBlack
title.TextScaled = true
title.Parent = bg

-- Please wait text
local waitText = Instance.new("TextLabel")
waitText.Size = UDim2.new(1, 0, 0.1, 0)
waitText.Position = UDim2.new(0, 0, 0.42, 0)
waitText.BackgroundTransparency = 1
waitText.Text = "Please wait..."
waitText.TextColor3 = Color3.fromRGB(255, 255, 255)
waitText.Font = Enum.Font.Gotham
waitText.TextScaled = true
waitText.Parent = bg

-- Loading bar background
local barBG = Instance.new("Frame")
barBG.Size = UDim2.new(0.8, 0, 0.045, 0)
barBG.Position = UDim2.new(0.1, 0, 0.55, 0)
barBG.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
barBG.BorderSizePixel = 0
barBG.Parent = bg

barBG.UICorner = Instance.new("UICorner", barBG)
barBG.UICorner.CornerRadius = UDim.new(0, 25)

-- Loading bar fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
barFill.BorderSizePixel = 0
barFill.Parent = barBG

barFill.UICorner = Instance.new("UICorner", barFill)
barFill.UICorner.CornerRadius = UDim.new(0, 25)

-- Percent text
local percentText = Instance.new("TextLabel")
percentText.Size = UDim2.new(1, 0, 0.08, 0)
percentText.Position = UDim2.new(0, 0, 0.62, 0)
percentText.BackgroundTransparency = 1
percentText.Text = "Loading: 1%"
percentText.TextColor3 = Color3.fromRGB(200, 200, 200)
percentText.Font = Enum.Font.GothamBold
percentText.TextScaled = true
percentText.Parent = bg

-- NORMAL LOADING (1% → 99% in 5 minutes)
for percent = 1, MAX_PERCENT do
	barFill.Size = UDim2.new(percent / 100, 0, 1, 0)
	percentText.Text = "Loading: " .. percent .. "%"
	task.wait(STEP_TIME)
end

-- STUCK AT 99%
percentText.Text = "Loading: 99%"
barFill.Size = UDim2.new(0.99, 0, 1, 0)

-- MOVING BAR ANIMATION
local tweenInfo = TweenInfo.new(
	0.8,
	Enum.EasingStyle.Sine,
	Enum.EasingDirection.InOut,
	-1,
	true
)

local moveTween = TweenService:Create(
	barFill,
	tweenInfo,
	{Size = UDim2.new(0.95, 0, 1, 0)}
)

moveTween:Play()

-- Infinite wait
while true do
	task.wait(1)
end
