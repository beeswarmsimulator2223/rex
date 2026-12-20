-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.side.reward.adhandler
-- Decompile time: 3.62 ms

local AdService = game:GetService("AdService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local watch = Parent:WaitForChild("watch")
local yen = Parent:WaitForChild("yen")
local xp = Parent:WaitForChild("xp")
local Intermission = ReplicatedStorage:WaitForChild("Intermission")
local adreward = ReplicatedStorage:WaitForChild("adreward")
local u38 = {
    [Enum.AdAvailabilityResult.PlayerIneligible] = true,
    [Enum.AdAvailabilityResult.DeviceIneligible] = true,
    [Enum.AdAvailabilityResult.PublisherIneligible] = true,
    [Enum.AdAvailabilityResult.ExperienceIneligible] = true,
}
local u47 = false
local u48 = false
local u49 = false

function comma(a1) -- Line: 29
    local v1, v2
    local v3 = tostring(a1)

    repeat
        v1, v2 = v3:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

function offer() -- Line: 39; upvalues: LocalPlayer (val), Intermission (val)
    local Attribute = LocalPlayer:GetAttribute("lastmatchrewards")

    if not Intermission.Value and typeof(Attribute) == "Vector2" and not (Attribute.X < 100) then
        return Attribute
    end
end

function refresh() -- Line: 48; upvalues: yen (val), xp (val), Parent (val), u47 (ref), u48 (ref)
    local v1 = offer()

    if v1 then
        yen.Text = ("+%* 💴"):format((comma(v1.X)))
        xp.Text = ("+%* XP"):format((comma(v1.Y)))
    end

    Parent:SetAttribute("want", not (v1 == nil) and u47 and not u48 or nil)
end

function check() -- Line: 59; upvalues: u49 (ref), AdService (val), LocalPlayer (val), u47 (ref), u38 (val)
    if not u49 and offer() then
        u49 = true
        local success, err = pcall(AdService.GetAdAvailabilityNowAsync, AdService, Enum.AdFormat.RewardedVideo)
        local AdAvailabilityResult = success and err and err.AdAvailabilityResult

        if LocalPlayer:GetAttribute("zonky") and LocalPlayer:GetAttribute("debug") then
            warn(success, err, AdAvailabilityResult)
        end

        if AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable then
            u47 = true
        elseif u38[AdAvailabilityResult] then
            u47 = false
        end

        u49 = false
        refresh()

        return
    end

    refresh()
end

watch.MouseButton1Click:Connect(function() -- Line: 85; upvalues: u48 (ref), adreward (val)
    if u48 then
        return
    end

    u48 = true
    refresh()
    adreward:FireServer()
end)

adreward.OnClientEvent:Connect(function() -- Line: 94; upvalues: u48 (ref)
    u48 = false
    check()
end)

;(LocalPlayer:GetAttributeChangedSignal("lastmatchrewards")):Connect(check)
;(Intermission:GetPropertyChangedSignal("Value")):Connect(check)

while true do
    check()
    task.wait(5)
end