-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimJointRotationLimited.CurveAnimJointRotationLimited
-- Decompile time: 3.56 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidateMaxAnimationFPS = require(Parent.flags.getFIntUGCValidateMaxAnimationFPS)
local GetFStringUGCValidateMaxJointRotationPerPart = require(script.Parent.GetFStringUGCValidateMaxJointRotationPerPart)
local v1 = {
    categories = {ValidationEnums.UploadCategory.ANIMATION},
    requiredData = {
        ValidationEnums.SharedDataMember.curveAnimations,
        ValidationEnums.SharedDataMember.curveAnimComputedFrames,
    },
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
}

local function validateCurveAnimClip(a1, a2)
    -- Line: 21
    -- upvalues: getFIntUGCValidateMaxAnimationFPS (val), GetFStringUGCValidateMaxJointRotationPerPart (val)
    -- upvalues: ErrorSourceStrings (val)
    local v1, v2, v3, v4, v5, v6
    local animation = a2.animation and a2.animation:GetFullName()
    local animLength = a2.animLength
    local tracks = a2.tracks
    local v7 = 1 / getFIntUGCValidateMaxAnimationFPS()
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11, v12 = a1, a2

    for i, j in tracks, v9, v10 do
        if j.rot then
            v1 = tostring(i)

            if not v8[v1] then
                v8[v1] = (GetFStringUGCValidateMaxJointRotationPerPart.asNumber(v1))
            end

            v2 = v8[v1]
            v3 = 0

            while v3 <= animLength do
                _, v4 = j.rot:GetRotationAtTime(v3):ToAxisAngle()
                v5 = math.deg((math.abs(v4)))

                if v2 < v5 then
                    v6 = {
                        time = string.format("%.2f", v3),
                        bodyPart = v1,
                        rotation = string.format("%.2f", v5),
                        maxRotation = tostring(v2),
                    }

                    if animation then
                        v6.animationName = animation
                    end

                    v11:fail(ErrorSourceStrings.Keys.CurveAnim_JointRotationExceeded, v6, v12.animation)

                    return
                end

                v3 = v3 + v7
            end

            if animLength >= 0 then
                _, v4 = j.rot:GetRotationAtTime(animLength):ToAxisAngle()
                v5 = math.deg((math.abs(v4)))

                if v2 < v5 then
                    v6 = {
                        time = string.format("%.2f", animLength),
                        bodyPart = v1,
                        rotation = string.format("%.2f", v5),
                        maxRotation = tostring(v2),
                    }

                    if animation then
                        v6.animationName = animation
                    end

                    v11:fail(ErrorSourceStrings.Keys.CurveAnim_JointRotationExceeded, v6, v12.animation)

                    return
                end
            end
        end
    end
end

function v1.run(a1, a2) -- Line: 94; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1