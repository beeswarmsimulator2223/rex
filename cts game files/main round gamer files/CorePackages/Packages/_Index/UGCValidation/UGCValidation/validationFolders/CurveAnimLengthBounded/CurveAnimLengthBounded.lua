-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimLengthBounded.CurveAnimLengthBounded
-- Decompile time: 2.72 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidateCurveAnimationMinLength = require(Parent.flags.GetFStringUGCValidateCurveAnimationMinLength)
local GetFStringUGCValidationMaxAnimationLength = require(Parent.flags.GetFStringUGCValidationMaxAnimationLength)
local getEngineFeatureEngineUGCValidateEmoteAnimationExport = require(Parent.flags.getEngineFeatureEngineUGCValidateEmoteAnimationExport)
local getFFlagUGCValidateAQEmoteDuration = require(Parent.flags.getFFlagUGCValidateAQEmoteDuration)
local v1 = {}
local v2 = getEngineFeatureEngineUGCValidateEmoteAnimationExport() and getFFlagUGCValidateAQEmoteDuration()
v1.categories = {}

if not v2 then
    table.insert(v1.categories, ValidationEnums.UploadCategory.EMOTE_ANIMATION)
end

table.insert(v1.categories, ValidationEnums.UploadCategory.ANIMATION)

v1.requiredData = {
    ValidationEnums.SharedDataMember.curveAnimations,
    ValidationEnums.SharedDataMember.curveAnimComputedFrames,
}
v1.expectedFailures = {}
v1.prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable}

local function validateCurveAnimClip(a1, a2)
    -- Line: 33
    -- upvalues: GetFStringUGCValidateCurveAnimationMinLength (val), GetFStringUGCValidationMaxAnimationLength (val)
    -- upvalues: ErrorSourceStrings (val)
    local animation_2 = a2.animation and a2.animation:GetFullName()
    local animLength = a2.animLength
    local v1 = GetFStringUGCValidateCurveAnimationMinLength.asNumber()

    if animLength <= v1 or GetFStringUGCValidationMaxAnimationLength.asNumber() < animLength then
        local v2 = {
            minLength = tostring(v1),
            maxLength = GetFStringUGCValidationMaxAnimationLength.asString(),
        }

        if animation_2 then
            v2.animationName = animation_2
        end

        a1:fail(ErrorSourceStrings.Keys.CurveAnim_InvalidLength, v2, a2.animation)
    end
end

function v1.run(a1, a2) -- Line: 51; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1