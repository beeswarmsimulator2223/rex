-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemIcon
-- Decompile time: 2.77 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local Images = require(Parent_2.App.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local ItemTileEnums = require(Parent.Enum.ItemTileEnums)
local v1 = Roact.PureComponent:extend("ItemIcon")
local u36 = {}
u36[ItemTileEnums.ItemIconType.AnimationBundle] = Images["icons/status/item/bundle"]
u36[ItemTileEnums.ItemIconType.Bundle] = Images["icons/status/item/bundle"]
u36[ItemTileEnums.ItemIconType.DynamicHead] = Images["icons/status/dynamicHead_small"]
v1.validateProps = t.strictInterface({
    itemIconType = t.intersection(
        ItemTileEnums.ItemIconType.isEnumValue,
        function(a1) -- Line: 24; upvalues: u36 (val)
            if u36[a1] then
                return true
            end

            return false, "Unknown ItemType " .. a1
        end
    ),
})

function v1.render(a1)
    -- Line: 37
    -- upvalues: u36 (val), Images (val), withStyle (val), Roact (val), ImageSetComponent (val)
    local u4 = u36[a1.props.itemIconType]
    local u8 = u4.ImageRectSize / Images.ImagesResolutionScale

    return withStyle(function(a1) -- Line: 43; upvalues: Roact (upval), ImageSetComponent (upval), u4 (val), u8 (val)
        local Theme = a1.Theme
        local Tokens = a1.Tokens

        return Roact.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 1),
                Image = u4,
                ImageColor3 = Theme.IconEmphasis.Color,
                ImageTransparency = Theme.IconEmphasis.Transparency,
                Position = UDim2.new(1, -Tokens.Size.Size_200, 1, -Tokens.Size.Size_200),
                Size = UDim2.new(0, u8.X, 0, u8.Y),
            }
        )
    end)
end

return v1