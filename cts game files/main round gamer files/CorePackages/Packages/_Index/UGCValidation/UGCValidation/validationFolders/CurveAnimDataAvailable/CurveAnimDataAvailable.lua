-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.CurveAnimDataAvailable.CurveAnimDataAvailable
-- Decompile time: 1.70 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local FetchAllDesiredData = require(Parent.validationSystem.dataFetchModules.FetchAllDesiredData)

return {
    categories = {
        ValidationEnums.UploadCategory.EMOTE_ANIMATION,
        ValidationEnums.UploadCategory.ANIMATION,
    },
    requiredData = {},
    expectedFailures = {},
    run = function(a1, a2) -- Line: 15; upvalues: FetchAllDesiredData (val), ErrorSourceStrings (val)
        local curveAnimations = a2.curveAnimations

        if curveAnimations and curveAnimations ~= FetchAllDesiredData.DATA_FETCH_FAILURE then
            if #curveAnimations == 0 then
                a1:fail(ErrorSourceStrings.Keys.CurveAnim_NotCurveAnimation)
                return
            end

            local curveAnimComputedFrames = a2.curveAnimComputedFrames

            if curveAnimComputedFrames and curveAnimComputedFrames ~= FetchAllDesiredData.DATA_FETCH_FAILURE then
                return
            end

            a1:fail(ErrorSourceStrings.Keys.CurveAnim_FetchFailed)

            return
        end

        a1:fail(ErrorSourceStrings.Keys.CurveAnim_FetchFailed)
    end,
}