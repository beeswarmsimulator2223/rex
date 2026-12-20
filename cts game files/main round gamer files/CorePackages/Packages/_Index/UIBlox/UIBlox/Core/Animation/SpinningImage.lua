-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Animation.SpinningImage
-- Decompile time: 3.17 ms

local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent.Parent.t)
local Label = require(Parent.Core.ImageSet.ImageSetComponent).Label
local v1 = Roact.PureComponent:extend("SpinningImage")
v1.validateProps = t.strictInterface({
    image = t.table,
    size = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.union(t.UDim2, t.table)),
    rotationRate = t.optional(t.number),
})
v1.defaultProps = {rotationRate = 360}

function v1.init(a1) -- Line: 25; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(0)
    a1.angle = v1
    a1.updateAngle = v2
end

function v1.didMount(a1) -- Line: 29; upvalues: RunService (val)
    a1.heartbeatConnection = RunService.Heartbeat:Connect(function(a1_2) -- Line: 30; upvalues: a1 (val)
        local v1 = (a1.angle:getValue()) + a1.props.rotationRate * a1_2

        if v1 > 360 then
            v1 = v1 - 360
        elseif v1 < 0 then
            v1 = v1 + 360
        end

        a1.updateAngle(v1)
    end)
end

function v1.willUnmount(a1) -- Line: 41
    a1.heartbeatConnection:Disconnect()
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 45
    local ImageRectSize = a1.image.ImageRectSize
    local v1 = {}
    local size = a1.size or UDim2.fromOffset(ImageRectSize.X, ImageRectSize.Y)
    v1.size = size

    return v1
end

function v1.render(a1) -- Line: 52; upvalues: Roact (val), Label (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = a1.state.size,
            AnchorPoint = a1.props.anchorPoint,
            Position = a1.props.position,
        },
        {
            inner = Roact.createElement(
                Label,
                {
                    BackgroundTransparency = 1,
                    Size = a1.state.size,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Image = a1.props.image,
                    Rotation = a1.angle,
                }
            ),
        }
    )
end

return v1