-- Auto Steal & Egg Hub
-- Starter UI for YOUR OWN Roblox experience.
-- This is not an exploit for games you do not own.
-- Connect the buttons to server-validated RemoteEvents in your own game.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create these RemoteEvents in ReplicatedStorage for your own game:
-- RequestStealEgg and RequestCollectEgg
local remotes = ReplicatedStorage:WaitForChild("EggRemotes")
local requestSteal = remotes:WaitForChild("RequestStealEgg")
local requestCollect = remotes:WaitForChild("RequestCollectEgg")

local gui = Instance.new("ScreenGui")
gui.Name = "AutoStealEggHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Name = "Main"
panel.Size = UDim2.fromOffset(250, 230)
panel.Position = UDim2.new(0.5, -125, 0.5, -115)
panel.BackgroundColor3 = Color3.fromRGB(25, 14, 39)
panel.BorderSizePixel = 0
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(164, 91, 235)
stroke.Thickness = 1.5
stroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 42)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "AUTO STEAL & EGG"
title.TextColor3 = Color3.fromRGB(218, 176, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = panel

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 24)
status.Position = UDim2.fromOffset(10, 45)
status.BackgroundTransparency = 1
status.Text = "Ready"
status.TextColor3 = Color3.fromRGB(205, 190, 220)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = panel

local function makeButton(label, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -28, 0, 38)
    button.Position = UDim2.fromOffset(14, y)
    button.BackgroundColor3 = Color3.fromRGB(91, 44, 133)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Text = label
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 14
    button.AutoButtonColor = true
    button.Parent = panel

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 9)
    c.Parent = button
    return button
end

local stealButton = makeButton("Request Steal Egg", 78)
local collectButton = makeButton("Request Collect Egg", 124)
local closeButton = makeButton("Close", 170)
closeButton.BackgroundColor3 = Color3.fromRGB(61, 39, 76)

stealButton.Activated:Connect(function()
    status.Text = "Sending steal request..."
    requestSteal:FireServer()
end)

collectButton.Activated:Connect(function()
    status.Text = "Sending collect request..."
    requestCollect:FireServer()
end)

closeButton.Activated:Connect(function()
    gui:Destroy()
end)

-- Make the panel draggable on desktop and mobile.
local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
