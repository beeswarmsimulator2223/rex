-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.assetQualityFolders.Measure_Dynamic_Head_ML_Hybrid.Measure_Dynamic_Head_ML_Hybrid
-- Decompile time: 6.85 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local readAQSummaryNumber = require(Parent.util.readAQSummaryNumber)
local getFFlagUGCValidateAQDynamicHeadMLHybrid = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybrid)
local getFFlagUGCValidateAQDynamicHeadMLHybridShadow = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridShadow)
local getFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessages = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessages)
local getFFlagUGCValidateAQDynamicHeadMLHybridWarnings = require(Parent.flags.getFFlagUGCValidateAQDynamicHeadMLHybridWarnings)
local getFIntUGCValidationDynamicHeadMLEyesMinScorePerMillion = require(Parent.flags.getFIntUGCValidationDynamicHeadMLEyesMinScorePerMillion)
local getFIntUGCValidationDynamicHeadMLMouthMinScorePerMillion = require(Parent.flags.getFIntUGCValidationDynamicHeadMLMouthMinScorePerMillion)
local getFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillion = require(Parent.flags.getFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillion)
local getFIntUGCValidationDynamicHeadMinimumQualityPercent = require(Parent.flags.getFIntUGCValidationDynamicHeadMinimumQualityPercent)
local u52 = {
    step2a_left_eye_landmark_valid = ErrorSourceStrings.Keys.DynamicHeadCageMisalignedLeftEye,
    step2a_right_eye_landmark_valid = ErrorSourceStrings.Keys.DynamicHeadCageMisalignedRightEye,
    step2a_mouth_landmark_valid = ErrorSourceStrings.Keys.DynamicHeadCageMisalignedMouth,
}
local u59 = {
    step2b_deformation_left_eye_close = ErrorSourceStrings.Keys.DynamicHeadLeftEyeNotClose,
    step2b_deformation_right_eye_close = ErrorSourceStrings.Keys.DynamicHeadRightEyeNotClose,
    step2b_deformation_mouth_open = ErrorSourceStrings.Keys.DynamicHeadMouthNotOpen,
    step2b_deformation_happy = ErrorSourceStrings.Keys.DynamicHeadHappyNotShown,
    step2b_deformation_sad = ErrorSourceStrings.Keys.DynamicHeadSadNotShown,
}
local u70 = {
    step2b_deformation_left_eye_close = ErrorSourceStrings.Keys.FacsDeformation_LeftEyeNotClose,
    step2b_deformation_right_eye_close = ErrorSourceStrings.Keys.FacsDeformation_RightEyeNotClose,
    step2b_deformation_mouth_open = ErrorSourceStrings.Keys.FacsDeformation_MouthNotOpen,
    step2b_deformation_happy = ErrorSourceStrings.Keys.FacsDeformation_HappyNotShown,
    step2b_deformation_sad = ErrorSourceStrings.Keys.FacsDeformation_SadNotShown,
}
local v1 = {
    categories = {ValidationEnums.UploadCategory.DYNAMIC_HEAD},
    fflag = getFFlagUGCValidateAQDynamicHeadMLHybrid,
    shadowFlag = getFFlagUGCValidateAQDynamicHeadMLHybridShadow,
    knownAqsUserErrors = {
        MISSING_CAGE_INFO = ErrorSourceStrings.Keys.DynamicHeadMISSINGCAGE,
        NO_FACS = ErrorSourceStrings.Keys.DynamicHeadNOFACS,
    },
}

local function requireStageCompleted(a1, a2) -- Line: 79; types: a1: table, a2: string
    local v1 = a1[("%*_status"):format(a2)]

    if v1 ~= "completed" then
        error((("Measure_Dynamic_Head_ML_Hybrid: %* is %*, expected completed. "):format(a2, (tostring(v1)))) .. "A threshold here may be looser than the asset-quality cutoff.")
    end
end

local function meetsPerMillionCutoff(a1, a2) -- Line: 89; types: a1: number, a2: number
    return a2 / 1000000 <= a1
end

local function warnExpressionQuality(a1, a2) -- Line: 163; upvalues: ErrorSourceStrings (val); types: a2: table
    if a2.step2b_status == "completed" and a2.score ~= nil and tonumber(a2.score) ~= 100 then
        local function formatMetric(a1) -- Line: 168; upvalues: a2 (val); types: a1: string
            return string.format("%.2f", tonumber(a2[a1]) or 0)
        end

        a1:warn(
            ErrorSourceStrings.Keys.AQSWarn_DynamicHead,
            {
                left_eye_close = string.format("%.2f", tonumber(a2.step2b_deformation_left_eye_close) or 0),
                right_eye_close = string.format("%.2f", tonumber(a2.step2b_deformation_right_eye_close) or 0),
                mouth_open = string.format("%.2f", tonumber(a2.step2b_deformation_mouth_open) or 0),
                is_happy = string.format("%.2f", tonumber(a2.step2b_deformation_happy) or 0),
                is_sad = string.format("%.2f", tonumber(a2.step2b_deformation_sad) or 0),
            }
        )
    end
end

local u97 = {}

