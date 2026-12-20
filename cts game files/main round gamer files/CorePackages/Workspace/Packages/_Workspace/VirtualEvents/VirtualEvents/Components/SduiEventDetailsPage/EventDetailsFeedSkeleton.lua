-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.EventDetailsFeedSkeleton
-- Decompile time: 6.30 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local EventDetailsActionBarSkeleton = require(script.Parent.EventDetailsActionBarSkeleton)
local FFlagLuaAppSduiEventDetailsActionBarInFeed = (require(Parent.SharedFlags)).FFlagLuaAppSduiEventDetailsActionBarInFeed

return React.memo(function()
    -- Line: 19
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    -- upvalues: FFlagLuaAppSduiEventDetailsActionBarInFeed (val), EventDetailsActionBarSkeleton (val)
    local v1 = useTokens()
    local Size_1400 = v1.Size.Size_1400
    local v2 = v1.Typography.CaptionLarge.LineHeight
        * v1.Typography.CaptionLarge.FontSize

    return React.createElement(
        View,
        {
            tag = "col gap-large size-full auto-y padding-top-medium",
            testId = "--event-details-feed-skeleton",
        },
        {
            AttributionRow = React.createElement(
                View,
                {tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = 1},
                {
                    Icon = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.fromOffset(Size_1400, Size_1400),
                            radius = Radius.Medium,
                        }
                    ),
                    TextColumn = React.createElement(
                        View,
                        {tag = "col fill gap-small auto-xy", LayoutOrder = 2},
                        {
                            Title = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromOffset(v1.Size.Size_2800 * 2, v2),
                                    radius = Radius.Small,
                                }
                            ),
                            Host = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromOffset(v1.Size.Size_2800, v2),
                                    radius = Radius.Small,
                                }
                            ),
                        }
                    ),
                }
            ),
            ActionBar = if not FFlagLuaAppSduiEventDetailsActionBarInFeed then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full-0 auto-y", LayoutOrder = 2},
                    {Skeleton = React.createElement(EventDetailsActionBarSkeleton)}
                ),
            Description = React.createElement(
                View,
                {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 3},
                {
                    Header = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.fromOffset(v1.Size.Size_2800 * 2, v1.Typography.HeadingSmall.LineHeight * v1.Typography.HeadingSmall.FontSize),
                            radius = Radius.Small,
                        }
                    ),
                    Text = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(1, 0, 0, v1.Typography.CaptionMedium.LineHeight * v1.Typography.CaptionMedium.FontSize * 3),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
        }
    )
end)