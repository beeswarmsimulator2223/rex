-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Hooks.useReportAnythingWithScreenshot
-- Decompile time: 2.96 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Constants = require(AbuseReportMenu.Components.Constants)
local useHideForScreenshot = require(AbuseReportMenu.Hooks.useHideForScreenshot)
local useCaptureScreenshot = require(AbuseReportMenu.Hooks.useCaptureScreenshot)
local reportAnythingReducer = require(AbuseReportMenu.Reducers.reportAnythingReducer)
local TnSIXPWrapper = require(AbuseReportMenu.IXP.TnSIXPWrapper)

return function(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: TnSIXPWrapper (val), React (val), reportAnythingReducer (val), Constants (val)
    -- upvalues: useCaptureScreenshot (val), useHideForScreenshot (val)
    local v1 = TnSIXPWrapper.getReportAnythingAvatarEnabled()
    local v2 = TnSIXPWrapper.getReportAnythingExperienceEnabled()
    local u15, u16 = React.useReducer(reportAnythingReducer, Constants.ReportAnythingInitialState)

    useHideForScreenshot(
        if v1 then u15.screenshotContentId == "" else v2 and u15.screenshotContentId == "",
        a1,
        a2,
        a3,
        useCaptureScreenshot(
            React.useCallback(function(a1) -- Line: 25; upvalues: u16 (val), Constants (upval)
                u16({
                    type = Constants.ReportAnythingActions.SetScreenshotContentId,
                    screenshotContentId = a1,
                })
            end),
            React.useCallback(function(a1) -- Line: 31; upvalues: u16 (val), Constants (upval)
                u16({
                    type = Constants.ReportAnythingActions.SetScreenshotId,
                    screenshotId = a1,
                })
            end),
            React.useCallback(function(a1) -- Line: 37; upvalues: u16 (val), Constants (upval)
                u16({
                    type = Constants.ReportAnythingActions.SetIdentificationResults,
                    identificationResults = a1,
                })
            end)
        ),
        function() -- Line: 44; upvalues: a4 (val), u15 (val), u16 (val)
            a4(u15, u16)
        end
    )

    return u15, u16
end