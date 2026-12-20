-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.TileUnselectedOverlay
-- Decompile time: 2.05 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Images = require(Parent.App.ImageSet.Images)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local withStyle = require(Parent.Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("TileUnselectedOverlay")
local u32 = Images["squircles/hollow"]
v1.validateProps = t.strictInterface({ZIndex = t.optional(t.integer)})

function v1.render(a1) -- Line: 28; upvalues: withStyle (val), Roact (val), ImageSetComponent (val), u32 (val)
    local ZIndex = a1.props.ZIndex
    return withStyle(function(a1)
        -- Line: 31
        -- upvalues: Roact (upval), ZIndex (val), ImageSetComponent (upval), u32 (upval)
        local Tokens = a1.Tokens
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = ZIndex,
            },
            {
                SelectionImage = Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(1, 0),
                        Image = u32,
                        Position = UDim2.new(1, -Tokens.Size.Size_200, 0, Tokens.Size.Size_200),
                        Size = UDim2.fromOffset(24, 24),
                    }
                ),
            }
        )
    end)
end

return v1