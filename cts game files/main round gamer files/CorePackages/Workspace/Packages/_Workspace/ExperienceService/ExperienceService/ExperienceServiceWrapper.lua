-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceService.ExperienceService.ExperienceServiceWrapper
-- Decompile time: 3.92 ms

local ExperienceService = game:GetService("ExperienceService")
local Parent = script.Parent
local Parent_2 = Parent.Parent

require(Parent.GameProtocolTypes)

local RatingClaimTelemetry = require(Parent.RatingClaimTelemetry)
local FFlagGameJoinRatingContextParams = require(Parent_2.SharedFlags).FFlagGameJoinRatingContextParams

return {
    LaunchExperience = function(a1, a2, a3, a4)
        -- Line: 17
        -- upvalues: FFlagGameJoinRatingContextParams (val), RatingClaimTelemetry (val), ExperienceService (val)
        -- types: a1: table, a2: table, a3: string?, a4: function?
        if FFlagGameJoinRatingContextParams then
            local v1 = RatingClaimTelemetry.report(a2, a3)
            a2 = v1

            if type(v1.universeId) == "string" then
                local v2 = table.clone(v1)
                v2.universeId = tonumber(v1.universeId)
                a2 = v2
            end
        end

        if a3 ~= nil then
            if a4 ~= nil then
                ExperienceService:LaunchExperienceFromSourceWithCallback(a2, a3, a4)
                return
            end

            ExperienceService:LaunchExperienceFromSource(a2, a3)

            return
        end

        if a4 ~= nil then
            ExperienceService:LaunchExperienceFromSourceWithCallback(a2, "", a4)
            return
        end

        ExperienceService:LaunchExperience(a2)
    end,
    RegisterForExperienceJoin = function(a1, a2) -- Line: 42; upvalues: ExperienceService (val)
        return (ExperienceService:RegisterForExperienceJoin(a2))
    end,
    RegisterForExperienceLeave = function(a1, a2) -- Line: 46; upvalues: ExperienceService (val)
        return (ExperienceService:RegisterForExperienceLeave(a2))
    end,
    LeaveExperienceWithReason = function(a1, a2) -- Line: 51; upvalues: ExperienceService (val); types: a1: table, a2: string
        if game:GetEngineFeature("ExperienceLeaveReasonEnabled") then
            ExperienceService:LeaveExperienceWithReason(a2)
        end
    end,
    ConsumePendingExperienceLeaveWithReason = function(a1) -- Line: 57; upvalues: ExperienceService (val)
        if not game:GetEngineFeature("ExperienceLeaveReasonEnabled") then
            return nil
        end

        return ExperienceService:ConsumePendingExperienceLeaveWithReason()
    end,
    GetPendingJoinAttempt = function(a1) -- Line: 64; upvalues: ExperienceService (val)
        return ExperienceService:GetPendingJoinAttempt()
    end,
    OnNewJoinAttempt = function(a1) -- Line: 68; upvalues: ExperienceService (val)
        return ExperienceService.OnNewJoinAttempt
    end,
}