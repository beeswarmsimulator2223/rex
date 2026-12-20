-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.GetAssetIdsFromDescription
-- Decompile time: 3.32 ms

local CorePackages = game:GetService("CorePackages")
local FFlagAXSpawnEffectSaveRoundTrip = (require(CorePackages.Workspace.Packages.AvatarExperienceFlags)).FFlagAXSpawnEffectSaveRoundTrip
local u11 = {
    "ClimbAnimation",
    "Face",
    "FallAnimation",
    "GraphicTShirt",
    "Head",
    "IdleAnimation",
    "JumpAnimation",
    "LeftArm",
    "LeftLeg",
    "Pants",
    "RightArm",
    "RightLeg",
    "RunAnimation",
    "Shirt",
    "SwimAnimation",
    "Torso",
    "WalkAnimation",
}

return function(a1) -- Line: 28; upvalues: u11 (val), FFlagAXSpawnEffectSaveRoundTrip (val)
    local v1, v2
    local v3 = {}
    local v4 = a1

    for i, v in ipairs(u11) do
        v2 = v4[v]

        if typeof(v2) ~= "number" then
            if typeof(v2) == "string" and v2 ~= "" then
                for i2 in v2:gmatch("([%d]+),?") do
                    table.insert(v3, (tonumber(i2)))
                end
            end
        elseif v2 > 0 then
            table.insert(v3, v2)
        elseif typeof(v2) == "string" and v2 ~= "" then
            for j in v2:gmatch("([%d]+),?") do
                table.insert(v3, (tonumber(j)))
            end
        end
    end

    for i3, k in ipairs((v4:GetAccessories(true))) do
        table.insert(v3, k.AssetId)
    end

    local v5 = v4:GetChildren()
    local v6 = nil
    local v7 = nil

    for n, m in v5, v6, v7 do
        if m:IsA("MakeupDescription") then
            if 0 < m.AssetId then
                table.insert(v3, m.AssetId)
            end
        elseif FFlagAXSpawnEffectSaveRoundTrip and m:IsA("AvatarEffectDescription") and 0 < m.AssetId then
            table.insert(v3, m.AssetId)
        end
    end

    local Emotes = v4:GetEmotes()

    for i4, i5 in ipairs((v4:GetEquippedEmotes())) do
        v1 = Emotes[i5.Name]

        if v1 then
            for i6, i62 in ipairs(v1) do
                table.insert(v3, i62)
            end
        end
    end

    return v3
end