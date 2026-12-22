loadstring(game:HttpGet("https://raw.githubusercontent.com/unrexl/Scripts/refs/heads/main/AntiAfk9b7m"))()


local Players = game:GetService("Players")
local player = Players.LocalPlayer

local mainGUIs = player:WaitForChild("PlayerGui"):WaitForChild("MainGUIs")

local rebirthButton = mainGUIs
    :WaitForChild("Rebirth")
    :WaitForChild("Buttons")
    :WaitForChild("RebirthButton")

local equipBestButton = mainGUIs
    :WaitForChild("Inventory")
    :WaitForChild("AutoSellBar")
    :WaitForChild("EquipBestButton")

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ActionToggles"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(220, 145)
frame.Position = UDim2.new(0.5, -110, 0.5, -72)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "Action Controls"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 17
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function createToggle(text, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(150, 45, 45)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = text .. ": OFF"
    button.Parent = frame

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = button

    return button
end

local rebirthToggle = createToggle("Auto Rebirth", 42)
local equipToggle = createToggle("Auto Equip Best", 92)

local autoRebirth = false
local autoEquip = false

local function update(button, name, state)
    button.Text = name .. (state and ": ON" or ": OFF")
    button.BackgroundColor3 = state
        and Color3.fromRGB(40, 145, 85)
        or Color3.fromRGB(150, 45, 45)
end

rebirthToggle.Activated:Connect(function()
    autoRebirth = not autoRebirth
    update(rebirthToggle, "Auto Rebirth", autoRebirth)
end)

equipToggle.Activated:Connect(function()
    autoEquip = not autoEquip
    update(equipToggle, "Auto Equip Best", autoEquip)
end)

-- Auto Rebirth loop
task.spawn(function()
    while gui.Parent do
        if autoRebirth and rebirthButton.Parent
            and rebirthButton.Visible and rebirthButton.Active then
            firesignal(rebirthButton.Activated)
            task.wait(2)
        else
            task.wait(0.25)
        end
    end
end)

-- Auto Equip Best loop
task.spawn(function()
    while gui.Parent do
        if autoEquip and equipBestButton.Parent
            and equipBestButton.Visible and equipBestButton.Active then
            firesignal(equipBestButton.Activated)
            task.wait(5)
        else
            task.wait(0.25)
        end
    end
end)


