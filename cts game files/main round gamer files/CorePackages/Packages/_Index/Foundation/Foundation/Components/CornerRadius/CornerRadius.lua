-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CornerRadius.CornerRadius
-- Decompile time: 3.78 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local mapBindable = require(Foundation.Utility.mapBindable)

require(Foundation.Components.Types)

local function toUDim(a1) -- Line: 16; upvalues: mapBindable (val)
    if a1 == nil then
        return nil
    end

    return mapBindable(
        a1,
        function(a1) -- Line: 20
            if typeof(a1) == "number" then
                return UDim.new(0, a1)
            end

            return a1
        end
    )
end

local function getCornerRadius(a1) -- Line: 28; upvalues: ReactIs (val), mapBindable (val)
    if ReactIs.isBinding(a1) then
        return {TopLeftRadius = a1, TopRightRadius = a1, BottomRightRadius = a1, BottomLeftRadius = a1}
    end

    if typeof(a1) == "number" then
        return {
            TopLeftRadius = UDim.new(0, a1),
            TopRightRadius = UDim.new(0, a1),
            BottomRightRadius = UDim.new(0, a1),
            BottomLeftRadius = UDim.new(0, a1),
        }
    end

    if typeof(a1) == "UDim" then
        return {TopLeftRadius = a1, TopRightRadius = a1, BottomRightRadius = a1, BottomLeftRadius = a1}
    end

    if typeof(a1) ~= "table" then
        return {}
    end

    local v1 = {}
    local topLeft = a1.topLeft
    v1.TopLeftRadius = if topLeft ~= nil then
        mapBindable(
            topLeft,
            function(a1) -- Line: 20
                if typeof(a1) == "number" then
                    return UDim.new(0, a1)
                end

                return a1
            end
        )
    else
        nil
    local topRight = a1.topRight
    v1.TopRightRadius = if topRight ~= nil then
        mapBindable(
            topRight,
            function(a1) -- Line: 20
                if typeof(a1) == "number" then
                    return UDim.new(0, a1)
                end

                return a1
            end
        )
    else
        nil
    local bottomRight = a1.bottomRight
    v1.BottomRightRadius = if bottomRight ~= nil then
        mapBindable(
            bottomRight,
            function(a1) -- Line: 20
                if typeof(a1) == "number" then
                    return UDim.new(0, a1)
                end

                return a1
            end
        )
    else
        nil
    local bottomLeft = a1.bottomLeft
    v1.BottomLeftRadius = if bottomLeft ~= nil then
        mapBindable(
            bottomLeft,
            function(a1) -- Line: 20
                if typeof(a1) == "number" then
                    return UDim.new(0, a1)
                end

                return a1
            end
        )
    else
        nil

    return v1
end

return React.memo(function(a1)
    -- Line: 73
    -- upvalues: getCornerRadius (val), React (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = getCornerRadius(a1.value)
    local createElement = React.createElement
    local v2 = {
        TopLeftRadius = v1.TopLeftRadius,
        TopRightRadius = v1.TopRightRadius,
        BottomRightRadius = v1.BottomRightRadius,
        BottomLeftRadius = v1.BottomLeftRadius,
    }
    v2[React.Tag] = (getTestIdTag(a1.testId))

    return createElement("UICorner", v2)
end)