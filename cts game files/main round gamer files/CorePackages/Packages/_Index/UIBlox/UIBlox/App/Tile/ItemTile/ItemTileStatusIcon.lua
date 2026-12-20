-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemTileStatusIcon
-- Decompile time: 2.56 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local useStyle = require(Parent_2.Core.Style.useStyle)
local IconSize = require(Parent_2.App.ImageSet.Enum.IconSize)
local Images = require(Parent_2.App.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local ItemTileEnums = require(Parent.Enum.ItemTileEnums)
local getIconSize = require(Parent_2.App.ImageSet.getIconSize)

local function getIconImage(a1) -- Line: 21; upvalues: ItemTileEnums (val)
    if a1 == ItemTileEnums.StatusStyle.PendingIcon then
        return "icons/status/pending_small"
    end

    if a1 == ItemTileEnums.StatusStyle.AlertIcon then
        return "icons/actions/info_small"
    end

    return nil
end

return function(a1)
    -- Line: 31
    -- upvalues: useStyle (val), ItemTileEnums (val), getIconSize (val), IconSize (val), React (val)
    -- upvalues: ImageSetComponent (val), Images (val)
    -- types: a1: table
    local v1
    local Tokens = useStyle().Tokens
    local statusStyle = a1.statusStyle

    if not (if statusStyle ~= ItemTileEnums.StatusStyle.PendingIcon then
        if statusStyle ~= ItemTileEnums.StatusStyle.AlertIcon then nil else "icons/actions/info_small"
    else
        "icons/status/pending_small") then
        return nil
    end

    local v2 = getIconSize(IconSize.Small)
    local Emphasis = Tokens.Color.Content.Emphasis

    return React.createElement(
        ImageSetComponent.Label,
        {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(Tokens.Size.Size_200, Tokens.Size.Size_200),
            Size = UDim2.fromOffset(v2, v2),
            Image = Images[v1],
            ImageColor3 = Emphasis.Color3,
            ImageTransparency = Emphasis.Transparency,
        }
    )
end