-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Animation_Duration.Measure_Animation_Duration
-- Decompile time: 1.70 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getAQEmotePartData = require(Parent.util.getAQEmotePartData)
local getEngineFeatureEngineUGCValidateEmoteAnimationExport = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local getFFlagUGCValidateAQEmoteDuration = require(Parent.flags.getFFlagUGCValidateAQEmoteDuration)
local GetFStringUGCValidateCurveAnimationMinLength = require(Parent.flags.GetFStringUGCValidateCurveAnimationMinLength)
local GetFStringUGCValidationMaxAnimationLength = require(Parent.flags.GetFStringUGCValidationMaxAnimationLength)

return {
    categories = {ValidationEnums.UploadCategory.EMOTE_ANIMATION},
    fflag = function()
        -- Line: 15
        -- upvalues: getEngineFeatureEngineUGCValidateEmoteAnimationExport (val)
        -- upvalues: getFFlagUGCValidateAQEmoteDuration (val)
        return getEngineFeatureEngineUGCValidateEmoteAnimationExport()
            and getFFlagUGCValidateAQEmoteDuration()
    end,
    run = function(a1, a2)
        -- Line: 22
        -- upvalues: getAQEmotePartData (val), GetFStringUGCValidateCurveAnimationMinLength (val)
        -- upvalues: GetFStringUGCValidationMaxAnimationLength (val), ErrorSourceStrings (val)
        local v1 = getAQEmotePartData(a2.aqsSummaryData and a2.aqsSummaryData.Measure_Animation_Duration)

        if not v1 or v1.duration_seconds == nil then
            error("Can't find Measure_Animation_Duration.duration_seconds")
        end

        local v2 = tonumber(v1.duration_seconds) or 0
        local v3 = GetFStringUGCValidateCurveAnimationMinLength.asNumber()
        local v4 = GetFStringUGCValidationMaxAnimationLength.asNumber()

        if v2 <= v3 then
            a1:fail(
                ErrorSourceStrings.Keys.AQSFail_AnimationTooShort,
                {duration = tostring(v2), minLength = tostring(v3)}
            )
            return
        end

        if v4 < v2 then
            a1:fail(
                ErrorSourceStrings.Keys.AQSFail_AnimationTooLong,
                {duration = tostring(v2), maxLength = tostring(v4)}
            )
        end
    end,
}