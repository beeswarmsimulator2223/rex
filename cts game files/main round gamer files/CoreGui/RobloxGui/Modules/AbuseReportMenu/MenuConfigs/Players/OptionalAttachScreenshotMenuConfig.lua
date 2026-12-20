-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Players.OptionalAttachScreenshotMenuConfig
-- Decompile time: 1.43 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)
local AnnotationModal = require(AbuseReportMenu.ReportAnything.Components.AnnotationModal)

return {
    componentType = "button",
    variant = "secondary",
    fieldLabel = "AttachScreenshot",
    componentName = "OptionalScreenshot",
    getIsVisible = function(a1) -- Line: 11; upvalues: TnSIXPWrapper (val), Constants (val)
        local v1 = TnSIXPWrapper.getReportAnythingAvatarEnabled()

        if v1 then
            v1 = true

            if a1.methodOfAbuse ~= Constants.AbuseMethods.Other then
                v1 = a1.methodOfAbuse == Constants.AbuseMethods.Avatar
            end
        end

        return v1
    end,
    getIsDisabled = function(a1, a2) -- Line: 18
        return a2.reportAnythingState.attachCompleted
    end,
    getIconSrc = function(a1) -- Line: 22
        if a1.reportAnythingState.attachCompleted then
            return "icons/actions/accept"
        end

        return "icons/controls/screenshot"
    end,
    getButtonLabel = function(a1) -- Line: 27
        if a1.reportAnythingState.attachCompleted then
            return "SceneCaptured"
        end

        return "CaptureScene"
    end,
    onClick = function(a1, a2, a3) -- Line: 30; upvalues: Constants (val), AnnotationModal (val)
        a3.analyticsDispatch({type = Constants.AnalyticsActions.IncrementCaptureScene})
        AnnotationModal.mountAnnotationPage(Constants.ReportTypes.Person, a3.hideReportTab, a3.reportAnythingAnalytics, a3.reportAnythingState, a3.reportAnythingDispatch)
    end,
}