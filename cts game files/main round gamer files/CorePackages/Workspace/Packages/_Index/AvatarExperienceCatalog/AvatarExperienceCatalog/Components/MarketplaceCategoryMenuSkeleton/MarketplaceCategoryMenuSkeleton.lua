-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.MarketplaceCategoryMenuSkeleton.MarketplaceCategoryMenuSkeleton
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), React (val), Skeleton (val), Radius (val), View (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = a1.numCategoryChips or 6
    local chipHeight = a1.chipHeight or v2.Size.Size_800
    local chipWidth = a1.chipWidth or v2.Size.Size_2800
    local v4 = {}

    for i = 1, v3 do
        v1 = ("Chip-%*"):format(i)
        v4[v1] = (React.createElement(
            Skeleton,
            {
                radius = Radius.Circle,
                Size = UDim2.fromOffset(chipWidth, chipHeight),
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row gap-small size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            testId = a1.testId or "--marketplace-category-menu-skeleton",
        },
        v4
    )
end)