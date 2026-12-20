-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.PreciseSelection.ReportPreciseSelectionPortraitHeaderFooter
-- Decompile time: 6.59 ms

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

local function renderHeaderBarLeft(a1)
    -- Line: 37
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    return function()
        -- Line: 38
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a1 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 30, 1, 0)},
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

local function renderHeaderBarCenter(a1) -- Line: 59; upvalues: withStyle (val), React (val), normalizeFontFace (val)
    return function() -- Line: 60; upvalues: withStyle (upval), React (upval), a1 (val), normalizeFontFace (upval)
        return withStyle(function(a1_2) -- Line: 61; upvalues: React (upval), a1 (upval), normalizeFontFace (upval)
            local CurrentCamera = game.Workspace.CurrentCamera
            local v1 = 300

            if CurrentCamera ~= nil then
                v1 = CurrentCamera.ViewportSize.X - 150
            end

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
                    Size = UDim2.new(0, v1, 1, 0),
                }
            )
        end)
    end
end

local function renderHeaderBarRight() -- Line: 87; upvalues: React (val)
    return function() -- Line: 88; upvalues: React (upval)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 60, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
        )
    end
end

return {
    PortraitModeHeader = function(a1)
        -- Line: 103
        -- upvalues: React (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val), withStyle (val)
        -- upvalues: normalizeFontFace (val)
        -- types: a1: table
        local createElement = React.createElement
        local v1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.1,
            LayoutOrder = 1,
            ZIndex = 2,
            BackgroundColor3 = Color3.fromHex("#000000"),
            Size = UDim2.new(1, 0, 0, 72),
        }
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {backgroundTransparency = 1, barHeight = 72, margin = 12, isSecondary = true}
        local backAction = a1.backAction

        function v3.renderLeft()
            -- Line: 38
            -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), backAction (val)
            return React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(0, 30, 1, 0)},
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

        function v3.renderRight() -- Line: 88; upvalues: React (upval)
            return React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(0, 60, 1, 0)},
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
            )
        end

        local titleText = a1.titleText

        function v3.renderCenter()
            -- Line: 60
            -- upvalues: withStyle (upval), React (upval), titleText (val), normalizeFontFace (upval)
            return withStyle(function(a1)
                -- Line: 61
                -- upvalues: React (upval), titleText (upval), normalizeFontFace (upval)
                local CurrentCamera = game.Workspace.CurrentCamera
                local v1 = 300

                if CurrentCamera ~= nil then
                    v1 = CurrentCamera.ViewportSize.X - 150
                end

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
                        Size = UDim2.new(0, v1, 1, 0),
                    }
                )
            end)
        end

        v2.Bar = createElement_2(HeaderBar, v3)

        return createElement("Frame", v1, v2)
    end,
    PortraitModeFooter = function(a1)
        -- Line: 124
        -- upvalues: React (val), Foundation (val), Button (val), ButtonVariant (val), InputSize (val)
        -- types: a1: table
        return React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.1,
                LayoutOrder = 4,
                Size = UDim2.new(1, 0, 0, 60),
                BackgroundColor3 = Color3.fromHex("#000000"),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                CoachmarkWrapper = React.createElement(
                    Foundation.Coachmark,
                    {
                        title = a1.coachmarkTitle,
                        text = a1.coachmarkText,
                        isOpen = a1.isCoachmarkOpen or false,
                        side = Foundation.Enums.PopoverSide.Top,
                        align = Foundation.Enums.PopoverAlign.Center,
                        onClose = a1.onCoachmarkClose,
                    },
                    {
                        NextButton = React.createElement(
                            Button,
                            {
                                variant = ButtonVariant.Emphasis,
                                inputSize = InputSize.Large,
                                width = UDim.new(0, 400),
                                onActivated = a1.nextAction,
                                text = a1.nextText,
                            }
                        ),
                    }
                ),
            }
        )
    end,
}