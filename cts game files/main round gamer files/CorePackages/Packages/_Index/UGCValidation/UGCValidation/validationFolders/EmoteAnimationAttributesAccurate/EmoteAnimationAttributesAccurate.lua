-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.EmoteAnimationAttributesAccurate.EmoteAnimationAttributesAccurate
-- Decompile time: 3.70 ms

local Parent = script.Parent.Parent.Parent
local PublishService = game:GetService("PublishService")
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

game:DefineFastFlag("UGCValidateEmoteAttributes", false)

local v1 = {}
local EmoteIsUGCAttributeName = Constants.EmoteIsUGCAttributeName
local EmoteMaxPartTranslationAttributeName = Constants.EmoteMaxPartTranslationAttributeName

local function toFiniteNumber(a1) -- Line: 18
    if typeof(a1) == "number" and a1 > (-1 / 0) and a1 < (1 / 0) then
        return a1
    end

    return nil
end

v1.categories = {ValidationEnums.UploadCategory.EMOTE_ANIMATION}
v1.requiredData = {}
v1.conditionalData = {ValidationEnums.SharedDataMember.curveAnimations}

function v1.fflag() -- Line: 30
    return game:GetFastFlag("UGCValidateEmoteAttributes")
        and game:GetEngineFeature("EngineTagEmoteMaxPartTranslation")
end

v1.expectedFailures = {}
v1.prereqTests = {}

function v1.run(a1, a2)
    -- Line: 36
    -- upvalues: EmoteIsUGCAttributeName (val), ErrorSourceStrings (val), EmoteMaxPartTranslationAttributeName (val)
    -- upvalues: PublishService (val)
    local Attribute, Attribute_2, v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a2.curveAnimations, v4, v5 do
        if j:GetAttribute(EmoteIsUGCAttributeName) ~= true then
            v6:fail(ErrorSourceStrings.Keys.EmoteAnimation_InvalidUGCAttribute)
            return
        end

        Attribute = j:GetAttribute(EmoteMaxPartTranslationAttributeName)

        if (if typeof(Attribute) ~= "number" then
            nil
        else
            if not (Attribute > (-1 / 0)) then nil else if not (Attribute < (1 / 0)) then nil else Attribute)
            == nil then
            v6:fail(ErrorSourceStrings.Keys.EmoteAnimation_InvalidMaxPartTranslationAttribute)
            return
        end

        v2 = j:Clone()
        PublishService:TagEmoteAnimation(v2)

        Attribute_2 = v2:GetAttribute(EmoteMaxPartTranslationAttributeName)
        v3 = if typeof(Attribute_2) ~= "number" then
            nil
        else
            if not (Attribute_2 > (-1 / 0)) then nil else if not (Attribute_2 < (1 / 0)) then nil else Attribute_2

        v2:Destroy()

        if v3 == nil then
            v6:fail(ErrorSourceStrings.Keys.EmoteAnimation_MaxPartTranslationCalcFailed)
            return
        end

        if 1e-05 < (math.abs(v1 - v3)) then
            v6:fail(
                ErrorSourceStrings.Keys.EmoteAnimation_MaxPartTranslationMismatch,
                {taggedTranslation = tostring(v1), calculatedTranslation = tostring(v3)}
            )
            return
        end
    end
end

return v1