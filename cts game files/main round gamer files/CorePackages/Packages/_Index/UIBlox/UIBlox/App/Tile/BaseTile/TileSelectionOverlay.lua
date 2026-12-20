-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.TileSelectionOverlay
-- Decompile time: 2.91 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local Images = require(Parent.App.ImageSet.Images)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local v1 = Roact.PureComponent:extend("TileSelectionOverlay")
v1.validateProps = t.strictInterface({ZIndex = t.optional(t.integer), cornerRadius = t.optional(t.UDim)})
v1.defaultProps = {cornerRadius = UDim.new(0, 0)}

function v1.render(a1) -- Line: 26; upvalues: Images (val), withStyle (val), Roact (val), ImageSetComponent (val)
    local ZIndex = a1.props.ZIndex
    local cornerRadius = a1.props.cornerRadius
    local u6 = Images["icons/actions/selectOn"]
    local u10 = u6.ImageRectSize / Images.ImagesResolutionScale

    return withStyle(function(a1)
        -- Line: 33
        -- upvalues: Roact (upval), ZIndex (val), ImageSetComponent (upval), u6 (val), u10 (val), cornerRadius (val)
        local Theme = a1.Theme
        local Tokens = a1.Tokens
        local createElement = Roact.createElement
        local v1 = {
            BorderSizePixel = 0,
            BackgroundColor3 = Theme.Overlay.Color,
            BackgroundTransparency = Theme.Overlay.Transparency,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = ZIndex,
        }
        local v2 = {
            SelectionImage = Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(1, 0),
                    Image = u6,
                    Position = UDim2.new(1, -Tokens.Size.Size_50, 0, Tokens.Size.Size_50),
                    Size = UDim2.new(0, u10.X, 0, u10.Y),
                }
            ),
        }
        local v3 = cornerRadius ~= UDim.new(0, 0)
            and Roact.createElement(
                "UICorner",
                {CornerRadius = cornerRadius}
            )
            or nil
        v2.UICorner = v3

        return createElement("Frame", v1, v2)
    end)
end

return v1