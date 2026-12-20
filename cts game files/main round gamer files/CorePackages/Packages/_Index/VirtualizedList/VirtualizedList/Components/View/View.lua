-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.View.View
-- Decompile time: 1.87 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local React = require(Parent.React)
local Change = React.Change
local v1 = React.Component:extend("View")

function v1.init(a1, a2) -- Line: 46; upvalues: React (val); types: a1: table, a2: table
    a1.props = a2
    local nativeRef = a1.props.nativeRef or React.createRef()
    a1._nativeRef = nativeRef
end

function v1.render(a1) -- Line: 51; upvalues: Array (val), Object (val), Change (val), React (val)
    local style_2 = if not Array.isArray(a1.props.style) then
        a1.props.style
    else
        Array.reduce(
            a1.props.style,
            function(a1, a2) -- Line: 53; upvalues: Object (upval)
                return Object.assign(a1, a2)
            end,
            {}
        )
    local v1 = Object.assign(table.clone(a1.props), style_2)
    local v2 = {
        ref = a1._nativeRef,
        BackgroundColor3 = v1.BackgroundColor3,
        Name = v1.Name or "View",
    }
    local Size = v1.Size or UDim2.new(1, 0, 0, 0)
    v2.Size = Size
    local AutomaticSize = v1.AutomaticSize or Enum.AutomaticSize.Y
    v2.AutomaticSize = AutomaticSize
    v2.ZIndex = v1.ZIndex or nil
    v2.LayoutOrder = v1.LayoutOrder or nil
    v2.BorderSizePixel = v1.BorderSizePixel or 0
    v2.BackgroundTransparency = v1.BackgroundTransparency or 1
    v2.SelectionGroup = v1.SelectionGroup
    v2.SelectionBehaviorLeft = v1.SelectionBehaviorLeft
    v2.SelectionBehaviorRight = v1.SelectionBehaviorRight
    v2.SelectionBehaviorUp = v1.SelectionBehaviorUp
    v2.SelectionBehaviorDown = v1.SelectionBehaviorDown
    v2[Change.AbsoluteSize] = v1.onLayout
    a1.nativeProps = v2

    return React.createElement("Frame", a1.nativeProps, a1.props.children)
end

return v1