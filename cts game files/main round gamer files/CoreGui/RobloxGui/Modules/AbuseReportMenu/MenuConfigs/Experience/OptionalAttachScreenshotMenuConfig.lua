-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.MenuConfigs.Experience.OptionalAttachScreenshotMenuConfig
-- Decompile time: 0.84 ms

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
    getIsVisible = function(a1) -- Line: 11; upvalues: TnSIXPWrapper (val)
        return TnSIXPWrapper.getReportAnythingExperienceEnabled()
    end,
    getIsDisabled = function(a1, a2) -- Line: 14
        return a2.reportAnythingState.attachCompleted
    end,
    getIconSrc = function(a1) -- Line: 18
        if a1.reportAnythingState.attachCompleted then
            return "icons/actions/accept"
        end

        return "icons/controls/screenshot"
    end,
    getButtonLabel = function(a1) -- Line: 23
        if a1.reportAnythingState.attachCompleted then
            return "SceneCaptured"
        end

        return "CaptureScene"
    end,
    onClick = function(a1, a2, a3) -- Line: 26; upvalues: Constants (val), AnnotationModal (val)
        a3.analyticsDispatch({type = Constants.AnalyticsActions.IncrementCaptureScene})
        AnnotationModal.mountAnnotationPage(Constants.ReportTypes.Experience, a3.hideReportTab, a3.reportAnythingAnalytics, a3.reportAnythingState, a3.reportAnythingDispatch)
    end,
}