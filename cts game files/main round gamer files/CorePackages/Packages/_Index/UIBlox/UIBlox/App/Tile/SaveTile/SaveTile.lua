-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.SaveTile.SaveTile
-- Decompile time: 2.44 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local Images = require(Parent_2.App.ImageSet.Images)
local Tile = require(Parent.BaseTile.Tile)
local u28 = Roact.PureComponent:extend("SaveTile")
u28.validateProps = t.strictInterface({
    hasRoundedCorners = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
    isDisabled = t.optional(t.boolean),
    thumbnail = t.optional(t.union(t.string, t.table)),
    thumbnailSize = t.optional(t.UDim2),
    thumbnailTransparency = t.optional(t.number),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    thumbnailRef = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u28.defaultProps = {
    hasRoundedCorners = true,
    thumbnailTransparency = 0,
    isRoactGamepadEnabled = true,
    thumbnail = Images["icons/actions/edit/add"],
    thumbnailSize = UDim2.new(0, 36, 0, 36),
}

function u28.render(a1) -- Line: 54; upvalues: Roact (val), Tile (val)
    local hasRoundedCorners = a1.props.hasRoundedCorners
    local onActivated = a1.props.onActivated
    local isDisabled = a1.props.isDisabled
    local thumbnail = a1.props.thumbnail
    local thumbnailSize = a1.props.thumbnailSize
    local thumbnailTransparency = a1.props.thumbnailTransparency
    local createElement = Roact.createElement
    local v1 = {
        hasRoundedCorners = hasRoundedCorners,
        name = "",
        onActivated = onActivated,
        isDisabled = isDisabled,
        thumbnail = thumbnail,
        thumbnailSize = thumbnailSize,
        thumbnailTransparency = thumbnailTransparency,
        isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled,
        NextSelectionLeft = a1.props.NextSelectionLeft,
        NextSelectionRight = a1.props.NextSelectionRight,
        NextSelectionUp = a1.props.NextSelectionUp,
        NextSelectionDown = a1.props.NextSelectionDown,
    }
    v1[Roact.Ref] = a1.props.thumbnailRef

    return createElement(Tile, v1)
end

return Roact.forwardRef(function(a1, a2) -- Line: 79; upvalues: Roact (val), u28 (val), Cryo (val)
    return Roact.createElement(
        u28,
        Cryo.Dictionary.join(
            a1,
            {thumbnailRef = a2}
        )
    )
end)