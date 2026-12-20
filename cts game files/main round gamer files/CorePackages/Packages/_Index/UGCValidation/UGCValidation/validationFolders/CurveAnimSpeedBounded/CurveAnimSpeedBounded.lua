-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimSpeedBounded.CurveAnimSpeedBounded
-- Decompile time: 2.83 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidationMaxAnimationDeltas = require(Parent.flags.GetFStringUGCValidationMaxAnimationDeltas)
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
    -- Line: 20
    -- upvalues: getFIntUGCValidateMaxAnimationFPS (val), GetFStringUGCValidationMaxAnimationDeltas (val)
    -- upvalues: ErrorSourceStrings (val)
    local CurveAnim_SpeedTooFast, Magnitude, animation, v1, v2, v3, v4
    local animation_2 = a2.animation and a2.animation:GetFullName()
    local animFrames = a2.animFrames
    local v5 = 1 / getFIntUGCValidateMaxAnimationFPS()
    local v6 = v5 / 0.03333333333333333
    local v7 = GetFStringUGCValidationMaxAnimationDeltas.asNumber() * v6
    local v8 = GetFStringUGCValidationMaxAnimationDeltas.asNumber() * 30
    local v9 = {}
    local v10 = nil
    local v11 = nil

    for i, j in animFrames, v10, v11 do
        for k, n in j do
            v1 = v9[k]

            if v1 then
                Magnitude = (n.Position - v1.Position).Magnitude

                if v7 < Magnitude then
                    v2 = (i - 1) * v5
                    v3 = Magnitude / v6 * 30
                    v4 = {
                        time = string.format("%.2f", v2),
                        bodyPart = k,
                        speed = string.format("%.2f", v3),
                        maxSpeed = string.format("%.2f", v8),
                    }

                    if animation_2 then
                        v4.animationName = animation_2
                    end

                    CurveAnim_SpeedTooFast = ErrorSourceStrings.Keys.CurveAnim_SpeedTooFast
                    animation = v12.animation

                    v13:fail(CurveAnim_SpeedTooFast, v4, animation)

                    return
                end
            end
        end

        v9 = j
    end
end

function v1.run(a1, a2) -- Line: 62; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1