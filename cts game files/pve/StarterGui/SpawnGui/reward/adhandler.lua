-- Script path: game:GetService("StarterGui").SpawnGui.reward.adhandler
-- Decompile time: 4.00 ms

local v1
local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local watch = Parent:WaitForChild("watch")
local v2 = Parent:WaitForChild("yen")
local xp = Parent:WaitForChild("xp")
local u36 = {
    Enum.AdAvailabilityResult.PlayerIneligible,
    Enum.AdAvailabilityResult.DeviceIneligible,
    Enum.AdAvailabilityResult.PublisherIneligible,
    Enum.AdAvailabilityResult.ExperienceIneligible,
}

function isIneligible(a1) -- Line: 20; upvalues: u36 (val)
    for i, v in ipairs(u36) do
        if a1 == v then
            return true
        end
    end

    return false
end

function checkForAds() -- Line: 30; upvalues: AdService (val), LocalPlayer (val), Parent (val)
    local success, err = pcall(function() -- Line: 31; upvalues: AdService (upval)
        return AdService:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo)
    end)

    if LocalPlayer:GetAttribute("zonky") and LocalPlayer:GetAttribute("debug") then
        warn(success, err, err.AdAvailabilityResult)
    end

    if success and err.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
        Parent.Visible = true
        return true
    end

    if not isIneligible(err.AdAvailabilityResult) then
        return
    end

    Parent.Visible = false

    return false
end

function comma_value(a1) -- Line: 53
    local v1, v2
    local v3 = a1

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        k = v2
        v3 = v1
    until k == 0

    return v3
end

watch.MouseButton1Click:Connect(function() -- Line: 64; upvalues: Parent (val), ReplicatedStorage (val)
    Parent.Visible = false
    ReplicatedStorage:WaitForChild("adreward"):FireServer()
end)

ReplicatedStorage:WaitForChild("adreward").OnClientEvent:Connect(function(a1, a2) -- Line: 69
end)

while task.wait(1) do
    if ReplicatedStorage.Intermission.Value
        or not LocalPlayer:GetAttribute("lastmatchrewards")
        or not (100 <= LocalPlayer:GetAttribute("lastmatchrewards").X) then
        Parent.Visible = false
    else
        v1 = LocalPlayer:GetAttribute("lastmatchrewards")
        v2.Text = ("+%* 💴"):format(v1 and comma_value(v1.X) or 0)
        xp.Text = ("+%* XP"):format(v1 and comma_value(v1.Y) or 0)

        checkForAds()
    end
end