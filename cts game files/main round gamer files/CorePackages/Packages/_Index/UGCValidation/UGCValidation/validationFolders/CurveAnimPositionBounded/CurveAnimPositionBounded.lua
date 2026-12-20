-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimPositionBounded.CurveAnimPositionBounded
-- Decompile time: 3.05 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local GetFStringUGCValidateMaxAnimationMovementPerPart = require(Parent.flags.GetFStringUGCValidateMaxAnimationMovementPerPart)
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
    -- upvalues: Constants (val), GetFStringUGCValidateMaxAnimationMovementPerPart (val), ErrorSourceStrings (val)
    local v1, v2, v3
    local animation_2 = a2.animation and a2.animation:GetFullName()
    local v4 = {}
    local positionMagnitudeFrames = a2.positionMagnitudeFrames
    local v5 = nil
    local v6 = nil
    local v7, v8 = a2, a1

    for i, j in positionMagnitudeFrames, v5, v6 do
        v1 = nil
        v2 = nil

        for k, n in j, v1, v2 do
            if k ~= Constants.NAMED_R15_BODY_PARTS.LowerTorso then
                if not v4[k] then
                    v4[k] = (GetFStringUGCValidateMaxAnimationMovementPerPart.asNumber(k))
                end

                if v4[k] < n then
                    v3 = {bodyPart = k, maxMovement = tostring(v4[k])}

                    if animation_2 then
                        v3.animationName = animation_2
                    end

                    v8:fail(ErrorSourceStrings.Keys.CurveAnim_PositionSeparation, v3, v7.animation)

                    return
                end
            end
        end
    end
end

function v1.run(a1, a2) -- Line: 49; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1