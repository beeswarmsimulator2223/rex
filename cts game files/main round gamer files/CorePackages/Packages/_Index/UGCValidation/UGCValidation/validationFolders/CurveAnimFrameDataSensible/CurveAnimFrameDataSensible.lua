-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimFrameDataSensible.CurveAnimFrameDataSensible
-- Decompile time: 3.14 ms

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

local function areNumbersGood(...) -- Line: 18
    local v1

    local function isNaN(a1) -- Line: 19; types: a1: number
        return a1 ~= a1
    end

    local function isInfinite(a1) -- Line: 23; types: a1: number
        local v1 = true

        if a1 ~= (1 / 0) then
            v1 = a1 == (-1 / 0)
        end

        return v1
    end

    local v2 = {...}
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        if j ~= j then
            return false
        end

        v1 = true

        if j ~= (1 / 0) then
            v1 = j == (-1 / 0)
        end

        if v1 then
            return false
        end
    end

    return true
end

local function validateCurveAnimClip(a1, a2) -- Line: 38; upvalues: areNumbersGood (val), ErrorSourceStrings (val)
    local animation = a2.animation and a2.animation:GetFullName()
    local animFrames = a2.animFrames
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, a1

    for i, j in animFrames, v1, v2 do
        for k, n in j do
            if not areNumbersGood(n:GetComponents()) then
                v4:fail(
                    ErrorSourceStrings.Keys.CurveAnim_InvalidNumericalData,
                    {animationName = animation},
                    v3.animation
                )
                return
            end
        end
    end

    v1 = nil
    v2 = nil

    for m, i5 in v3.positionMagnitudeFrames, v1, v2 do
        for i6, i7 in i5 do
            if not areNumbersGood(i7) then
                v4:fail(
                    ErrorSourceStrings.Keys.CurveAnim_InvalidNumericalData,
                    {animationName = animation},
                    v3.animation
                )
                return
            end
        end
    end
end

function v1.run(a1, a2) -- Line: 67; upvalues: validateCurveAnimClip (val)
    for i, j in a2.curveAnimComputedFrames do
        validateCurveAnimClip(a1, j)
    end
end

return v1