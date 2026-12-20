-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimRotationBounded.CurveAnimRotationBounded
-- Decompile time: 4.37 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFFlagUGCValidateCurveAnimRotationSpeed = require(Parent.flags.getFFlagUGCValidateCurveAnimRotationSpeed)
local getFIntUGCValidateMaxAnimationFPS = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local getFIntUGCValidationMaxAnimationRotationSpeedPerSecond = require(Parent.flags.getFIntUGCValidationMaxAnimationRotationSpeedPerSecond)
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
    -- Line: 22
    -- upvalues: getFFlagUGCValidateCurveAnimRotationSpeed (val), getFIntUGCValidateMaxAnimationFPS (val)
    -- upvalues: getFIntUGCValidationMaxAnimationRotationSpeedPerSecond (val), ErrorSourceStrings (val)
    local CurveAnim_RotationTooFast, animation, v1, v2, v3, v4, v5
    local animation_2 = a2.animation and a2.animation:GetFullName()

    if not getFFlagUGCValidateCurveAnimRotationSpeed() then
        return
    end

    local animFrames = a2.animFrames
    local v6 = 1 / getFIntUGCValidateMaxAnimationFPS()
    local v7 = getFIntUGCValidationMaxAnimationRotationSpeedPerSecond()
    local v8 = v7 / getFIntUGCValidateMaxAnimationFPS()
    local v9 = {}
    local v10 = nil
    local v11 = nil

    for i, j in animFrames, v10, v11 do
        for k, n in j do
            v1 = v9[k]

            if v1 then
                v2 = math.deg((math.abs((n:AngleBetween(v1)))))

                if v8 < v2 then
                    v3 = (i - 1) * v6
                    v4 = v2 * getFIntUGCValidateMaxAnimationFPS()
                    v5 = {
                        time = string.format("%.2f", v3),
                        bodyPart = k,
                        speed = string.format("%.2f", v4),
                        maxSpeed = tostring(v7),
                    }

                    if animation_2 then
                        v5.animationName = animation_2
                    end

                    CurveAnim_RotationTooFast = ErrorSourceStrings.Keys.CurveAnim_RotationTooFast
                    animation = v12.animation

                    v13:fail(CurveAnim_RotationTooFast, v5, animation)

                    return
                end
            end
        end

        v9 = j
    end
end

function v1.run(a1, a2) -- Line: 65; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1