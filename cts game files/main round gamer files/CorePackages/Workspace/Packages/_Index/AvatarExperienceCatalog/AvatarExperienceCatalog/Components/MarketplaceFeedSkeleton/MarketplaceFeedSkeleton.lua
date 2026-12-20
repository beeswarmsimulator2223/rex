-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.MarketplaceFeedSkeleton.MarketplaceFeedSkeleton
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local CompositionTags = (require(Parent.AppComposition)).CompositionTags

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val), CompositionTags (val)
    -- types: a1: table
    local createElement, v1, v2
    local v3 = useTokens()
    local v4 = a1.numCarousels or 4
    local rowHeight = a1.rowHeight or v3.Size.Size_3000 * 2
    local headerHeight = a1.headerHeight or v3.Size.Size_400
    local v5 = a1.headerWidthFraction or 0.4
    local v6 = {}

    for i = 1, v4 do
        v1 = ("Carousel-%*"):format(i)
        createElement = React.createElement
        v2 = {
            Header = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(v5, 0, 0, headerHeight),
                    radius = Radius.Medium,
                }
            ),
            Row = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, rowHeight),
                    radius = Radius.Medium,
                }
            ),
        }
        v6[v1] = (createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = i},
            v2
        ))
    end

    return React.createElement(
        View,
        {
            tag = {
                ["col gap-xlarge size-full auto-y padding-y-small"] = true,
                [CompositionTags.ContentRegion.Body] = true,
            },
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "--marketplace-feed-skeleton",
        },
        v6
    )
end)