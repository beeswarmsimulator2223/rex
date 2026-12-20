-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Animation.SlidingContainer
-- Decompile time: 3.41 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent.Parent.t)
local SlidingDirection = require(Parent_3.Enum.SlidingDirection)
local SpringAnimatedItem = require(Parent.Utility.SpringAnimatedItem)
local v1 = Roact.PureComponent:extend("SlidingContainer")
local u26 = {}
u26[SlidingDirection.Up] = (UDim2.new(0, 0, 1, 0))
u26[SlidingDirection.Down] = (UDim2.new(0, 0, -1, 0))
u26[SlidingDirection.Left] = (UDim2.new(1, 0, 0, 0))
u26[SlidingDirection.Right] = (UDim2.new(-1, 0, 0, 0))
local strictInterface = t.strictInterface
local v2 = {
    layoutOrder = t.optional(t.integer),
    onComplete = t.optional(t.callback),
    show = t.optional(t.boolean),
    slidingDirection = SlidingDirection.isEnumValue,
    springOptions = t.optional(t.table),
}
v2[Roact.Children] = (t.optional(t.table))
v1.validateProps = strictInterface(v2)
v1.defaultProps = {springOptions = {dampingRatio = 1, frequency = 4}}

function v1.render(a1) -- Line: 45; upvalues: Roact (val), SpringAnimatedItem (val), u26 (val)
    local show = a1.props.show
    local slidingDirection = a1.props.slidingDirection
    local createElement = Roact.createElement
    local AnimatedFrame = SpringAnimatedItem.AnimatedFrame
    local v1 = {springOptions = a1.props.springOptions}
    v1.animatedValues = {step = if not show then 1 else 0}

    function v1.mapValuesToProps(a1) -- Line: 54; upvalues: u26 (upval), slidingDirection (val)
        local v1 = u26[slidingDirection]
        return {
            Position = UDim2.new(v1.X.Scale * a1.step, 0, v1.Y.Scale * a1.step, 0),
        }
    end

    local v2 = {BackgroundTransparency = 1, LayoutOrder = a1.props.layoutOrder}
    local v3 = show and u26[slidingDirection] or UDim2.new(0, 0, 0, 0)
    v2.Position = v3
    v2.Size = UDim2.new(1, 0, 1, 0)
    v1.regularProps = v2
    v1.onComplete = a1.props.onComplete
    v1[Roact.Children] = a1.props[Roact.Children]

    return createElement(AnimatedFrame, v1)
end

return v1