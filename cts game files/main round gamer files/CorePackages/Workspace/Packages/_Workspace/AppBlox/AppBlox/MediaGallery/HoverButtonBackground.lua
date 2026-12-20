-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.HoverButtonBackground
-- Decompile time: 3.26 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local validateImage = UIBlox.Core.ImageSet.Validator.validateImage
local withStyle = UIBlox.Core.Style.withStyle
local t = require(Parent.t)
local v1 = Roact.PureComponent:extend("HoverButtonBackground")
v1.validateProps = t.strictInterface({
    sidePadding = t.optional(t.number),
    image = t.optional(validateImage),
    sliceCenter = t.optional(t.Rect),
})

function v1.render(a1) -- Line: 31; upvalues: withStyle (val), Roact (val), ImageSetLabel (val)
    local u17 = if not a1.props.sidePadding then
        UDim2.new()
    else
        (UDim2.new(a1.props.sidePadding, UDim.new()))
            + UDim2.new(a1.props.sidePadding, UDim.new())
    return withStyle(function(a1_2) -- Line: 36; upvalues: Roact (upval), ImageSetLabel (upval), u17 (val), a1 (val)
        local BackgroundOnHover = a1_2.Theme.BackgroundOnHover
        return Roact.createElement(
            ImageSetLabel,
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