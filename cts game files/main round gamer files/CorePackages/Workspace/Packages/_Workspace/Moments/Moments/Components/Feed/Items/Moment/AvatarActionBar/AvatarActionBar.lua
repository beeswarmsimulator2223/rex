-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.AvatarActionBar.AvatarActionBar
-- Decompile time: 14.71 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local Icon = Foundation.Icon
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local ImageWithSkeleton = require(Moments.Components.ImageWithSkeleton)
local FFlagMomentsHideUnavailableAvatarActionBar = require(Moments.Flags.FFlagMomentsHideUnavailableAvatarActionBar)

return function(a1)
    -- Line: 56
    -- upvalues: useTokens (val), FFlagMomentsHideUnavailableAvatarActionBar (val), React (val), View (val)
    -- upvalues: Skeleton (val), Radius (val), ImageWithSkeleton (val), Icon (val), IconName (val), IconSize (val)
    -- upvalues: Text (val), Button (val), Foundation (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_1000 = v1.Size.Size_1000

    if FFlagMomentsHideUnavailableAvatarActionBar and a1.hasLookError then
        return nil
    end

    if a1.isLoading then
        return React.createElement(
            View,
            {
                tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y",
                testId = "moments-avatar-action-bar-skeleton",
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Thumbnail = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        Size = UDim2.fromOffset(Size_1000, Size_1000),
                        radius = Radius.Medium,
                    }
                ),
                Lines = React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "col align-x-left align-y-center gap-xsmall auto-xy"},
                    {
                        Price = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 1,
                                Size = UDim2.fromOffset(64, v1.Size.Size_400),
                            }
                        ),
                        ItemCount = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 2,
                                Size = UDim2.fromOffset(112, v1.Size.Size_300),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y",
            testId = "moments-avatar-action-bar",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Thumbnail = React.createElement(
                ImageWithSkeleton,
                {
                    LayoutOrder = 1,
                    Image = a1.thumbnailImage,
                    Size = UDim2.fromOffset(Size_1000, Size_1000),
                    radius = Radius.Medium,
                    backgroundStyle = v1.Color.Shift.Shift_300,
                }
            ),
            Totals = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col align-x-left align-y-center grow gap-xsmall auto-y"},
                {
                    Price = if not a1.priceText then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = "row align-x-left align-y-center gap-xsmall auto-xy",
                            },
                            {
                                RobuxIcon = React.createElement(
                                    Icon,
                                    {
                                        LayoutOrder = 1,
                                        name = IconName.Robux,
                                        size = IconSize.Small,
                                    }
                                ),
                                Amount = React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 2,
                                        tag = "auto-xy text-title-medium text-align-x-left content-emphasis",
                                        testId = "moments-look-price",
                                        Text = a1.priceText,
                                    }
                                ),
                            }
                        ),
                    ItemCount = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-body-medium text-align-x-left content-default",
                            testId = "moments-look-item-count",
                            Text = a1.itemCountText,
                        }
                    ),
                }
            ),
            ShopButton = if not a1.showShopButton then
                nil
            else
                React.createElement(
                    Button,
                    {
                        LayoutOrder = 3,
                        testId = "moments-shop-cta",
                        isDisabled = a1.isShopDisabled,
                        onActivated = a1.onShop,
                        size = Foundation.Enums.InputSize.Medium,
                        text = a1.shopText,
                        variant = Foundation.Enums.ButtonVariant.Emphasis,
                    }
                ),
        }
    )
end