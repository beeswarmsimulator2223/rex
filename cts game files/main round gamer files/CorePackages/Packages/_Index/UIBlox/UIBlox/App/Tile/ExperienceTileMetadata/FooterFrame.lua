-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ExperienceTileMetadata.FooterFrame
-- Decompile time: 0.74 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local u12 = {}
u12.size = UDim2.fromScale(1, 1)

return function(a1) -- Line: 22; upvalues: Cryo (val), u12 (val), React (val); types: a1: table
    local v1 = Cryo.Dictionary.join(u12, a1)
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = v1.size,
            Position = v1.position,
            AnchorPoint = v1.anchorPoint,
            LayoutOrder = v1.layoutOrder,
        },
        v1.children
    )
end