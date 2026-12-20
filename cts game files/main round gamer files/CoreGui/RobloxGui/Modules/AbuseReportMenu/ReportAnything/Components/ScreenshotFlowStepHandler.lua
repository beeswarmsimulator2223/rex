-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.ScreenshotFlowStepHandler
-- Decompile time: 3.11 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Parent = script.Parent.Parent
local ScreenshotDialog = require(Parent.Components.ScreenshotDialog)
local ScreenshotReviewDialog = require(Parent.Components.ScreenshotReviewDialog)

require(script.Parent.Parent.Parent.Components.Types)

return function(a1)
    -- Line: 25
    -- upvalues: React (val), ScreenshotReviewDialog (val), RobloxTranslator (val), ScreenshotDialog (val)
    local v1, u9 = React.useState(if a1.initialPageNumber ~= nil then a1.initialPageNumber else 1)
    local v2, u14 = React.useState(1.7777777777777777)
    local v3, u19 = React.useState(800)
    local v4, u24 = React.useState(800)
    local v5, u29 = React.useState(true)
    local v6 = {u9}
    local v7 = React.useCallback(
        function() -- Line: 32; upvalues: u9 (val)
            u9(2)
        end,
        v6
    )
    local v8 = {u9}
    local v9 = React.useCallback(
        function() -- Line: 35; upvalues: u9 (val)
            u9(1)
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 39; upvalues: a1 (val), u14 (val), u19 (val), u24 (val), u29 (val)
            local CurrentCamera = game.Workspace.CurrentCamera

            if CurrentCamera ~= nil then
                local viewportSize = CurrentCamera.viewportSize

                if not a1.viewportInfo then
                    u14(viewportSize.X / viewportSize.Y)
                else
                    u14(a1.viewportInfo.width / a1.viewportInfo.height)
                end

                u19(viewportSize.Y)
                u24(viewportSize.X)

                local v1 = false

                if viewportSize.X < viewportSize.Y then
                    v1 = viewportSize.X < 800
                end

                u29(v1)
            end
        end,
        {}
    )

    if v1 == 1 then
        return (React.createElement(
            ScreenshotReviewDialog,
            {
                imageAspectRatio = v2,
                isSmallPortraitMode = v5,
                viewportUISafeAreaHeight = v3,
                viewportUISafeAreaWidth = v4,
                onNextPage = v7,
                onBack = a1.dismissAction,
                onSkip = a1.skipAnnotationAction,
                onRestart = a1.restartAction,
                screenshot = a1.screenshot,
                reportAnythingAnalytics = a1.reportAnythingAnalytics,
            },
            {}
        ))
    end

    return (React.createElement(
        ScreenshotDialog,
        {
            titleText = if a1.entryPoint ~= "player" then
                RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectProblem")
            else
                RobloxTranslator:FormatByKey("Feature.ReportAbuse.Label.SelectPerson"),
            backAction = v9,
            dismissAction = a1.dismissAction,
            finishAnnotationAction = a1.finishAnnotationAction,
            initialAnnotationPoints = a1.initialAnnotationPoints,
            isSmallPortraitMode = v5,
            screenshot = a1.screenshot,
            imageAspectRatio = v2,
            setAnnotationCircleRadius = a1.setAnnotationCircleRadius,
            setAnnotationAreaDimensions = a1.setAnnotationAreaDimensions,
            reportAnythingAnalytics = a1.reportAnythingAnalytics,
        }
    ))
end