-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.RenderableInlineElement
-- Decompile time: 2.67 ms

local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local InlineElementType = require(Parent.Utils.InlineElementType)
local join = Dash.join
local u18 = {}
u18.__index = u18
u18.__type = InlineElementType

function u18.new(a1, a2, a3) -- Line: 46; upvalues: u18 (val), Dash (val)
    local v1 = setmetatable(
        {},
        u18
    )
    v1.props = a2
    v1.mapProps = a3 or Dash.identity
    v1.Element = a1

    return v1
end

function u18.getWidth(a1) -- Line: 54
    return a1.props.Size.Width.Offset
end

function u18.split(a1) -- Line: 58; upvalues: u18 (val), join (val)
    return u18.new(a1.Element, join(a1.props))
end

function u18.render(a1, a2, a3)
    -- Line: 62
    -- upvalues: React (val), Dash (val)
    -- types: a1: table, a2: string, a3: number
    return React.createElement(
        a1.Element,
        a1.mapProps(
            Dash.assign(
                a1.props,
                {id = a2, key = tostring(a3), LayoutOrder = a3}
            )
        )
    )
end

return u18