-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.EndState.MomentsEndStateView
-- Decompile time: 4.80 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local FormFactor = MomentsCommon.Enums.FormFactor
local u38 = {
    title = "Feature.Moments.Label.NonInfiniteScrollEndTitle",
    description = "Feature.Moments.Description.NonInfiniteScrollEndBody",
    loadMore = "Feature.Moments.Action.Continue",
}
local u39 = {title = "Feature.Moments.Label.FeedEndTitle", description = "Feature.Moments.Label.FeedEndBody"}

local function resolveLocalized(a1, a2) -- Line: 52; types: a1: string?, a2: string
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return a2
end

return function(a1)
    -- Line: 84
    -- upvalues: useTokens (val), useFormFactor (val), FormFactor (val), useLocalization (val), u39 (val), u38 (val)
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Text (val), Button (val), FillBehavior (val)
    -- upvalues: InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useFormFactor() == FormFactor.Wide
    local v4 = useLocalization(if a1.showLoadMore ~= false then u38 else u39)
    local title = v4.title
    local v5 = if title == nil then
        "There are more Moments to watch"
    else
        if title == "" then "There are more Moments to watch" else title
    local description = v4.description
    local v6 = if description == nil then
        "We've paused your feed. You can decide if you'd like to continue watching."
    else
        if description == "" then
            "We've paused your feed. You can decide if you'd like to continue watching."
        else
            description
    local loadMore = v4.loadMore

    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center gap-xxlarge size-full clip bg-surface-0",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Content = React.createElement(
                View,
                {
                    tag = "col align-x-center gap-xxlarge size-full-0 auto-y",
                    sizeConstraint = {MaxSize = if not v3 then nil else Vector2.new(420, (1 / 0))},
                },
                {
                    TextBlock = React.createElement(
                        View,
                        {LayoutOrder = 1, tag = "col align-x-center gap-medium size-full-0 auto-y"},
                        {
                            Graphic = React.createElement(
                                View,
                                {
                                    LayoutOrder = 1,
                                    tag = "align-x-center align-y-center size-full-0 auto-y",
                                    Size = UDim2.new(1, 0, 0, 180),
                                },
                                {
                                    IconCluster = React.createElement(
                                        View,
                                        {
                                            tag = "position-center-center anchor-center-center",
                                            testId = "moments-end-state-icon-cluster",
                                            Size = UDim2.fromOffset(94, 94),
                                        },
                                        {
                                            TiltFrame = React.createElement(
                                                View,
                                                {
                                                    tag = "position-center-center anchor-center-center stroke-standard stroke-default radius-large",
                                                    Rotation = -15,
                                                    testId = "moments-end-state-tilt-frame",
                                                    ZIndex = 1,
                                                    Size = UDim2.fromOffset(115, 115),
                                                }
                                            ),
                                            Glyph = React.createElement(
                                                Icon,
                                                {
                                                    name = "icons/brands/moments_large",
                                                    testId = "moments-end-state-brand-icon",
                                                    ZIndex = 2,
                                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                                    Position = UDim2.fromScale(0.5, 0.5),
                                                    size = IconSize.Large,
                                                    style = v2.Color.Content.Emphasis,
                                                }
                                            ),
                                        }
                                    ),
                                }
                            ),
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                                    Text = v5,
                                }
                            ),
                            Description = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 3,
                                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                                    Text = v6,
                                }
                            ),
                        }
                    ),
                    ButtonGroup = if not v1 then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = "col align-x-center gap-small auto-y",
                                Size = UDim2.fromOffset(200, 0),
                            },
                            {
                                LoadMore = React.createElement(
                                    Button,
                                    {
                                        LayoutOrder = 1,
                                        testId = "moments-end-state-load-more",
                                        fillBehavior = FillBehavior.Fill,
                                        onActivated = a1.onLoadMore,
                                        size = InputSize.Medium,
                                        text = if loadMore == nil then
                                            "Continue"
                                        else
                                            if loadMore == "" then "Continue" else loadMore,
                                        variant = ButtonVariant.Standard,
                                        width = UDim.new(1, 0),
                                    }
                                ),
                            }
                        ),
                }
            ),
        }
    )
end