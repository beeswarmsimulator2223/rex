-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusCard.PostStatusCardView
-- Decompile time: 13.41 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Button = Foundation.Button
local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local ColorMode = Foundation.Enums.ColorMode
local FillBehavior = Foundation.Enums.FillBehavior
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local MomentMediaTile = MomentsCommon.Media.MomentMediaTile
local useTokens = Foundation.Hooks.useTokens
local Constants = require(Moments.Constants)

local function renderMedia(a1, a2)
    -- Line: 77
    -- upvalues: React (val), View (val), MomentMediaTile (val), SharedFlags (val), Icon (val), BuilderIcons (val)
    -- upvalues: IconSize (val)
    -- types: a1: table, a2: number
    local v1

    if a1.kind == "thumbnail" then
        v1 = table.clone(a1.mediaItem)
        v1.cornerRadius = a2

        return React.createElement(
            View,
            {LayoutOrder = 1, tag = "size-1200-1200", testId = "moments-post-status-card-thumbnail"},
            {
                Tile = React.createElement(
                    MomentMediaTile,
                    {isActive = false, mediaItem = v1}
                ),
            }
        )
    end

    v1 = a1.kind == "momentsIcon"
    local FFlagMomentsPostFeedbackListener = SharedFlags.FFlagMomentsPostFeedbackListener
        and a1.kind == "moderated"
    local createElement_3 = React.createElement
    local v2 = {}
    local createElement_4 = React.createElement
    local v3 = {}
    local Moments = if not v1 then
        if not FFlagMomentsPostFeedbackListener then
            BuilderIcons.Icon.ArrowSpinClockwiseDashed
        else
            BuilderIcons.Icon.TriangleExclamation
    else
        BuilderIcons.Icon.Moments
    v3.name = Moments
    v3.size = IconSize.Large
    v2.Icon = createElement_4(Icon, v3)

    return createElement_3(
        View,
        {
            LayoutOrder = 1,
            tag = "row align-x-center align-y-center size-1200-1200 radius-small bg-shift-200",
            testId = if not v1 then
                if not FFlagMomentsPostFeedbackListener then
                    "moments-post-status-card-unavailable"
                else
                    "moments-post-status-card-moderated"
            else
                "moments-post-status-card-moments-icon",
        },
        v2
    )
end

return function(a1)
    -- Line: 112
    -- upvalues: useTokens (val), React (val), Button (val), InputSize (val), FillBehavior (val), View (val)
    -- upvalues: Constants (val), FoundationProvider (val), ColorMode (val), renderMedia (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3, u7 = React.useBinding(400)
    local v4 = React.useCallback(
        function(a1) -- Line: 116; upvalues: u7 (val); types: a1: userdata
            u7(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v5 = if a1.shown == nil then
        UDim2.new()
    else
        React.joinBindings({shown = a1.shown, distance = v3}):map(function(a1) -- Line: 121; types: a1: table
            return UDim2.fromOffset(0, (a1.shown - 1) * a1.distance)
        end)
    local v6 = {}

    for i, j in a1.actions do
        v1 = ("Action%*"):format(i)
        v6[v1] = (React.createElement(
            Button,
            {
                LayoutOrder = i,
                text = j.text,
                variant = j.variant,
                size = InputSize.Small,
                fillBehavior = FillBehavior.Fill,
                onActivated = j.onActivated,
                testId = ("moments-post-status-card-action-%*"):format(i),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "position-top-center anchor-top-center size-full-0 auto-y",
            ZIndex = Constants.ZIndex.PostStatusCard,
        },
        {
            Slide = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Position = v5,
                    [React.Change.AbsoluteSize] = v4,
                },
                {
                    Inset = React.createElement(
                        View,
                        {
                            tag = "col align-x-center size-full-0 auto-y",
                            padding = {
                                top = UDim.new(0, a1.topInset),
                                left = UDim.new(0, a1.leftInset + v2.Padding.XLarge),
                                right = UDim.new(0, a1.rightInset + v2.Padding.XLarge),
                            },
                        },
                        {
                            DarkScope = React.createElement(
                                FoundationProvider,
                                {colorMode = ColorMode.Dark},
                                {
                                    Card = React.createElement(
                                        View,
                                        {
                                            tag = "row align-y-top gap-large size-full-0 auto-y padding-large radius-medium bg-surface-100",
                                            testId = "moments-post-status-card",
                                            sizeConstraint = {MaxSize = Vector2.new(480, (1 / 0))},
                                        },
                                        {
                                            Media = if a1.media == nil then
                                                nil
                                            else
                                                renderMedia(a1.media, v2.Radius.Small),
                                            Content = React.createElement(
                                                View,
                                                {LayoutOrder = 2, tag = "col grow gap-xxsmall auto-y"},
                                                {Title = React.createElement(
                                                    Text,
                                                    {LayoutOrder = 1, tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-end content-emphasis", Text = a1.title}
                                                ), Body = React.createElement(
                                                    Text,
                                                    {LayoutOrder = 2, tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default", Text = a1.body}
                                                ), Actions = if not (#a1.actions > 0) then
                                                    nil
                                                else
                                                    React.createElement(
                                                        View,
                                                        {LayoutOrder = 3, tag = "row gap-small size-full-0 auto-y padding-top-medium"},
                                                        v6
                                                    )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end