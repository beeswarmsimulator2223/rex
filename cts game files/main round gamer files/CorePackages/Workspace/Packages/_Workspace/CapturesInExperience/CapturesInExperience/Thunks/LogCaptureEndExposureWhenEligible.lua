-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.LogCaptureEndExposureWhenEligible
-- Decompile time: 2.21 ms

local Parent = script.Parent.Parent
local canCreateMoments = require(Parent.Utils.canCreateMoments)
local Constants = require(Parent.Constants)
local isEligibleForMoments = require(Parent.Utils.isEligibleForMoments)
local logCaptureEndLayerExposure = require(Parent.Utils.logCaptureEndLayerExposure)
local WaitForMomentsEligibility = require(Parent.Thunks.WaitForMomentsEligibility)

return function(a1)
    -- Line: 18
    -- upvalues: canCreateMoments (val), WaitForMomentsEligibility (val), Constants (val), isEligibleForMoments (val)
    -- upvalues: logCaptureEndLayerExposure (val)
    -- types: a1: number?
    return function(a1_2)
        -- Line: 19
        -- upvalues: canCreateMoments (upval), WaitForMomentsEligibility (upval), Constants (upval), a1 (val)
        -- upvalues: isEligibleForMoments (upval), logCaptureEndLayerExposure (upval)
        if not canCreateMoments() then
            return
        end

        task.spawn(function()
            -- Line: 25
            -- upvalues: a1_2 (val), WaitForMomentsEligibility (upval), Constants (upval), a1 (upval)
            -- upvalues: isEligibleForMoments (upval), logCaptureEndLayerExposure (upval)
            local v1 = WaitForMomentsEligibility
            local GameId = game.GameId
            local v2 = a1
            v1 = v1(GameId, Constants.MomentsEligibilityTimeout, v2)

            if a1_2:dispatch(v1)
                and isEligibleForMoments((a1_2:getState())[Constants.RoduxKey].MomentsEligibility) then
                logCaptureEndLayerExposure()
            end
        end)
    end
end