-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimMarkerCurvesLimited.CurveAnimMarkerCurvesLimited
-- Decompile time: 1.67 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local getFIntUGCValidateMaxTotalMarkerCurves = require(Parent.flags.getFIntUGCValidateMaxTotalMarkerCurves)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {ValidationEnums.SharedDataMember.curveAnimations},
    expectedFailures = {},
    prereqTests = {ValidationEnums.ValidationModule.CurveAnimDataAvailable},
    run = function(a1, a2) -- Line: 18; upvalues: getFIntUGCValidateMaxTotalMarkerCurves (val), ErrorSourceStrings (val)
        local CurveAnim_TooManyMarkerCurves, v1, v2
        local v3 = getFIntUGCValidateMaxTotalMarkerCurves()
        local v4 = nil
        local v5 = nil

        for i, j in a2.curveAnimations, v4, v5 do
            v2 = 0

            for k, n in j:GetDescendants() do
                if n:IsA("MarkerCurve") then
                    v2 = v2 + 1

                    if v3 < v2 then
                        CurveAnim_TooManyMarkerCurves = ErrorSourceStrings.Keys.CurveAnim_TooManyMarkerCurves
                        v1 = {maxAllowed = tostring(v3)}

                        v6:fail(CurveAnim_TooManyMarkerCurves, v1)

                        return
                    end
                end
            end
        end
    end,
}