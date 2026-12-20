-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.renderBlankTile
-- Decompile time: 0.77 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes
local React = require(Parent.React)
local u16 = React.memo(function(a1) -- Line: 15; upvalues: React (val); types: a1: table
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = a1.index}
    )
end)

return function(a1) -- Line: 23; upvalues: React (val), u16 (val), GameCollectionItemTypes (val); types: a1: table
    return (React.createElement(u16, a1)), GameCollectionItemTypes.GameCollectionItemType.Blank
end