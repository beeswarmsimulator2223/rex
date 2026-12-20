-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimJointsAnimated.CurveAnimJointsAnimated
-- Decompile time: 1.51 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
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

local function validateCurveAnimClip(a1, a2) -- Line: 18; upvalues: ErrorSourceStrings (val)
    local animation = a2.animation and a2.animation:GetFullName()

    for i, j in a2.tracks do
        if not j.pos and not j.rot then
            continue
        end

        return
    end

    a1:fail(
        ErrorSourceStrings.Keys.CurveAnim_NoJointManipulation,
        {animationName = animation},
        a2.animation
    )
end

function v1.run(a1, a2) -- Line: 32; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1