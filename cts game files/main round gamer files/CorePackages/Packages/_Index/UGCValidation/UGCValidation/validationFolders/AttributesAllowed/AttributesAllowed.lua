-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.AttributesAllowed.AttributesAllowed
-- Decompile time: 4.57 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateCurveAnimAttributes = require(Parent.flags.getFFlagUGCValidateCurveAnimAttributes)
local getFFlagUGCValidateMakeupCategoryParity = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local getFFlagUGCValidateR15FixedAttributes = require(Parent.flags.getFFlagUGCValidateR15FixedAttributes)

game:DefineFastFlag("UGCValidateAllowEmoteAttributes", false)

local v1 = {}
local u38 = {
    [Constants.EmoteIsUGCAttributeName] = true,
    [Constants.EmoteMaxPartTranslationAttributeName] = true,
}
local AllAssetUploadCategories = if not getFFlagUGCValidateMakeupCategoryParity() then
    Constants.AllAssetUploadCategoriesIncludingMakeup
else
    Constants.AllAssetUploadCategories
v1.categories = AllAssetUploadCategories
v1.requiredData = {
    ValidationEnums.SharedDataMember.rootInstance,
    ValidationEnums.SharedDataMember.consumerConfig,
    ValidationEnums.SharedDataMember.hsrAssets,
}

if getFFlagUGCValidateCurveAnimAttributes() then
    table.insert(v1.requiredData, ValidationEnums.SharedDataMember.curveAnimations)
end

v1.expectedFailures = {}

local function hasOnlyAllowedAttribute(a1, a2, a3)
    -- Line: 40
    -- upvalues: Constants (val)
    -- types: a1: table, a2: boolean, a3: table?
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, a3

    for i, j in a1, v1, v2 do
        if v3 and i == Constants.AlternateMeshIdAttributeName then
            continue
        end

        if v4 and v4[i] then
            continue
        end

        if i ~= Constants.GUIDAttributeName
            or typeof(j) ~= "string"
            or Constants.GUIDAttributeMaxLength < (string.len(j)) then
            return false
        end
    end

    return true
end

local function reportInstanceWithDisallowedAttributes(a1, a2)
    -- Line: 69
    -- upvalues: ErrorSourceStrings (val)
    -- types: a2: userdata
    a1:fail(
        ErrorSourceStrings.Keys.NoAttributes,
        {RootInstanceName = a2.Name, InstanceNameList = a2:GetFullName()}
    )
end

local function walkInstanceTree(a1, a2, a3, a4)
    -- Line: 77
    -- upvalues: hasOnlyAllowedAttribute (val), ErrorSourceStrings (val), Constants (val)
    -- types: a2: userdata, a3: boolean, a4: table?
    local AlternateMeshIdAttributeName

    if not hasOnlyAllowedAttribute(a2:GetAttributes(), a3, a4) then
        a1:fail(
            ErrorSourceStrings.Keys.NoAttributes,
            {RootInstanceName = a2.Name, InstanceNameList = a2:GetFullName()}
        )
    end

    local v1, v2 = a3, a1

    for i, j in a2:GetDescendants() do
        if v1 then
            AlternateMeshIdAttributeName = Constants.AlternateMeshIdAttributeName

            if not j:GetAttribute(AlternateMeshIdAttributeName) and next(j:GetAttributes()) ~= nil then
                v2:fail(
                    ErrorSourceStrings.Keys.NoAttributes,
                    {RootInstanceName = j.Name, InstanceNameList = j:GetFullName()}
                )
            end
        elseif next(j:GetAttributes()) ~= nil then
            v2:fail(
                ErrorSourceStrings.Keys.NoAttributes,
                {RootInstanceName = j.Name, InstanceNameList = j:GetFullName()}
            )
        end
    end
end

function v1.run(a1, a2)
    -- Line: 97
    -- upvalues: ValidationEnums (val), walkInstanceTree (val), getFFlagUGCValidateR15FixedAttributes (val)
    -- upvalues: getFFlagUGCValidateCurveAnimAttributes (val), u38 (val)
    local v1
    walkInstanceTree(a1, a2.rootInstance, a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC)

    if getFFlagUGCValidateR15FixedAttributes()
        and a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend
        and a2.r15LegacyDuplicateRoot ~= nil then
        walkInstanceTree(a1, a2.r15LegacyDuplicateRoot, v1)
    end

    local hsrAssets = a2.hsrAssets
    local v2 = nil
    local v3 = nil
    local v4, v5 = a2, a1

    for i, j in hsrAssets, v2, v3 do
        for k, n in j do
            walkInstanceTree(v5, n, v1)
        end
    end

    if getFFlagUGCValidateCurveAnimAttributes() then
        local v6 = if not game:GetFastFlag("UGCValidateAllowEmoteAttributes") then
            nil
        else
            if v4.uploadCategory ~= ValidationEnums.UploadCategory.EMOTE_ANIMATION then
                nil
            else
                u38

        for m, i5 in v4.curveAnimations do
            walkInstanceTree(v5, i5, v1, v6)
        end
    end
end

return v1