u97[1] = function(a1, a2)
    -- Line: 94
    -- upvalues: readAQSummaryNumber (val), getFIntUGCValidationDynamicHeadMLEyesMinScorePerMillion (val)
    -- upvalues: ErrorSourceStrings (val), getFIntUGCValidationDynamicHeadMLMouthMinScorePerMillion (val)
    -- types: a2: table
    local step1_status = a2.step1_status

    if step1_status ~= "completed" then
        error((("Measure_Dynamic_Head_ML_Hybrid: step1 is %*, expected completed. "):format((tostring(step1_status)))) .. "A threshold here may be looser than the asset-quality cutoff.")
    end

    local v1 = true
    local v2 = readAQSummaryNumber(a2, "step1_has_eyes_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1)

    if not (getFIntUGCValidationDynamicHeadMLEyesMinScorePerMillion() / 1000000 <= v2) then
        a1:fail(ErrorSourceStrings.Keys.FacialFeaturePresence_EyesMissing)

        v1 = false
    end

    local v3 = readAQSummaryNumber(a2, "step1_has_mouth_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1)

    if not (getFIntUGCValidationDynamicHeadMLMouthMinScorePerMillion() / 1000000 <= v3) then
        a1:fail(ErrorSourceStrings.Keys.FacialFeaturePresence_MouthMissing)

        v1 = false
    end

    return v1
end

u97[2] = function(a1, a2) -- Line: 113; upvalues: u52 (val); types: a2: table
    local _error_2, v1, v2
    local step2a_status = a2.step2a_status

    if step2a_status ~= "completed" then
        error((("Measure_Dynamic_Head_ML_Hybrid: step2a is %*, expected completed. "):format((tostring(step2a_status)))) .. "A threshold here may be looser than the asset-quality cutoff.")
    end

    local v3 = true

    for i, j in u52 do
        v2 = a2[i]

        if v2 == "0" then
            a1:fail(j)

            v3 = false
        elseif v2 ~= "1" then
            _error_2 = error
            v1 = tostring(v2)

            _error_2((("Measure_Dynamic_Head_ML_Hybrid: %* is not \"1\" or \"0\": %*"):format(i, v1)))
        end
    end

    return v3
end

u97[3] = function(a1, a2)
    -- Line: 130
    -- upvalues: getFIntUGCValidationDynamicHeadMinimumQualityPercent (val)
    -- upvalues: getFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessages (val), u70 (val), u59 (val)
    -- upvalues: readAQSummaryNumber (val)
    -- types: a2: table
    local step2b_status = a2.step2b_status

    if step2b_status ~= "completed" then
        error((("Measure_Dynamic_Head_ML_Hybrid: step2b is %*, expected completed. "):format((tostring(step2b_status)))) .. "A threshold here may be looser than the asset-quality cutoff.")
    end

    local v1 = true
    local v2 = getFIntUGCValidationDynamicHeadMinimumQualityPercent() / 100

    for i, j in if not getFFlagUGCValidateAQDynamicHeadMLHybridNewFacsMessages() then u59 else u70 do
        if readAQSummaryNumber(a2, i, "Measure_Dynamic_Head_ML_Hybrid") <= v2 then
            a1:fail(j)

            v1 = false
        end
    end

    return v1
end

u97[4] = function(a1, a2)
    -- Line: 149
    -- upvalues: readAQSummaryNumber (val), getFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillion (val)
    -- upvalues: ErrorSourceStrings (val)
    -- types: a2: table
    local step3_status = a2.step3_status

    if step3_status ~= "completed" then
        error((("Measure_Dynamic_Head_ML_Hybrid: step3 is %*, expected completed. "):format((tostring(step3_status)))) .. "A threshold here may be looser than the asset-quality cutoff.")
    end

    local v1 = readAQSummaryNumber(a2, "step3_animation_pass_score", "Measure_Dynamic_Head_ML_Hybrid", 0, 1)

    if getFIntUGCValidationDynamicHeadMLAnimationMinScorePerMillion() / 1000000 <= v1 then
        return true
    end

    a1:fail(ErrorSourceStrings.Keys.RenderedAnimation_RequiredExpressionsMissing)

    return false
end

function v1.run(a1, a2)
    -- Line: 187
    -- upvalues: u97 (val), getFFlagUGCValidateAQDynamicHeadMLHybridWarnings (val), warnExpressionQuality (val)
    local Measure_Dynamic_Head_ML_Hybrid = a2.aqsSummaryData.Measure_Dynamic_Head_ML_Hybrid

    if Measure_Dynamic_Head_ML_Hybrid == nil then
        error("Measure_Dynamic_Head_ML_Hybrid: missing AQS summary data")
    end

    local v1 = 0
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in Measure_Dynamic_Head_ML_Hybrid, v2, v3 do
        if i ~= "measurement_score" then
            v1 = v1 + 1

            for k, n in u97 do
                if not n(v4, j) then
                    break
                end
            end

            if getFFlagUGCValidateAQDynamicHeadMLHybridWarnings() then
                warnExpressionQuality(v4, j)
            end
        end
    end

    if v1 == 0 then
        error("Measure_Dynamic_Head_ML_Hybrid: AQS summary has no head mesh")
    end
end

return v1