-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.PreciseSelection.ReportPreciseSelectionLandscapeHeader
-- Decompile time: 9.00 ms

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Style.withStyle

local function renderHeaderBarCenter(a1) -- Line: 33; upvalues: withStyle (val), React (val), normalizeFontFace (val)
    return function() -- Line: 34; upvalues: withStyle (upval), React (upval), a1 (val), normalizeFontFace (upval)
        return withStyle(function(a1_2) -- Line: 35; upvalues: React (upval), a1 (upval), normalizeFontFace (upval)
            local Theme = a1_2.Theme
            return React.createElement(
                "TextLabel",
                {
                    TextSize = 20,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = a1,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            )
        end)
    end
end

local function renderHeaderBarLeft(a1)
    -- Line: 54
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    return function()
        -- Line: 55
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a1 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 120, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                BackButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/navigation/pushBack"],
                        onActivated = a1,
                    }
                ),
            }
        )
    end
end

local function renderHeaderBarRight(a1, a2, a3, a4, a5, a6)
    -- Line: 76
    -- upvalues: React (val), Foundation (val), Button (val), ButtonVariant (val), InputSize (val)
    return function()
        -- Line: 84
        -- upvalues: React (upval), Foundation (upval), a3 (val), a4 (val), a5 (val), a6 (val), Button (upval)
        -- upvalues: ButtonVariant (upval), InputSize (upval), a1 (val), a2 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 144, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                CoachmarkWrapper = React.createElement(
                    Foundation.Coachmark,
                    {
                        title = a3,
                        text = a4,
                        isOpen = a5 or false,
                        side = Foundation.Enums.PopoverSide.Bottom,
                        align = Foundation.Enums.PopoverAlign.End,
                        onClose = a6,
                    },
                    {
                        NextButton = React.createElement(
                            Button,
                            {
                                variant = ButtonVariant.Emphasis,
                                inputSize = InputSize.Large,
                                onActivated = a1,
                                text = a2,
                                width = UDim.new(0, 144),
                            }
                        ),
                    }
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 114
    -- upvalues: React (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val), Foundation (val)
    -- upvalues: Button (val), ButtonVariant (val), InputSize (val), withStyle (val), normalizeFontFace (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.1,
        LayoutOrder = 1,
        ZIndex = 2,
        BackgroundColor3 = Color3.fromHex("#000000"),
        Size = UDim2.new(1, 0, 0, 71),
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {backgroundTransparency = 1, barHeight = 72}
    local backAction = a1.backAction

    function v3.renderLeft()
        -- Line: 55
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), backAction (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 120, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                BackButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/navigation/pushBack"],
                        onActivated = backAction,
                    }
                ),
            }
        )
    end

    local nextAction = a1.nextAction
    local nextText = a1.nextText
    local coachmarkTitle = a1.coachmarkTitle
    local coachmarkText = a1.coachmarkText
    local isCoachmarkOpen = a1.isCoachmarkOpen
    local onCoachmarkClose = a1.onCoachmarkClose

    function v3.renderRight()
        -- Line: 84
        -- upvalues: React (upval), Foundation (upval), coachmarkTitle (val), coachmarkText (val), isCoachmarkOpen (val)
        -- upvalues: onCoachmarkClose (val), Button (upval), ButtonVariant (upval), InputSize (upval), nextAction (val)
        -- upvalues: nextText (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 144, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                CoachmarkWrapper = React.createElement(
                    Foundation.Coachmark,
                    {
                        title = coachmarkTitle,
                        text = coachmarkText,
                        isOpen = isCoachmarkOpen or false,
                        side = Foundation.Enums.PopoverSide.Bottom,
                        align = Foundation.Enums.PopoverAlign.End,
                        onClose = onCoachmarkClose,
                    },
                    {
                        NextButton = React.createElement(
                            Button,
                            {
                                variant = ButtonVariant.Emphasis,
                                inputSize = InputSize.Large,
                                onActivated = nextAction,
                                text = nextText,
                                width = UDim.new(0, 144),
                            }
                        ),
                    }
                ),
            }
        )
    end

    local titleText = a1.titleText

    function v3.renderCenter()
        -- Line: 34
        -- upvalues: withStyle (upval), React (upval), titleText (val), normalizeFontFace (upval)
        return withStyle(function(a1)
            -- Line: 35
            -- upvalues: React (upval), titleText (upval), normalizeFontFace (upval)
            local Theme = a1.Theme
            return React.createElement(
                "TextLabel",
                {
                    TextSize = 20,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = titleText,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            )
        end)
    end

    v2.Bar = createElement_2(HeaderBar, v3)

    return createElement("Frame", v1, v2)
end