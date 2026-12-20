-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SplitTile.ExperienceTile.getExperienceTileRelativeHeight
-- Decompile time: 2.06 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Cryo = require(Parent_3.Cryo)

require(Parent.Style.StyleTypes)

local setDefault = require(Parent_2.Utility.setDefault)
local Constants = require(Parent_4.Constants)
local AspectRatioMode = require(Parent_4.Enum.AspectRatioMode)
local getAspectRatio = require(Parent_4.getAspectRatio)

return function(a1, a2, a3, a4, a5)
    -- Line: 33
    -- upvalues: Cryo (val), Constants (val), setDefault (val), AspectRatioMode (val), getAspectRatio (val)
    -- types: a3: number?, a4: number?
    local v1 = a5 or {}
    local v2 = Cryo.Dictionary.join(Constants.getDefaultStyleProps(a1), v1)
    local v3 = setDefault(a4, Constants.DEFAULT_FOOTER_HEIGHT)
    v1 = setDefault(a3, Constants.DEFAULT_TEXT_LINE_COUNT)
    local v4 = setDefault(a2, AspectRatioMode.Square)
    local topContentPadding = v2.topContentPadding
    local bottomContentPadding = v2.bottomContentPadding
    local contentTitleFont = v2.contentTitleFont
    local contentTitlePadding = v2.contentTitlePadding
    local selectionCursorPadding = v2.selectionCursorPadding
    local v5 = selectionCursorPadding.Left + selectionCursorPadding.Right
        + topContentPadding.Left
        + topContentPadding.Right
    local v6 = (math.floor(v1 * contentTitleFont.RelativeSize * a1.Font.BaseSize + contentTitlePadding))
        + v3
    local v7 = topContentPadding.Top + topContentPadding.Bottom
    local v8 = bottomContentPadding.Top + bottomContentPadding.Bottom
    local v9 = selectionCursorPadding.Top + selectionCursorPadding.Bottom
    local v10 = v7 + v8 + v9
    local v11 = getAspectRatio(v4)

    return UDim.new(v11, -1 * v5 * v11 + v6 + v10)
end