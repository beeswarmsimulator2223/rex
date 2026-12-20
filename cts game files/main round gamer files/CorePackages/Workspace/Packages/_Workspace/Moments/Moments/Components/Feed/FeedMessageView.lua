-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.FeedMessageView
-- Decompile time: 4.08 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local FFlagMomentsParentTimeLimit = MomentsCommon.Flags.FFlagMomentsParentTimeLimit
local Button = Foundation.Button
local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useTokens = Foundation.Hooks.useTokens
local FormFactor = MomentsCommon.Enums.FormFactor

local function renderGraphic(a1, a2)
    -- Line: 81
    -- upvalues: FoundationCloudAssets (val), React (val), Image (val), Icon (val), IconSize (val)
    -- upvalues: FFlagMomentsParentTimeLimit (val), View (val)
    -- types: a1: table
    if a1.pictogram ~= nil then
        local v1 = FoundationCloudAssets.Assets[a1.pictogram]
        return React.createElement(
            Image,
            {
                LayoutOrder = 1,
                tag = "size-full-0",
                testId = "--moments-feed-message--pictogram",
                Image = v1.assetId,
                aspectRatio = v1.size.X / v1.size.Y,
                imageStyle = a2,
                Size = UDim2.new(1, 0, 0, 199),
            }
        )
    end

    local iconName = a1.iconName

    if iconName == nil then
        return nil
    end

    local createElement_2 = React.createElement
    local v2 = {
        testId = "--moments-feed-message--icon",
        ZIndex = 2,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        name = iconName,
    }
    local iconSize = a1.iconSize or IconSize.Large
    v2.size = iconSize
    v2.style = a2
    local v3 = createElement_2(Icon, v2)

    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "size-full-0",
            Size = UDim2.new(1, 0, 0, if not a1.tilted then 140 else 180),
        },
        {
            Cluster = if not a1.tilted then
                v3
            else
                React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center",
                        Size = UDim2.fromOffset(94, 94),
                    },
                    {
                        TiltFrame = React.createElement(
                            View,
                            {
                                Rotation = -15,
                                testId = "--moments-feed-message--tilt-frame",
                                ZIndex = 1,
                                tag = ("position-center-center anchor-center-center stroke-standard stroke-default %*"):format(FFlagMomentsParentTimeLimit and a1.frameRadiusTag or "radius-large"),
                                Size = UDim2.fromOffset(115, 115),
                            }
                        ),
                        Glyph = v3,
                    }
                ),
        }
    )
end

return function(a1)
    -- Line: 140
    -- upvalues: useTokens (val), useFormFactor (val), FormFactor (val), React (val), View (val), renderGraphic (val)
    -- upvalues: Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useFormFactor() == FormFactor.Wide
    local primaryAction = a1.primaryAction

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-xxlarge size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            sizeConstraint = {MaxSize = if not v2 then nil else Vector2.new(420, (1 / 0))},
            testId = a1.testId or "--moments-feed-message",
        },
        {
            TextBlock = React.createElement(
                View,
                {LayoutOrder = 1, tag = "col align-x-center gap-medium size-full-0 auto-y"},
                {
                    Graphic = renderGraphic(a1, v1.Color.Content.Emphasis),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                            Text = a1.title,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 3,
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                            Text = a1.description,
                        }
                    ),
                }
            ),
            ButtonGroup = if primaryAction == nil then
                nil
            else
                React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "row align-x-center gap-small auto-xy"},
                    {
                        Primary = React.createElement(
                            Button,
                            {
                                LayoutOrder = 1,
                                onActivated = primaryAction.onActivated,
                                size = InputSize.Medium,
                                text = primaryAction.text,
                                testId = primaryAction.testId or "--moments-feed-message--primary",
                                variant = ButtonVariant.Emphasis,
                            }
                        ),
                    }
                ),
        }
    )
end