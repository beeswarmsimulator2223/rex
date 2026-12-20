-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollContentViewNativeComponent
-- Decompile time: 1.59 ms

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local React = require(Parent.React)
local Change = React.Change
local v1 = React.Component:extend("ScrollContentViewNativeComponent")

function v1.init(a1, a2) -- Line: 27
    a1.props = a2
end

function v1.render(a1) -- Line: 31; upvalues: Array (val), Object (val), Change (val), React (val)
    local style_2 = if not Array.isArray(a1.props.style) then
        a1.props.style
    else
        Array.reduce(
            a1.props.style,
            function(a1, a2) -- Line: 33; upvalues: Object (upval)
                return Object.assign(a1, a2)
            end,
            {}
        )
    local assign = Object.assign
    local v1 = {Name = "RCTScrollContentView"}
    v1[Change.AbsoluteSize] = a1.props.onLayout
    v1.BorderSizePixel = 0
    v1.Size = UDim2.new(1, 0, 1, 0)

    return React.createElement(
        "Frame",
        assign(
            v1,
            if not a1.props.AutomaticSize then
                nil
            else
                {AutomaticSize = a1.props.AutomaticSize},
            style_2
        ),
        a1.props.children
    )
end

return v1