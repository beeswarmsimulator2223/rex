-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getAvatarAssets
-- Decompile time: 3.22 ms

local Parent_2 = script.Parent.Parent
local Players = game:GetService("Players")
local Constants = require(Parent_2.Constants)

local function getLocalPlayerCharacter() -- Line: 9; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return nil
    end

    return LocalPlayer.Character
end

return function(a1) -- Line: 18; upvalues: Players (val), Constants (val); types: a1: userdata?
    local v1
    local v2 = {}
    local v3 = {}

    if not a1 then
        local LocalPlayer = Players.LocalPlayer
        a1 = if LocalPlayer then LocalPlayer.Character else nil
    end

    if not a1 then
        return v2
    end

    local Humanoid = a1:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return v2
    end

    local HumanoidDescription = Humanoid:FindFirstChildOfClass("HumanoidDescription")

    if not HumanoidDescription then
        return v2
    end

    local v4 = nil
    local v5 = nil

    for i, j in Constants.AssetTypeIdStringToHumanoidDescriptionProp, v4, v5 do
        if Constants.AssetTypeIdToAccessoryTypeEnum[i] == nil then
            for k, n in string.split(HumanoidDescription[j] or "") do
                v1 = tonumber(n)

                if v1 and v1 ~= 0 and not v3[v1] then
                    v3[v1] = true
                    table.insert(v2, v1)
                end
            end
        end
    end

    for m, i5 in (HumanoidDescription:GetAccessories(true)) do
        if i5.AssetId and i5.AssetId ~= 0 and not v3[i5.AssetId] then
            v3[i5.AssetId] = true
            table.insert(v2, i5.AssetId)
        end
    end

    return v2
end