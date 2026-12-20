-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ExperienceTile.getExperienceTileHeight
-- Decompile time: 1.17 ms

local Parent_4 = script.Parent
local Parent_3 = Parent_4.Parent.Parent.Parent

require(Parent_3.Style.StyleTypes)
require(Parent_4.Constants)
require(Parent_4.Enum.AspectRatioMode)

local getExperienceTileRelativeHeight = require(Parent_4.getExperienceTileRelativeHeight)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 18
    -- upvalues: getExperienceTileRelativeHeight (val)
    -- types: a2: number, a4: number?, a5: number?
    local v1 = getExperienceTileRelativeHeight(a1, a3, a4, a5, a6)
    return (math.floor(a2 * v1.Scale + v1.Offset))
end