-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.AspectRatio.AspectRatio
-- Decompile time: 1.87 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local getTestIdTag = require(Foundation.Utility.getTestIdTag)

require(Foundation.Components.Types)

local function getAspectRatio(a1) -- Line: 14; upvalues: ReactIs (val)
    if not ReactIs.isBinding(a1) and typeof(a1) ~= "number" then
        return {
            AspectRatio = a1.AspectRatio,
            AspectType = a1.AspectType,
            DominantAxis = a1.DominantAxis,
        }
    end

    return {AspectRatio = a1}
end

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: getAspectRatio (val), React (val), getTestIdTag (val)
    -- types: a1: table
    local v1 = getAspectRatio(a1.value)
    local createElement = React.createElement
    local v2 = {
        AspectRatio = v1.AspectRatio,
        AspectType = v1.AspectType,
        DominantAxis = v1.DominantAxis,
    }
    v2[React.Tag] = (getTestIdTag(a1.testId))

    return createElement("UIAspectRatioConstraint", v2)
end)