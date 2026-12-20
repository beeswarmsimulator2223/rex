-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Dynamic_Head.Measure_Dynamic_Head
-- Decompile time: 2.04 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidationDynamicHeadMinimumQualityPercent = require(Parent.flags.getFIntUGCValidationDynamicHeadMinimumQualityPercent)
local getFFlagUGCValidateAQScoreWarnings = require(Parent.flags.getFFlagUGCValidateAQScoreWarnings)
local getFFlagUGCValidateAQDisableLegacyDynamicHead = require(Parent.flags.getFFlagUGCValidateAQDisableLegacyDynamicHead)
local getFFlagUGCValidationShadowIsDynamicHead = require(Parent.flags.getFFlagUGCValidationShadowIsDynamicHead)
local v1 = {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    fflag = function() -- Line: 17; upvalues: getFFlagUGCValidateAQDisableLegacyDynamicHead (val)
        return not getFFlagUGCValidateAQDisableLegacyDynamicHead()
    end,
    shadowFlag = function()
        -- Line: 20
        -- upvalues: getFFlagUGCValidationShadowIsDynamicHead (val), getFFlagUGCValidateAQDisableLegacyDynamicHead (val)
        return getFFlagUGCValidationShadowIsDynamicHead()
            and not getFFlagUGCValidateAQDisableLegacyDynamicHead()
    end,
    knownAqsUserErrors = {
        INVALID_LANDMARKS = ErrorSourceStrings.Keys.DynamicHeadCageMisaligned,
        NO_FACS = ErrorSourceStrings.Keys.DynamicHeadNOFACS,
        MISSING_CAGE_INFO = ErrorSourceStrings.Keys.DynamicHeadMISSINGCAGE,
    },
}
local u45 = {
    left_eye_close = ErrorSourceStrings.Keys.DynamicHeadLeftEyeNotClose,
    right_eye_close = ErrorSourceStrings.Keys.DynamicHeadRightEyeNotClose,
    mouth_open = ErrorSourceStrings.Keys.DynamicHeadMouthNotOpen,
    is_happy = ErrorSourceStrings.Keys.DynamicHeadHappyNotShown,
    is_sad = ErrorSourceStrings.Keys.DynamicHeadSadNotShown,
}

function v1.run(a1, a2)
    -- Line: 38
    -- upvalues: u45 (val), getFIntUGCValidationDynamicHeadMinimumQualityPercent (val)
    -- upvalues: getFFlagUGCValidateAQScoreWarnings (val), ErrorSourceStrings (val)
    local Head = a2.aqsSummaryData.Measure_Dynamic_Head.Head
        or a2.aqsSummaryData.Measure_Dynamic_Head.Head_Geo

    if Head == nil then
        error("Measure_Dynamic_Head: AQS summary missing required fields")
        return
    end

    for i, j in u45 do
        if Head[i] ~= nil
            and (tonumber(Head[i])) <= getFIntUGCValidationDynamicHeadMinimumQualityPercent() / 100 then
            a1:fail(j)
        end
    end

    if getFFlagUGCValidateAQScoreWarnings()
        and Head.score ~= nil
        and tonumber(Head.score) ~= 100 then
        a1:warn(
            ErrorSourceStrings.Keys.AQSWarn_DynamicHead,
            {
                left_eye_close = string.format("%.2f", tonumber(Head.left_eye_close) or 0),
                right_eye_close = string.format("%.2f", tonumber(Head.right_eye_close) or 0),
                mouth_open = string.format("%.2f", tonumber(Head.mouth_open) or 0),
                is_happy = string.format("%.2f", tonumber(Head.is_happy) or 0),
                is_sad = string.format("%.2f", tonumber(Head.is_sad) or 0),
            }
        )
    end
end

return v1