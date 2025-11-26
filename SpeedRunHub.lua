local library = loadstring(game:HttpGet('https://raw.githubusercontent.com/jakepscripts/moonlib/main/moonlibv1.lua'))() 
local main = library:CreateWindow("Speed Run Simulator", "#19cf83", 9160626035)

main:CreateTab("Main")

main:CreateLabel("▶️ Scripts made by Dynamic on YT ◀️", "Main")

main:CreateButton("Give Earth Butterfly", "Main", function()
    local args = {[1]="Earth Butterfly",[2]=false}
    game:GetService("ReplicatedStorage").Remotes.CanBuyEgg:InvokeServer(unpack(args))
end)

main:CreateButton("Rebirth", "Main", function()
    game:GetService("ReplicatedStorage").Remotes.Rebirth:FireServer()
end)

local autofarm = false
main:CreateToggle("Auto Farm Orbs", "Main", function(state)
    autofarm = state
end)

main:CreateSlider("WalkSpeed", "Main", 16, 200, function(value)
    local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = value
    end
end)

main:CreateSlider("JumpPower", "Main", 50, 300, function(value)
    local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.JumpPower = value
    end
end)

spawn(function()
    while true do
        if autofarm then
            local orbs = workspace.GameAssets.GlobalAssets.OrbSpawns
            for _,v in pairs(orbs:GetChildren()) do
                if v:IsA("MeshPart") then
                    firetouchinterest(game.Players.LocalPlayer.Character.Head, v, 0)
                    firetouchinterest(game.Players.LocalPlayer.Character.Head, v, 1)
                elseif v:IsA("Model") and v:FindFirstChild("Orb.1") then
                    firetouchinterest(game.Players.LocalPlayer.Character.Head, v["Orb.1"], 0)
                    firetouchinterest(game.Players.LocalPlayer.Character.Head, v["Orb.1"], 1)
                end
            end
        end
        task.wait(0.1)
    end
end)

local UIS = game:GetService("UserInputService")
local guiOpen = true
UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.K then
        guiOpen = not guiOpen
        main:SetVisible(guiOpen)
    end
end)
