-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.EmissiveMapAllowed.EmissiveMapAllowed
-- Decompile time: 4.96 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateEmissiveMapAllowed = require(Parent.flags.getFFlagUGCValidateEmissiveMapAllowed)
local getFFlagUGCValidateDecalBlockEmissives = require(Parent.flags.getFFlagUGCValidateDecalBlockEmissives)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.MAKEUP,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.consumerConfig,
        ValidationEnums.SharedDataMember.rootInstance,
    },
    fflag = function()
        -- Line: 27
        -- upvalues: getFFlagUGCValidateEmissiveMapAllowed (val), getFFlagUGCValidateDecalBlockEmissives (val)
        return getFFlagUGCValidateEmissiveMapAllowed() or getFFlagUGCValidateDecalBlockEmissives()
    end,
    expectedFailures = {},
}

local function hasEmissiveMask(a1) -- Line: 32; types: a1: userdata
    return a1.EmissiveMaskContent.SourceType ~= Enum.ContentSourceType.None
end

local function isDecalEmissive(a1) -- Line: 37; types: a1: userdata
    local EmissiveTint = a1.EmissiveTint
    local v1 = a1.EmissiveMaskContent.SourceType ~= Enum.ContentSourceType.None

    if not v1 then
        v1 = true

        if not (1e-05 < (math.abs(a1.EmissiveStrength - 1))) then
            v1 = true

            if not (1e-05 < (math.abs(EmissiveTint.R - 1))) then
                v1 = true

                if not (1e-05 < (math.abs(EmissiveTint.G - 1))) then
                    v1 = 1e-05 < (math.abs(EmissiveTint.B - 1))
                end
            end
        end
    end

    return v1
end

local function reportEmissiveDecals(a1, a2)
    -- Line: 47
    -- upvalues: isDecalEmissive (val), ErrorSourceStrings (val)
    -- types: a2: table
    for i, j in a2 do
        if j:IsA("Decal") and isDecalEmissive(j) then
            a1:fail(
                ErrorSourceStrings.Keys.EmissiveMap_NotAllowedOnDecal,
                {InstancePath = j:GetFullName()}
            )
        end
    end
end

local function reportInExperienceEmissive(a1, a2, a3)
    -- Line: 58
    -- upvalues: ValidationEnums (val), ErrorSourceStrings (val)
    -- types: a2: table
    local v1 = true

    if a3.consumerEnv ~= ValidationEnums.ConsumerEnv.IEC then
        v1 = a3.backendConfigs.universeId ~= nil
    end

    if not v1 then
        return
    end

    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        if j:IsA("SurfaceAppearance")
            and j.EmissiveMaskContent.SourceType ~= Enum.ContentSourceType.None then
            a1:fail(ErrorSourceStrings.Keys.EmissiveMap_NotAllowedInExperience)
            return
        end
    end
end

function v1.run(a1, a2)
    -- Line: 79
    -- upvalues: getFFlagUGCValidateDecalBlockEmissives (val), reportEmissiveDecals (val)
    -- upvalues: getFFlagUGCValidateEmissiveMapAllowed (val), reportInExperienceEmissive (val)
    local rootInstance = a2.rootInstance
    local Descendants = rootInstance:GetDescendants()

    table.insert(Descendants, rootInstance)

    if getFFlagUGCValidateDecalBlockEmissives() then
        reportEmissiveDecals(a1, Descendants)
    end

    if getFFlagUGCValidateEmissiveMapAllowed() then
        reportInExperienceEmissive(a1, Descendants, a2.consumerConfig)
    end
end

return v1