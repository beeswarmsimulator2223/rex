-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Button.HoverButtonBackground
-- Decompile time: 2.39 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local ImageSetComponent = require(Parent.ImageSet.ImageSetComponent)
local validateImage = require(Parent.ImageSet.Validator.validateImage)
local withStyle = require(Parent.Style.withStyle)
local v1 = Roact.PureComponent:extend("HoverButtonBackground")
v1.validateProps = t.strictInterface({
    sidePadding = t.optional(t.number),
    image = t.optional(validateImage),
    sliceCenter = t.optional(t.Rect),
})

function v1.render(a1) -- Line: 32; upvalues: withStyle (val), Roact (val), ImageSetComponent (val)
    local u17 = if not a1.props.sidePadding then
        UDim2.new()
    else
        (UDim2.new(a1.props.sidePadding, UDim.new()))
            + UDim2.new(a1.props.sidePadding, UDim.new())
    return withStyle(function(a1_2)
        -- Line: 37
        -- upvalues: Roact (upval), ImageSetComponent (upval), u17 (val), a1 (val)
        local BackgroundOnHover = a1_2.Theme.BackgroundOnHover
        return Roact.createElement(
            ImageSetComponent.Label,
            {
                Size = (UDim2.fromScale(1, 1)) + u17,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = if not a1.props.image then BackgroundOnHover.Color else nil,
                BackgroundTransparency = if not a1.props.image then BackgroundOnHover.Transparency else 1,
                Image = a1.props.image,
                ImageColor3 = BackgroundOnHover.Color,
                ImageTransparency = BackgroundOnHover.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = a1.props.sliceCenter,
            },
            {
                corner = if not a1.props.image then
                    Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 8)}
                    )
                else
                    nil,
            }
        )
    end)
end

return v1