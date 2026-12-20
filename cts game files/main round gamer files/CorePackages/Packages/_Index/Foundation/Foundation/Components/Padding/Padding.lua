-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Padding.Padding
-- Decompile time: 2.13 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)

require(Foundation.Components.Types)

local function getPadding(a1) -- Line: 14; upvalues: ReactIs (val)
    if ReactIs.isBinding(a1) then
        return {PaddingTop = a1, PaddingBottom = a1, PaddingLeft = a1, PaddingRight = a1}
    end

    if typeof(a1) == "table" then
        return {
            PaddingTop = a1.top,
            PaddingBottom = a1.bottom,
            PaddingLeft = a1.left,
            PaddingRight = a1.right,
        }
    end

    if typeof(a1) == "number" then
        return {
            PaddingTop = UDim.new(0, a1),
            PaddingBottom = UDim.new(0, a1),
            PaddingLeft = UDim.new(0, a1),
            PaddingRight = UDim.new(0, a1),
        }
    end

    if typeof(a1) == "Vector2" then
        return {
            PaddingTop = UDim.new(0, a1.Y),
            PaddingBottom = UDim.new(0, a1.Y),
            PaddingLeft = UDim.new(0, a1.X),
            PaddingRight = UDim.new(0, a1.X),
        }
    end

    if typeof(a1) == "UDim" then
        return {PaddingTop = a1, PaddingBottom = a1, PaddingLeft = a1, PaddingRight = a1}
    end

    if typeof(a1) == "UDim2" then
        return {
            PaddingTop = a1.Y,
            PaddingBottom = a1.Y,
            PaddingLeft = a1.X,
            PaddingRight = a1.X,
        }
    end

    return {}
end

return React.memo(function(a1)
    -- Line: 73
    -- upvalues: getPadding (val), React (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = getPadding(a1.value)
    local createElement = React.createElement
    local v2 = {
        PaddingTop = v1.PaddingTop,
        PaddingBottom = v1.PaddingBottom,
        PaddingLeft = v1.PaddingLeft,
        PaddingRight = v1.PaddingRight,
    }
    v2[React.Tag] = (getTestIdTag(a1.testId))

    return createElement("UIPadding", v2)
end)