-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.ScreenshotDialog
-- Decompile time: 10.04 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useStyle = UIBlox.Core.Style.useStyle
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local Divider = require(Parent.Components.Divider)
local ScreenshotHighlighter = require(Parent.Components.ScreenshotHighlighter)
local VirtualKeyboardMonitor = require(Parent.Utility.VirtualKeyboardMonitor)
local ScreenshotDialogPortraitModeHeader = require(Parent.Components.ScreenshotDialogPortraitModeHeader)
local ScreenshotDialogLandscapeModeHeader = require(Parent.Components.ScreenshotDialogLandscapeModeHeader)

require(Parent.Utility.ReportAnythingAnalytics)

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function PortraitModeFooter(a1)
    -- Line: 43
    -- upvalues: React (val), ButtonStack (val), ButtonType (val), RobloxTranslator (val)
    -- types: a1: table
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0, 60),
            BackgroundColor3 = Color3.fromHex("#4F545F"),
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            Container = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(0, 400, 1, 0)},
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 12),
                            PaddingBottom = UDim.new(0, 12),
                            PaddingLeft = UDim.new(0, 32),
                            PaddingRight = UDim.new(0, 32),
                        }
                    ),
                    ActionButtons = React.createElement(
                        ButtonStack,
                        {
                            marginBetween = 8,
                            buttons = {
                                {
                                    buttonType = ButtonType.PrimarySystem,
                                    props = {
                                        onActivated = function() -- Line: 74; upvalues: a1 (val)
                                            a1.finishAnnotationAction(a1.annotationPoints)
                                        end,
                                        text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.Next"),
                                    },
                                },
                            },
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 86
    -- upvalues: useStyle (val), VirtualKeyboardMonitor (val), React (val), Cryo (val), ImageSetButton (val)
    -- upvalues: Assets (val), ScreenshotDialogPortraitModeHeader (val), ScreenshotDialogLandscapeModeHeader (val)
    -- upvalues: Divider (val), ScreenshotHighlighter (val), PortraitModeFooter (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    local u6 = VirtualKeyboardMonitor.getInstance()
    local u21, u22 = React.useState(
        Cryo.Dictionary.join(
            {},
            a1.initialAnnotationPoints or {}
        )
    )
    local u26, u27 = React.useState({})
    local v1 = {u22, u21}
    local u34 = React.useCallback(
        function() -- Line: 109; upvalues: u22 (val), u21 (val)
            u22(table.clone(u21))
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.backAction, a1.reportAnythingAnalytics}
    local v3 = useCallback_2(
        function() -- Line: 113; upvalues: a1 (val)
            a1.reportAnythingAnalytics.incrementAnnotationBack()
            a1.backAction()
        end,
        v2
    )
    local useCallback_3 = React.useCallback
    local v4 = {u27, u34, a1.reportAnythingAnalytics}
    v1 = useCallback_3(
        function(a1_2) -- Line: 118; upvalues: a1 (val), u34 (val), u27 (val); types: a1_2: table
            a1.reportAnythingAnalytics.incrementAnnotationPlace()
            u34()
            u27({})
        end,
        v4
    )
    local useCallback_4 = React.useCallback
    local v5 = {u34, u21, u26, a1.reportAnythingAnalytics}
    v2 = useCallback_4(
        function() -- Line: 125; upvalues: u21 (val), a1 (val), u26 (val), u34 (val)
            if #u21 > 0 then
                a1.reportAnythingAnalytics.incrementAnnotationUndo()
                table.insert(u26, 1, u21[#u21])
                table.remove(u21, #u21)
                u34()
            end
        end,
        v5
    )
    local useCallback_5 = React.useCallback
    local v6 = {u34, u21, u26, a1.reportAnythingAnalytics}
    v4 = useCallback_5(
        function() -- Line: 135; upvalues: u26 (val), a1 (val), u21 (val), u34 (val)
            if #u26 > 0 then
                a1.reportAnythingAnalytics.incrementAnnotationRedo()
                table.insert(u21, u26[1])
                table.remove(u26, 1)
                u34()
            end
        end,
        v6
    )
    local useCallback_6 = React.useCallback
    local v7 = {a1.finishAnnotationAction, a1.reportAnythingAnalytics}
    v5 = useCallback_6(
        function(a1_2) -- Line: 145; upvalues: a1 (val); types: a1_2: table
            a1.reportAnythingAnalytics.setAnnotationNext()
            a1.finishAnnotationAction(a1_2)
        end,
        v7
    )
    v6 = #u21 > 0
    v7 = #u26 > 0
    local createElement = React.createElement
    local v8 = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.Overlay.Color,
        BackgroundTransparency = Theme.Overlay.Transparency,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = 10,
        Text = "",
    }

    v8[React.Event.Activated] = function() -- Line: 92; upvalues: u6 (val), a1 (val)
        warn("OverlayActivated")

        if u6:isKeyboardJustOff() then
            return
        end

        if a1.dismissAction then
            warn("Menu dismissed")
            a1.dismissAction()
        end
    end

    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        Active = true,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Image = Assets.Images.RoundedRect.Image,
        ImageColor3 = Theme.BackgroundUIDefault.Color,
        ImageTransparency = Theme.BackgroundUIDefault.Transparency,
        ScaleType = Assets.Images.RoundedRect.ScaleType,
        SliceCenter = Assets.Images.RoundedRect.SliceCenter,
    }
    local v11 = {}
    local createElement_3 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, if not a1.isSmallPortraitMode then 0 else -60),
    }
    local v13 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v14 = if not a1.isSmallPortraitMode then
        React.createElement(
            ScreenshotDialogLandscapeModeHeader,
            {
                titleText = a1.titleText,
                backAction = v3,
                finishAnnotationAction = v5,
                undoAnnotationPoints = v2,
                redoAnnotationPoints = v4,
                isRedoEnabled = v7,
                isUndoEnabled = v6,
                annotationPoints = u21,
            }
        )
    else
        React.createElement(
            ScreenshotDialogPortraitModeHeader,
            {
                titleText = a1.titleText,
                backAction = v3,
                undoAnnotationPoints = v2,
                redoAnnotationPoints = v4,
                isRedoEnabled = v7,
                isUndoEnabled = v6,
                annotationPoints = u21,
            }
        )
    v13.Header = v14
    v13.Divider = React.createElement(
        Divider,
        {LayoutOrder = 2}
    )
    v13.ScreenshotAnnotation = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 1, -49),
        },
        {
            Container = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 16),
                            PaddingBottom = UDim.new(0, 16),
                            PaddingLeft = UDim.new(0, 16),
                            PaddingRight = UDim.new(0, 16),
                        }
                    ),
                    AnnotationLayer = React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 2,
                            Size = UDim2.new(1, 0, 1, 0),
                            BorderMode = Enum.BorderMode.Outline,
                            BorderColor3 = Color3.fromRGB(255, 255, 255),
                        },
                        {
                            UIAspectRatioConstraint = React.createElement(
                                "UIAspectRatioConstraint",
                                {AspectRatio = a1.imageAspectRatio}
                            ),
                            ScreenshotImage = React.createElement(
                                "ImageLabel",
                                {
                                    ZIndex = 1,
                                    Size = UDim2.fromScale(1, 1),
                                    Image = a1.screenshot,
                                    ScaleType = Enum.ScaleType.Fit,
                                },
                                {}
                            ),
                            Highlighter = React.createElement(
                                ScreenshotHighlighter,
                                {
                                    ZIndex = 3,
                                    annotationPoints = u21,
                                    handleAnnotationPoints = v1,
                                    setAnnotationCircleRadius = a1.setAnnotationCircleRadius,
                                    setAnnotationAreaDimensions = a1.setAnnotationAreaDimensions,
                                },
                                {}
                            ),
                        }
                    ),
                }
            ),
        }
    )
    v11.HeaderAndContent = createElement_3("Frame", v12, v13)
    v11.Footer = if not a1.isSmallPortraitMode then
        nil
    else
        React.createElement(
            PortraitModeFooter,
            {finishAnnotationAction = v5, annotationPoints = u21}
        )
    v9.ScreenshotDialog = createElement_2(ImageSetButton, v10, v11)

    return createElement("TextButton", v8, v9)
end