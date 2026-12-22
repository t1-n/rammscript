loadstring(game:HttpGet("https://raw.githubusercontent.com/unrexl/Scripts/refs/heads/main/AntiAfk9b7m"))()



local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local mainGUIs = playerGui:WaitForChild("MainGUIs")

local rebirthButton = mainGUIs
    :WaitForChild("Rebirth")
    :WaitForChild("Buttons")
    :WaitForChild("RebirthButton")

local equipBestButton = mainGUIs
    :WaitForChild("Inventory")
    :WaitForChild("AutoSellBar")
    :WaitForChild("EquipBestButton")


local REBIRTH_DELAY = 2
local EQUIP_DELAY = 5

local autoRebirth = false
local autoEquip = false
local running = true


local oldGui = playerGui:FindFirstChild("ActionToggles")
if oldGui then
    oldGui:Destroy()
end


local gui = Instance.new("ScreenGui")
gui.Name = "ActionToggles"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "Main"
frame.Size = UDim2.fromOffset(205, 125)
frame.Position = UDim2.new(0.5, -102, 0.5, -62)
frame.BackgroundColor3 = Color3.fromRGB(22, 23, 25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(55, 57, 60)
stroke.Thickness = 1
stroke.Parent = frame


local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -12, 0, 27)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "main"
title.TextColor3 = Color3.fromRGB(190, 190, 190)
title.TextSize = 13
title.Font = Enum.Font.Code
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local line = Instance.new("Frame")
line.Size = UDim2.new(1, 0, 0, 1)
line.Position = UDim2.fromOffset(0, 27)
line.BackgroundColor3 = Color3.fromRGB(48, 49, 52)
line.BorderSizePixel = 0
line.Parent = frame


local function createToggle(name, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromOffset(125, 28)
    label.Position = UDim2.fromOffset(12, y)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(205, 205, 205)
    label.TextSize = 12
    label.Font = Enum.Font.Code
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(48, 22)
    button.Position = UDim2.new(1, -60, 0, y + 3)
    button.BackgroundColor3 = Color3.fromRGB(43, 44, 47)
    button.BorderSizePixel = 0
    button.Text = "OFF"
    button.TextColor3 = Color3.fromRGB(145, 145, 145)
    button.TextSize = 11
    button.Font = Enum.Font.Code
    button.AutoButtonColor = false
    button.Parent = frame

    return button
end

local rebirthToggle = createToggle("Auto Rebirth", 38)
local equipToggle = createToggle("Equip Best", 75)


local function updateToggle(button, state)
    button.Text = state and "ON" or "OFF"

    button.TextColor3 = state
        and Color3.fromRGB(125, 205, 145)
        or Color3.fromRGB(145, 145, 145)

    button.BackgroundColor3 = state
        and Color3.fromRGB(35, 58, 43)
        or Color3.fromRGB(43, 44, 47)
end


rebirthToggle.Activated:Connect(function()
    autoRebirth = not autoRebirth
    updateToggle(rebirthToggle, autoRebirth)
end)

equipToggle.Activated:Connect(function()
    autoEquip = not autoEquip
    updateToggle(equipToggle, autoEquip)
end)

task.spawn(function()
    while running and gui.Parent do
        if autoRebirth
            and rebirthButton.Parent
            and rebirthButton.Visible
            and rebirthButton.Active then

            firesignal(rebirthButton.Activated)
            task.wait(REBIRTH_DELAY)
        else
            task.wait(0.25)
        end
    end
end)

task.spawn(function()
    while running and gui.Parent do
        if autoEquip
            and equipBestButton.Parent
            and equipBestButton.Visible
            and equipBestButton.Active then

            firesignal(equipBestButton.Activated)
            task.wait(EQUIP_DELAY)
        else
            task.wait(0.25)
        end
    end
end)


gui.Destroying:Connect(function()
    running = false
end)
