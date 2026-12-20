-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.ScreenshotReviewDialog
-- Decompile time: 12.46 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local React = require(CorePackages.Packages.React)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local Button = UIBlox.App.Button.Button
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local Divider = require(Parent.Components.Divider)
local RestartScreenshotDialog = require(Parent.Components.RestartScreenshotDialog)

require(Parent.Utility.ReportAnythingAnalytics)

local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function ScreenshotReviewDialogSmallPortraitModeHeaderRight(a1)
    -- Line: 59
    -- upvalues: React (val), RobloxTranslator (val), Button (val), ButtonType (val), StandardButtonSize (val)
    local v1, u5 = React.useState(0)
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Text = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = -1,
                    TextSize = 20,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.SceneCaptured"),
                    Font = a1.font.Header2.Font,
                    TextColor3 = a1.theme.TextEmphasis.Color,
                    TextTransparency = a1.theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Size = UDim2.new(0, a1.viewportUISafeAreaWidth - v1 - 50, 1, 0),
                }
            ),
            RetakeButton = React.createElement(
                Button,
                {
                    buttonType = ButtonType.Secondary,
                    text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.Retake"),
                    fitContent = true,
                    standardSize = StandardButtonSize.XSmall,
                    onActivated = React.useCallback(
                        function() -- Line: 64; upvalues: a1 (val)
                            a1.setShowRestartDialog(true)
                        end,
                        {a1.setShowRestartDialog}
                    ),
                    [React.Change.AbsoluteSize] = React.useCallback(
                        function(a1) -- Line: 61; upvalues: u5 (val)
                            u5(a1.AbsoluteSize.X)
                        end,
                        {u5}
                    ),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 105
    -- upvalues: usePreferredInput (val), Responsive (val), RobloxTranslator (val), React (val), useStyle (val)
    -- upvalues: FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), RestartScreenshotDialog (val)
    -- upvalues: ImageSetButton (val), Assets (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val)
    -- upvalues: ScreenshotReviewDialogSmallPortraitModeHeaderRight (val), Button (val), ButtonType (val)
    -- upvalues: StandardButtonSize (val), Divider (val), normalizeFontFace (val), ButtonStack (val)
    -- types: a1: table
    local u33
    local v1 = usePreferredInput() == Responsive.Input.Directional

    if not RobloxTranslator then
        return nil
    end

    local v2 = 60

    if a1.isSmallPortraitMode then
        v2 = 104
    end

    local useCallback = React.useCallback
    local v3 = {a1.onBack, a1.reportAnythingAnalytics}
    local u21 = useCallback(
        function() -- Line: 117; upvalues: a1 (val)
            a1.reportAnythingAnalytics.incrementPreviewBack()
            a1.onBack()
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onSkip, a1.reportAnythingAnalytics}
    local v5 = useCallback_2(
        function() -- Line: 122; upvalues: a1 (val)
            a1.reportAnythingAnalytics.incrementPreviewAttach()
            a1.onSkip()
        end,
        v4
    )
    v3, u33 = React.useState(false)
    local useCallback_3 = React.useCallback
    local v6 = {u33, a1.reportAnythingAnalytics}
    local u40 = useCallback_3(
        function() -- Line: 129; upvalues: a1 (val), u33 (val)
            a1.reportAnythingAnalytics.incrementRetake()
            u33(true)
        end,
        v6
    )
    local useCallback_4 = React.useCallback
    local v7 = {a1.onRestart, a1.reportAnythingAnalytics}
    local v8 = useCallback_4(
        function() -- Line: 134; upvalues: a1 (val)
            a1.reportAnythingAnalytics.setRetakeAbandon()
            a1.onRestart()
        end,
        v7
    )
    local useCallback_5 = React.useCallback
    local v9 = {a1.onNextPage, a1.reportAnythingAnalytics}
    v6 = useCallback_5(
        function() -- Line: 139; upvalues: a1 (val)
            a1.reportAnythingAnalytics.incrementHighlightScene()
            a1.onNextPage()
        end,
        v9
    )
    v7 = useStyle()
    local Theme = v7.Theme
    local Font = v7.Font
    local v10 = if not (800 <= a1.viewportUISafeAreaHeight) then
        UDim2.new(1, 0, 1, 0)
    else
        UDim2.new(0, 800, 0, 800)
    local createElement = React.createElement
    local v11 = {
        Selectable = false,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.Overlay.Color,
        BackgroundTransparency = Theme.Overlay.Transparency,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 10,
        Text = "",
        [React.Event.Activated] = u21,
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        ZIndex = 10,
        Size = if not a1.isSmallPortraitMode then v10 else UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Overlay.Color,
    }
    local v14 = {
        RestartDialog = v3
            and React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    FocusNavigationCoreScriptsWrapper = React.createElement(
                        FocusRoot,
                        {
                            isIsolated = true,
                            isAutoFocusRoot = true,
                            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                        },
                        {
                            DialogBody = React.createElement(
                                RestartScreenshotDialog,
                                {
                                    ZIndex = 3,
                                    isSmallPortraitMode = a1.isSmallPortraitMode,
                                    onCancel = function() -- Line: 184; upvalues: u33 (val)
                                        u33(false)
                                    end,
                                    onRestart = v8,
                                }
                            ),
                        }
                    ),
                }
            ),
    }
    v14.RestartDialogMask = v3
        and React.createElement(
            ImageSetButton,
            {
                BackgroundTransparency = 0.2,
                Active = true,
                AutoButtonColor = false,
                ImageTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Theme.BackgroundUIDefault.Color,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = Assets.Images.RoundedRect.Image,
                ImageColor3 = Theme.BackgroundUIDefault.Color,
                ScaleType = Assets.Images.RoundedRect.ScaleType,
                SliceCenter = Assets.Images.RoundedRect.SliceCenter,
            },
            {}
        )
    local createElement_7 = React.createElement
    local v15 = {
        Active = true,
        Selectable = false,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = Assets.Images.RoundedRect.Image,
        ImageColor3 = Theme.BackgroundUIDefault.Color,
        ImageTransparency = Theme.BackgroundUIDefault.Transparency,
        ScaleType = Assets.Images.RoundedRect.ScaleType,
        SliceCenter = Assets.Images.RoundedRect.SliceCenter,
    }
    local v16 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    v16.HeaderAndContent = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, -v2)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Header = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 0,
                    LayoutOrder = 1,
                    BackgroundColor3 = Color3.fromHex("#4F545F"),
                    Size = UDim2.new(1, 0, 0, 48),
                },
                {
                    Bar = React.createElement(
                        HeaderBar,
                        {
                            backgroundTransparency = 1,
                            barHeight = 48,
                            margin = 12,
                            renderLeft = function()
                                -- Line: 244
                                -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval)
                                -- upvalues: u21 (val)
                                return React.createElement(
                                    IconButton,
                                    {
                                        iconSize = IconSize.Medium,
                                        icon = Images["icons/navigation/pushBack"],
                                        onActivated = u21,
                                    }
                                )
                            end,
                            renderRight = function()
                                -- Line: 252
                                -- upvalues: a1 (val), React (upval)
                                -- upvalues: ScreenshotReviewDialogSmallPortraitModeHeaderRight (upval), u40 (val)
                                -- upvalues: Font (val), Theme (val), Button (upval), ButtonType (upval)
                                -- upvalues: RobloxTranslator (upval), StandardButtonSize (upval)
                                if a1.isSmallPortraitMode then
                                    return React.createElement(
                                        ScreenshotReviewDialogSmallPortraitModeHeaderRight,
                                        {
                                            onActivated = u40,
                                            font = Font,
                                            theme = Theme,
                                            viewportUISafeAreaWidth = a1.viewportUISafeAreaWidth,
                                        }
                                    )
                                end

                                return React.createElement(
                                    Button,
                                    {
                                        fitContent = true,
                                        buttonType = ButtonType.Secondary,
                                        text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.Retake"),
                                        standardSize = StandardButtonSize.XSmall,
                                        onActivated = u40,
                                    }
                                )
                            end,
                            title = if not a1.isSmallPortraitMode then
                                RobloxTranslator:FormatByKey("Feature.SettingsHub.Label.SceneCaptured")
                            else
                                nil,
                            isSecondary = a1.isSmallPortraitMode,
                        }
                    ),
                }
            ),
            Divider = React.createElement(
                Divider,
                {LayoutOrder = 2}
            ),
            ScreenshotBody = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    ZIndex = 10,
                    Size = UDim2.new(1, 0, 1, -60),
                },
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, 16)}
                    ),
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    ScreenshotContainer = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 2,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 1, -32),
                        },
                        {
                            Padding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = UDim.new(0, 12),
                                    PaddingBottom = UDim.new(0, 12),
                                    PaddingLeft = UDim.new(0, 16),
                                    PaddingRight = UDim.new(0, 16),
                                }
                            ),
                            Screenshot = React.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 2,
                                    LayoutOrder = 1,
                                    Size = UDim2.new(1, 0, 1, 0),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    BorderMode = Enum.BorderMode.Outline,
                                    BorderColor3 = Color3.fromRGB(255, 255, 255),
                                },
                                {
                                    UIAspectRatioConstraint = React.createElement(
                                        "UIAspectRatioConstraint",
                                        {AspectRatio = a1.imageAspectRatio}
                                    ),
                                    ScreenshotImage = React.createElement(
                                        ImageSetButton,
                                        {
                                            Active = true,
                                            Selectable = not v1,
                                            Size = UDim2.fromScale(1, 1),
                                            Image = a1.screenshot,
                                            ZIndex = 1,
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                            Position = UDim2.fromScale(0.5, 0.5),
                                            BackgroundTransparency = 1,
                                            ScaleType = Enum.ScaleType.Fit,
                                            SliceCenter = Assets.Images.RoundedRect.SliceCenter,
                                            [React.Event.Activated] = v6,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                    Description = React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 2,
                            TextWrapped = true,
                            BackgroundTransparency = 1,
                            Text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Message.ProblemNotInScene"),
                            FontFace = normalizeFontFace(v7.Tokens.Typography.HeadingSmall.Font),
                            TextColor3 = Theme.TextEmphasis.Color,
                            TextTransparency = Theme.TextEmphasis.Transparency,
                            TextSize = if not a1.isSmallPortraitMode then 20 else 12,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            Size = UDim2.new(1, -24, 0, if not a1.isSmallPortraitMode then 40 else 24),
                        }
                    ),
                }
            ),
        }
    )
    local createElement_22 = React.createElement
    local v17 = {
        BackgroundTransparency = 0,
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, v2),
        BackgroundColor3 = Color3.fromHex("#4F545F"),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
    }
    local v18 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
            }
        ),
    }
    local createElement_24 = React.createElement
    local v19 = {BackgroundTransparency = 1}
    local v20 = if not a1.isSmallPortraitMode then
        UDim2.new(0, if not a1.isSmallPortraitMode then 612 else 400, 1, 0)
    else
        UDim2.new(1, 0, 1, 0)
    v19.Size = v20
    v20 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
                PaddingLeft = UDim.new(0, 16),
                PaddingRight = UDim.new(0, 16),
            }
        ),
    }
    local createElement_26 = React.createElement
    local v21 = {
        marginBetween = 8,
        forcedFillDirection = if not a1.isSmallPortraitMode then nil else Enum.FillDirection.Vertical,
    }
    local v22 = {}
    local v23 = {buttonType = ButtonType.Secondary}
    local v24 = {
        onActivated = v5,
        text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.AttachScreenshot"),
    }
    v23.props = v24

    if not v1 then
        v24 = {buttonType = ButtonType.PrimarySystem}
        v24.props = {
            onActivated = v6,
            text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.HighlightScene"),
        }
    else
        v24 = nil
    end

    v22[1] = v23
    v22[2] = v24
    v21.buttons = v22
    v20.ActionButtons = createElement_26(ButtonStack, v21)
    v18.Container = createElement_24("Frame", v19, v20)
    v16.Footer = createElement_22("Frame", v17, v18)
    v14.ScreenshotDialog = createElement_7(ImageSetButton, v15, v16)
    v12.Container = createElement_2("Frame", v13, v14)

    return createElement("TextButton", v11, v12)
end