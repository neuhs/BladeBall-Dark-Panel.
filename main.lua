-- BLADE BALL | DARK PANEL v1.0
-- Mobile UI | Roblox Studio
-- Training Assistant

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "BladeBallDarkPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 330)
main.Position = UDim2.new(0.5, -145, 0.5, -165)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 19)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(190, 35, 55)
stroke.Thickness = 1.5

-- HEADER
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "BLADE BALL"
title.TextColor3 = Color3.fromRGB(255, 55, 70)
title.Font = Enum.Font.GothamBold
title.TextSize = 23
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, 0, 0, 20)
subtitle.Position = UDim2.fromOffset(0, 42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "DARK PANEL | MOBILE"
subtitle.TextColor3 = Color3.fromRGB(145, 145, 155)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.Parent = main

-- STATUS
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -30, 0, 35)
status.Position = UDim2.fromOffset(15, 75)
status.BackgroundColor3 = Color3.fromRGB(35, 22, 27)
status.Text = "STATUS: READY"
status.TextColor3 = Color3.fromRGB(255, 80, 90)
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = main

Instance.new("UICorner", status).CornerRadius =
    UDim.new(0, 7)

-- BUTTON CREATOR
local function createButton(name, y, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 36)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = color
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)

    return button
end

local green = Color3.fromRGB(30, 125, 75)
local red = Color3.fromRGB(145, 35, 45)

-- AUTO PARRY ASSISTANT
local autoTitle = Instance.new("TextLabel")
autoTitle.Size = UDim2.new(1, -30, 0, 25)
autoTitle.Position = UDim2.fromOffset(15, 120)
autoTitle.BackgroundTransparency = 1
autoTitle.Text = "AUTO PARRY ASSISTANT"
autoTitle.TextColor3 = Color3.new(1, 1, 1)
autoTitle.TextXAlignment = Enum.TextXAlignment.Left
autoTitle.Font = Enum.Font.GothamBold
autoTitle.TextSize = 13
autoTitle.Parent = main

local autoOn = createButton("AUTO PARRY: ON", 148, green)
local autoOff = createButton("AUTO PARRY: OFF", 190, red)

local autoEnabled = false

autoOn.Activated:Connect(function()
    autoEnabled = true
    status.Text = "ASSISTANT: ON"
end)

autoOff.Activated:Connect(function()
    autoEnabled = false
    status.Text = "ASSISTANT: OFF"
end)

-- CLASH PRO
local clashTitle = Instance.new("TextLabel")
clashTitle.Size = UDim2.new(1, -30, 0, 25)
clashTitle.Position = UDim2.fromOffset(15, 235)
clashTitle.BackgroundTransparency = 1
clashTitle.Text = "CLASH PRO"
clashTitle.TextColor3 = Color3.new(1, 1, 1)
clashTitle.TextXAlignment = Enum.TextXAlignment.Left
clashTitle.Font = Enum.Font.GothamBold
clashTitle.TextSize = 13
clashTitle.Parent = main

local clashOn = createButton("CLASH: ON", 263, green)
local clashOff = createButton("CLASH: OFF", 305, red)

local clashEnabled = false

clashOn.Activated:Connect(function()
    clashEnabled = true
    status.Text = "CLASH PRO: ON"
end)

clashOff.Activated:Connect(function()
    clashEnabled = false
    status.Text = "CLASH PRO: OFF"
end)

print("BLADE BALL DARK PANEL LOADED")
