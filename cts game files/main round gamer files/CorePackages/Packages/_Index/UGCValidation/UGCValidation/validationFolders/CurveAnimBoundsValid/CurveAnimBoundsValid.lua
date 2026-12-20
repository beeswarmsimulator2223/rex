-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimBoundsValid.CurveAnimBoundsValid
-- Decompile time: 4.74 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidateAnimationHeightTol = require(Parent.flags.GetFStringUGCValidateAnimationHeightTol)
local GetFStringUGCValidationMaxAnimationBounds = require(Parent.flags.GetFStringUGCValidationMaxAnimationBounds)
local getFIntUGCValidateMaxAnimationFPS = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.curveAnimations,
        ValidationEnums.SharedDataMember.curveAnimComputedFrames,
    },
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function validateCurveAnimClip(a1, a2)
    -- Line: 21
    -- upvalues: getFIntUGCValidateMaxAnimationFPS (val), GetFStringUGCValidateAnimationHeightTol (val)
    -- upvalues: GetFStringUGCValidationMaxAnimationBounds (val), ErrorSourceStrings (val)
    local CurveAnim_PartTooFar, CurveAnim_PartTooLow, animation_2, animation_3, v1
    local animation = a2.animation and a2.animation:GetFullName()
    local animFrames = a2.animFrames
    local animLength = a2.animLength
    local v2 = 1 / getFIntUGCValidateMaxAnimationFPS()
    local v3 = GetFStringUGCValidateAnimationHeightTol.asNumber()
    local v4 = GetFStringUGCValidationMaxAnimationBounds.asNumber()
    local v5 = nil
    local v6 = nil

    for i, j in animFrames, v5, v6 do
        for k, n in j do
            if n.Position.Y < v3 then
                v1 = {
                    time = string.format("%.2f", (math.min(animLength, (i - 1) * v2))),
                    bodyPart = k,
                    height = string.format("%.2f", n.Position.Y),
                    minHeight = GetFStringUGCValidateAnimationHeightTol.asString(),
                }

                if animation then
                    v1.animationName = animation
                end

                CurveAnim_PartTooLow = ErrorSourceStrings.Keys.CurveAnim_PartTooLow
                animation_2 = v7.animation

                v8:fail(CurveAnim_PartTooLow, v1, animation_2)

                return
            end

            if v4 < n.Position.Magnitude then
                v1 = {
                    time = string.format("%.2f", (math.min(animLength, (i - 1) * v2))),
                    bodyPart = k,
                    distance = string.format("%.2f", n.Position.Magnitude),
                    maxDistance = GetFStringUGCValidationMaxAnimationBounds.asString(),
                }

                if animation then
                    v1.animationName = animation
                end

                CurveAnim_PartTooFar = ErrorSourceStrings.Keys.CurveAnim_PartTooFar
                animation_3 = v7.animation

                v8:fail(CurveAnim_PartTooFar, v1, animation_3)

                return
            end
        end
    end
end

function v1.run(a1, a2) -- Line: 62; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1