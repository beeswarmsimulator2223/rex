-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.AvatarMoment.resolveOutfit
-- Decompile time: 3.94 ms

local Players = game:GetService("Players")
local R15 = Enum.HumanoidRigType.R15

local function gearAssetIdFromAssets(a1) -- Line: 71
    local AssetType, Id_2

    if typeof(a1) ~= "table" then
        return nil
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if typeof(j) == "table" then
            AssetType = j.AssetType or j.assetType

            if (if typeof(AssetType) ~= "table" then nil else AssetType.Id or AssetType.id)
                == Enum.AssetType.Gear.Value then
                Id_2 = j.Id or j.id

                if typeof(Id_2) == "number" and Id_2 > 0 then
                    return Id_2
                end
            end
        end
    end

    return nil
end

local function resolveDetails(a1) -- Line: 102; upvalues: R15 (val), gearAssetIdFromAssets (val); types: a1: number
    local success, err = pcall(function() -- Line: 103; upvalues: a1 (val)
        return (game:GetService("AvatarEditorService")):GetOutfitDetailsAsync(a1)
    end)

    if success and typeof(err) == "table" then
        local v1 = {}
        local PlayerAvatarType = err.PlayerAvatarType
        local v2 = true

        if PlayerAvatarType ~= "R6" then
            v2 = PlayerAvatarType == "R15"
        end

        if not v2 then
            warn((("resolveOutfit: unrecognized PlayerAvatarType %*, assuming R15"):format(PlayerAvatarType)))
        end

        v1.rigType = if PlayerAvatarType ~= "R6" then R15 else Enum.HumanoidRigType.R6
        v1.gearAssetId = gearAssetIdFromAssets(err.Assets)

        return v1
    end

    warn((("resolveOutfit: outfit %* details unavailable, assuming R15 (%*)"):format(a1, err)))

    return {rigType = R15}
end

local function resolveUserDetails(a1)
    -- Line: 145
    -- upvalues: Players (val), R15 (val), gearAssetIdFromAssets (val)
    -- types: a1: number
    local success, err = pcall(function() -- Line: 146; upvalues: Players (upval), a1 (val)
        return Players:GetCharacterAppearanceInfoAsync(a1)
    end)

    if success and typeof(err) == "table" then
        local v1 = {}
        local playerAvatarType = err.playerAvatarType
        local v2 = true

        if playerAvatarType ~= "R6" then
            v2 = playerAvatarType == "R15"
        end

        if not v2 then
            warn((("resolveOutfit: unrecognized PlayerAvatarType %*, assuming R15"):format(playerAvatarType)))
        end

        v1.rigType = if playerAvatarType ~= "R6" then R15 else Enum.HumanoidRigType.R6
        v1.gearAssetId = gearAssetIdFromAssets(err.assets)

        return v1
    end

    warn((("resolveOutfit: user %* appearance info unavailable, assuming R15 (%*)"):format(a1, err)))

    return {rigType = R15}
end

return {
    resolve = function(a1) -- Line: 123; upvalues: Players (val), resolveDetails (val); types: a1: number
        local success, err = pcall(function() -- Line: 124; upvalues: Players (upval), a1 (val)
            return Players:GetHumanoidDescriptionFromOutfitIdAsync(a1)
        end)

        if not success or typeof(err) ~= "Instance" then
            error((("resolveOutfit: outfit %* did not resolve (%*)"):format(a1, err)))
        end

        local v1 = resolveDetails(a1)

        return {rigType = v1.rigType, humanoidDescription = err, gearAssetId = v1.gearAssetId}
    end,
    resolveUser = function(a1) -- Line: 166; upvalues: Players (val), resolveUserDetails (val); types: a1: number
        local success, err = pcall(function() -- Line: 167; upvalues: Players (upval), a1 (val)
            return Players:GetHumanoidDescriptionFromUserIdAsync(a1)
        end)

        if not success or typeof(err) ~= "Instance" then
            error((("resolveOutfit: user %* did not resolve (%*)"):format(a1, err)))
        end

        local v1 = resolveUserDetails(a1)

        return {rigType = v1.rigType, humanoidDescription = err, gearAssetId = v1.gearAssetId}
    end,
    rigTypeFromName = function(a1) -- Line: 59; upvalues: R15 (val); types: a1: string?
        local v1 = true

        if a1 ~= "R6" then
            v1 = a1 == "R15"
        end

        if not v1 then
            warn((("resolveOutfit: unrecognized PlayerAvatarType %*, assuming R15"):format(a1)))
        end

        if a1 == "R6" then
            return Enum.HumanoidRigType.R6
        end

        return R15
    end,
    isKnownAvatarType = function(a1) -- Line: 43; types: a1: string?
        local v1 = true

        if a1 ~= "R6" then
            v1 = a1 == "R15"
        end

        return v1
    end,
    gearAssetIdFromAssets = gearAssetIdFromAssets,
}