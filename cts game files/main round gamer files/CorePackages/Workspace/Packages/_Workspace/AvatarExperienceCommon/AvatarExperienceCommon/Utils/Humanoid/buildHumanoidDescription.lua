-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.buildHumanoidDescription
-- Decompile time: 5.91 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local mutedError = (require(Parent.Loggers)).mutedError
local Constants = require(AvatarExperienceCommon.Constants)
local FFlagAXSpawnEffectSaveRoundTrip = (require(Parent.AvatarExperienceFlags)).FFlagAXSpawnEffectSaveRoundTrip
local createHumanoidDescriptionAccessoryInfo = require(AvatarExperienceCommon.Utils.Humanoid.createHumanoidDescriptionAccessoryInfo)
local setAvatarEffectDescriptions = require(AvatarExperienceCommon.Utils.Humanoid.setAvatarEffectDescriptions)
local setMakeupDescriptions = require(AvatarExperienceCommon.Utils.Humanoid.setMakeupDescriptions)
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local isSpawnEffectAssetType = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)

local function applyCurrentAssets(a1, a2)
    -- Line: 25
    -- upvalues: Constants (val), createHumanoidDescriptionAccessoryInfo (val), isMakeupAssetType (val)
    -- upvalues: FFlagAXSpawnEffectSaveRoundTrip (val), isSpawnEffectAssetType (val), mutedError (val)
    -- upvalues: setMakeupDescriptions (val), setAvatarEffectDescriptions (val)
    -- types: a1: userdata, a2: table?
    if a2 then
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil
        local v8, v9 = a1, a2

        for i, j in a2, v6, v7 do
            v3 = {}
            v4 = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE[i]
            v1 = j
            v2 = nil

            for k, n in v1, v2 do
                if not v4 then
                    table.insert(v3, k)
                else
                    table.insert(v5, (createHumanoidDescriptionAccessoryInfo(i, k, n)))
                end
            end

            if v4 == nil and #v3 > 0 then
                v1 = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[i]
                v2 = table.concat(v3, ",")

                if v1 then
                    v8[v1] = v2
                elseif i ~= Constants.ASSET_TYPE_NAME_TO_ID_STRING.Gear and not isMakeupAssetType(i) then
                    if not FFlagAXSpawnEffectSaveRoundTrip or not isSpawnEffectAssetType(i) then
                        mutedError(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
                    end
                end
            end
        end

        v8:SetAccessories(v5, true)
        setMakeupDescriptions(v8, v9)

        if FFlagAXSpawnEffectSaveRoundTrip then
            setAvatarEffectDescriptions(v8, v9)
        end
    end
end

local function applyAvatarScales(a1, a2) -- Line: 69; upvalues: Constants (val); types: a2: table?
    if a2 then
        for i, j in a2 do
            a1[Constants.HUMANOID_DESCRIPTION_SCALE_TO_NAME[i]] = j
        end
    end
end

local function applyBodyColor3s(a1, a2) -- Line: 79; upvalues: Constants (val); types: a2: table?
    if a2 then
        for i, j in a2 do
            a1[Constants.BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION[i]] = j
        end
    end
end

local function applyEmotes(a1, a2) -- Line: 90; types: a1: userdata, a2: table?
    if a2 then
        local v1
        local v2 = {}
        local v3 = {}

        for i, j in a2 do
            v1 = tostring(j.assetId)
            v2[v1] = {(tonumber(j.assetId))}

            table.insert(
                v3,
                {Slot = j.position, Name = tostring(j.assetId)}
            )
        end

        a1:SetEmotes(v2)
        a1:SetEquippedEmotes(v3)
    end
end

return function(a1)
    -- Line: 111
    -- upvalues: applyCurrentAssets (val), Constants (val), applyEmotes (val)
    -- types: a1: table
    local HumanoidDescription = Instance.new("HumanoidDescription")
    applyCurrentAssets(HumanoidDescription, a1.currentAssets)

    local avatarScales = a1.avatarScales

    if avatarScales then
        for i, j in avatarScales do
            HumanoidDescription[Constants.HUMANOID_DESCRIPTION_SCALE_TO_NAME[i]] = j
        end
    end

    local bodyColor3s = a1.bodyColor3s

    if bodyColor3s then
        for k, n in bodyColor3s do
            HumanoidDescription[Constants.BODY_PART_FOR_SKIN_COLORING_ID_TO_HUMANOID_DESCRIPTION[k]] = n
        end
    end

    applyEmotes(HumanoidDescription, a1.emotesSlotInfo)

    return HumanoidDescription
end