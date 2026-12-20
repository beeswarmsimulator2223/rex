-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.CheckMomentsEligibility
-- Decompile time: 4.78 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent.Promise)
local MomentsEligibilityReceived = require(Parent_2.Actions.MomentsEligibilityReceived)
local Constants = require(Parent_2.Constants)
local FFlagCapturesInExpLazyMomentsEligibility = require(Parent_2.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local ContentSharingNetworking = require(Parent_2.App.Networking).ContentSharingNetworking
local u35 = if not FFlagCapturesInExpLazyMomentsEligibility then nil else setmetatable(
    {},
    {__mode = "k"}
)

return function(a1)
    -- Line: 33
    -- upvalues: FFlagCreateMomentsToast (val), FFlagMomentsCaptureEndIxpEnabled (val), ContentSharingNetworking (val)
    -- upvalues: FFlagCapturesInExpLazyMomentsEligibility (val), Promise (val), Constants (val), u35 (val)
    -- upvalues: MomentsEligibilityReceived (val)
    -- types: a1: number
    return function(a1_2)
        -- Line: 34
        -- upvalues: FFlagCreateMomentsToast (upval), FFlagMomentsCaptureEndIxpEnabled (upval)
        -- upvalues: ContentSharingNetworking (upval), FFlagCapturesInExpLazyMomentsEligibility (upval), Promise (upval)
        -- upvalues: Constants (upval), a1 (val), u35 (upval), MomentsEligibilityReceived (upval)
        local v1

        if not FFlagCreateMomentsToast and not FFlagMomentsCaptureEndIxpEnabled then
            if FFlagCapturesInExpLazyMomentsEligibility then
                return (Promise.resolve())
            end

            return nil
        end

        if ContentSharingNetworking == nil
            or type((a1_2:getState())[Constants.RoduxKey].MomentsEligibility.byUniverseId[a1])
                == "boolean" then
            if FFlagCapturesInExpLazyMomentsEligibility then
                return (Promise.resolve())
            end

            return nil
        end

        if FFlagCapturesInExpLazyMomentsEligibility then
            v1 = u35[a1_2] and u35[a1_2][a1]

            if v1 then
                return v1
            end
        end

        v1 = ((a1_2:dispatch(
            (ContentSharingNetworking.CheckMomentsEligibility.API({contentType = "experience", experienceId = tostring(a1)}))
        )):andThen(function(a1_3) -- Line: 57; upvalues: a1_2 (val), MomentsEligibilityReceived (upval), a1 (upval)
            local responseBody = a1_3.responseBody
            local v1 = false

            if type(responseBody) == "table" then
                v1 = responseBody.isEligible == true
            end

            a1_2:dispatch((MomentsEligibilityReceived(a1, v1)))
        end)):catch(function() -- Line: 62
        end)

        if FFlagCapturesInExpLazyMomentsEligibility then
            local u60 = u35[a1_2]

            if not u60 then
                u60 = {}
            end

            u35[a1_2] = u60
            u60[a1] = v1

            v1:finally(function() -- Line: 70; upvalues: u60 (val), a1 (upval)
                u60[a1] = nil
            end)
        end

        if FFlagCapturesInExpLazyMomentsEligibility then
            return v1
        end

        return nil
    end
end