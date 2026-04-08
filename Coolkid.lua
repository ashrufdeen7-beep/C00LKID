-- CUSTOM COOLKID SCRIPT
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")

-- 1. CHANGE SKYBOX
for _, obj in pairs(Lighting:GetChildren()) do
    if obj:IsA("Sky") then obj:Destroy() end
end
local sky = Instance.new("Sky", Lighting)
local decalID = "rbxassetid://18569773210"
sky.SkyboxBk = decalID sky.SkyboxDn = decalID sky.SkyboxFt = decalID
sky.SkyboxLf = decalID sky.SkyboxRt = decalID sky.SkyboxUp = decalID

-- 2. RANDOM SCARY MUSIC
local sound = Instance.new("Sound", game.Workspace)
sound.SoundId = "rbxassetid://1843391637"
sound.Looped = true
sound:Play()

-- 3. KILL ALL & TELEPORT LOOP
task.spawn(function()
    while true do
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= Players.LocalPlayer and plr.Character then
                -- Kill
                if plr.Character:FindFirstChild("Humanoid") then
                    plr.Character.Humanoid.Health = 0
                end
                -- Teleport to random spot
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = CFrame.new(math.random(-150, 150), 50, math.random(-150, 150))
                end
            end
        end
        task.wait(60)
    end
end)
