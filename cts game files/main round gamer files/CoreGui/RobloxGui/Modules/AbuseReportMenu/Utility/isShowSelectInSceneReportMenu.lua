-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Utility.isShowSelectInSceneReportMenu
-- Decompile time: 1.21 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local Constants = require(AbuseReportMenu.Components.Constants)
local isInSelectInSceneReportMenuOverrideList = require(AbuseReportMenu.Utility.isInSelectInSceneReportMenuOverrideList)
local u18 = false

task.defer(function() -- Line: 8; upvalues: u18 (ref), isInSelectInSceneReportMenuOverrideList (val)
    u18 = isInSelectInSceneReportMenuOverrideList()
end)

return function(a1)
    -- Line: 12
    -- upvalues: ExperienceStateCaptureService (val), Constants (val), u18 (ref)
    -- types: a1: function
    if not game:GetEngineFeature("SafetyServiceCaptureModeReportProp")
        or not game:GetEngineFeature("CaptureModeEnabled") then
        return false
    end

    if game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") then
        if not ExperienceStateCaptureService:CanEnterCaptureMode() then
            a1({
                memoryRequirementMet = 0,
                type = Constants.AnalyticsActions.SetMemoryRequirementMet,
            })
            return false
        end

        a1({
            memoryRequirementMet = 1,
            type = Constants.AnalyticsActions.SetMemoryRequirementMet,
        })
    end

    if not game:GetEngineFeature("ExperienceStateCaptureHiddenSelection") then
        return false
    end

    if u18 then
        return true
    end

    return true
end