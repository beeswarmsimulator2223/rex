-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.RestartScreenshotDialog
-- Decompile time: 5.70 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local React = require(CorePackages.Packages.React)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local HeaderBar = UIBlox.App.Bar.HeaderBar
local useStyle = UIBlox.Core.Style.useStyle
local Parent_2 = script.Parent.Parent
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Divider = require(Parent_2.Components.Divider)

return function(a1)
    -- Line: 28
    -- upvalues: useStyle (val), React (val), HeaderBar (val), RobloxTranslator (val), Divider (val)
    -- upvalues: normalizeFontFace (val), ButtonStack (val), ButtonType (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local v2 = 48
    local v3 = 180
    local v4 = 50

    if a1.isSmallPortraitMode then
        v2 = 84
        v3 = 260
        v4 = 100
    end

    local v5 = if not a1.isSmallPortraitMode then 480 else 343
    local createElement = React.createElement
    local v6 = {
        ZIndex = 5,
        Size = UDim2.new(0, v5, 0, v3),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Color3.fromHex("#4F545F"),
    }
    local v7 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
        HeaderAndContent = React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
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
                    HeaderBar,
                    {
                        backgroundTransparency = 1,
                        barHeight = 48,
                        LayoutOrder = 1,
                        renderLeft = function() -- Line: 65
                        end,
                        renderRight = function() -- Line: 67
                        end,
                        title = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.RetakeScene"),
                    }
                ),
                Divider = React.createElement(
                    Divider,
                    {LayoutOrder = 2}
                ),
                Description = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        Size = UDim2.new(1, 0, 1, -v2 - 1),
                    },
                    {
                        Padding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, 8),
                                PaddingBottom = UDim.new(0, 8),
                                PaddingLeft = UDim.new(0, 16),
                                PaddingRight = UDim.new(0, 16),
                            }
                        ),
                        TextBody = React.createElement(
                            "TextLabel",
                            {
                                LayoutOrder = 3,
                                TextSize = 16,
                                TextWrapped = true,
                                BackgroundTransparency = 1,
                                Text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Message.RetakeScene"),
                                FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                                TextColor3 = Theme.TextEmphasis.Color,
                                TextTransparency = Theme.TextEmphasis.Transparency,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                Size = UDim2.new(1, 0, 0, v4),
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_9 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, v2),
        Position = UDim2.new(0, 0, 1, -v2),
    }
    local v9 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 6),
                PaddingBottom = UDim.new(0, 6),
                PaddingLeft = UDim.new(0, 16),
                PaddingRight = UDim.new(0, 16),
            }
        ),
    }
    local createElement_11 = React.createElement
    local v10 = {
        forcedFillDirection = if not a1.isSmallPortraitMode then
            Enum.FillDirection.Horizontal
        else
            Enum.FillDirection.Vertical,
    }
    local v11 = {}
    local v12 = {
        buttonType = ButtonType.Secondary,
        props = if not a1.isSmallPortraitMode then
            {
                onActivated = a1.onCancel,
                text = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Cancel"),
            }
        else
            {
                onActivated = a1.onCancel,
                text = RobloxTranslator:FormatByKey("InGame.InspectMenu.Action.Cancel"),
                size = UDim2.new(1, 0, 0, 28),
                fontStyle = Font.Body2,
            },
    }
    local v13 = {
        buttonType = ButtonType.PrimarySystem,
        props = if not a1.isSmallPortraitMode then
            {
                onActivated = a1.onRestart,
                text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.BackToExperience"),
            }
        else
            {
                onActivated = a1.onRestart,
                text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.BackToExperience"),
                size = UDim2.new(1, 0, 0, 28),
                fontStyle = Font.Body2,
            },
    }
    v11[1] = v12
    v11[2] = v13
    v10.buttons = v11
    v9.ActionButtons = createElement_11(ButtonStack, v10)
    v7.Footer = createElement_9("Frame", v8, v9)

    return createElement("Frame", v6, v7)
end