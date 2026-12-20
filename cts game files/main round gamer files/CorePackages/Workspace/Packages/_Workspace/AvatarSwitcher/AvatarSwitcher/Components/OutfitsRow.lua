-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitsRow
-- Decompile time: 2.66 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local OutfitTile = require(AvatarSwitcher.Components.OutfitTile)

require(AvatarSwitcher.types)

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: React (val), OutfitTile (val), Foundation (val)
    -- types: a1: table
    local v1, v2
    local v3 = {}

    for i, j in a1.outfits do
        v2 = "Outfit" .. (j.id or i)
        v3[v2] = (React.createElement(
            OutfitTile,
            {
                outfitInfo = j,
                disabled = a1.disabled,
                LayoutOrder = i,
                gridPosition = {row = a1.rowNumber, column = i},
            }
        ))
    end

    local v4 = #a1.outfits + 1
    local desiredItemsCount = a1.desiredItemsCount

    for k = v4, desiredItemsCount do
        v1 = "Filler" .. k
        v3[v1] = (React.createElement(
            Foundation.View,
            {tag = "size-full-0", LayoutOrder = k}
        ))
    end

    return React.createElement(
        Foundation.View,
        {tag = "row size-full-0 auto-y gap-medium flex-x-fill padding-bottom-large"},
        v3
    )
end)