loadstring(game:HttpGet("https://raw.githubusercontent.com/unrexl/Scripts/refs/heads/main/AntiAfk9b7m"))()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local mainGUIs = player:WaitForChild("PlayerGui")
    :WaitForChild("MainGUIs")

local rebirthButton = mainGUIs
    :WaitForChild("Rebirth")
    :WaitForChild("Buttons")
    :WaitForChild("RebirthButton")

local equipBestButton = mainGUIs
    :WaitForChild("Inventory")
    :WaitForChild("AutoSellBar")
    :WaitForChild("EquipBestButton")

local enabled = true

task.spawn(function()
    while enabled do
        if rebirthButton.Parent
            and rebirthButton.Visible
            and rebirthButton.Active then

            firesignal(rebirthButton.Activated)
            task.wait(2)
        else
            task.wait(1)
        end
    end
end)

task.spawn(function()
    while enabled do
        if equipBestButton.Parent
            and equipBestButton.Visible
            and equipBestButton.Active then

            firesignal(equipBestButton.Activated)
        end

        task.wait(5)
    end
end)
