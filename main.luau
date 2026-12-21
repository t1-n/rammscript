loadstring(game:HttpGet("https://raw.githubusercontent.com/unrexl/Scripts/refs/heads/main/AntiAfk9b7m"))()

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local rebirthButton = player.PlayerGui
    :WaitForChild("MainGUIs")
    :WaitForChild("Rebirth")
    :WaitForChild("Buttons")
    :WaitForChild("RebirthButton")

local enabled = true

while enabled do
    if rebirthButton.Visible and rebirthButton.Active then
        firesignal(rebirthButton.Activated)
        task.wait(2) -- Avoid repeated clicks
    else
        task.wait(1)
    end
end


