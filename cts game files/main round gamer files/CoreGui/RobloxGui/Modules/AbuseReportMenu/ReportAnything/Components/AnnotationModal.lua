-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.AnnotationModal
-- Decompile time: 4.47 ms

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Chrome = RobloxGui.Modules.Chrome
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local Service = if not Enabled() then nil else require(Chrome.Service)

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local ScreenshotFlowStepHandlerContainer = require(AbuseReportMenu.ReportAnything.Components.ScreenshotFlowStepHandlerContainer)

require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)

local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
local u68 = {}

local function unmountAnnotationPage()
    -- Line: 28
    -- upvalues: FFlagEnableConsoleExpControls (val), Enabled (val), Service (val), u68 (val), Roact (val)
    if FFlagEnableConsoleExpControls and (if not FFlagEnableConsoleExpControls then Enabled else Enabled()) then
        Service:setHideShortcutBar("AnnotationModal", false)
    end

    if u68.annotationPageHandle ~= nil then
        Roact.unmount(u68.annotationPageHandle)

        u68.annotationPageHandle = nil
    end

    if u68.annotationPageScreenGui ~= nil then
        u68.annotationPageFrame.Parent = nil
        u68.annotationPageFrame = nil
        u68.annotationPageScreenGui = nil
    end
end

return {
    mountAnnotationPage = function(a1, a2, a3, a4, a5)
        -- Line: 43
        -- upvalues: FFlagEnableConsoleExpControls (val), Enabled (val), Service (val), GuiService (val), u68 (val)
        -- upvalues: CoreGui (val), Constants (val), Roact (val), ScreenshotFlowStepHandlerContainer (val)
        -- upvalues: unmountAnnotationPage (val)
        -- types: a1: string, a2: function, a5: function
        if FFlagEnableConsoleExpControls
            and (if not FFlagEnableConsoleExpControls then Enabled else Enabled()) then
            Service:setHideShortcutBar("AnnotationModal", true)
        end

        local GuiInset = GuiService:GetGuiInset()

        if not u68.annotationPageScreenGui then
            local ScreenGui = Instance.new("ScreenGui")
            ScreenGui.Name = "AnnotationPageContents"
            ScreenGui.DisplayOrder = 7
            ScreenGui.Enabled = true
            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            ScreenGui.Parent = CoreGui:FindFirstChild(Constants.AbuseReportMenuPlaceholderFrame, true)
            u68.annotationPageScreenGui = ScreenGui
            local Frame = Instance.new("Frame")
            Frame.BackgroundTransparency = 1
            Frame.Position = UDim2.new(0, 0, 0, -GuiInset.Y)
            Frame.Size = UDim2.new(1, 0, 1, GuiInset.Y)
            Frame.Parent = u68.annotationPageScreenGui
            u68.annotationPageFrame = Frame
        end

        local v1 = Roact.createElement(
            ScreenshotFlowStepHandlerContainer,
            {
                initialPageNumber = 1,
                screenshot = a4.screenshotContentId,
                entryPoint = a1,
                backAction = function() -- Line: 76; upvalues: unmountAnnotationPage (upval)
                    unmountAnnotationPage()
                end,
                dismissAction = function() -- Line: 79; upvalues: unmountAnnotationPage (upval)
                    unmountAnnotationPage()
                end,
                finishAnnotationAction = function(a1) -- Line: 82; upvalues: unmountAnnotationPage (upval), a5 (val), Constants (upval)
                    unmountAnnotationPage()

                    a5({
                        type = Constants.ReportAnythingActions.SetAnnotationPoints,
                        annotationPoints = a1,
                    })

                    a5({type = Constants.ReportAnythingActions.CompleteAttachment})
                end,
                restartAction = function() -- Line: 92; upvalues: unmountAnnotationPage (upval), a5 (val), Constants (upval), a2 (val)
                    unmountAnnotationPage()
                    a5({type = Constants.ReportAnythingActions.ClearAll})
                    a2()
                end,
                skipAnnotationAction = function() -- Line: 102; upvalues: unmountAnnotationPage (upval), a5 (val), Constants (upval)
                    unmountAnnotationPage()
                    a5({type = Constants.ReportAnythingActions.CompleteAttachment})
                end,
                setAnnotationCircleRadius = function(a1) -- Line: 108; upvalues: a5 (val), Constants (upval)
                    a5({
                        type = Constants.ReportAnythingActions.SetAnnotationCircleRadius,
                        radius = a1,
                    })
                end,
                setAnnotationAreaDimensions = function(a1, a2) -- Line: 114; upvalues: a5 (val), Constants (upval)
                    a5({
                        type = Constants.ReportAnythingActions.SetAnnotationAreaDimensions,
                        width = a1,
                        height = a2,
                    })
                end,
                initialAnnotationPoints = {},
                viewportInfo = a4.identificationResults.avatarIDStats.viewportInfo,
                reportAnythingAnalytics = a3,
            }
        )
        a5({type = Constants.ReportAnythingActions.SetAnnotationOptionSeen})

        u68.annotationPageHandle = Roact.mount(v1, u68.annotationPageFrame, "AnnotationFlow")
    end,
    unmountAnnotationPage = unmountAnnotationPage,
}