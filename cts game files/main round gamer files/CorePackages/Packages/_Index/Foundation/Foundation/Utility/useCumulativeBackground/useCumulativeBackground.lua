-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useCumulativeBackground.useCumulativeBackground
-- Decompile time: 0.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local useBindable = require(Foundation.Utility.useBindable)

return function(a1, a2) -- Line: 11; upvalues: useBindable (val), React (val)
    return React.joinBindings({useBindable(a1), (useBindable(a2))}):map(function(a1) -- Line: 18
        return {
            Transparency = 0,
            Color3 = a1[2].Color3:Lerp(a1[1].Color3, a1[2].Transparency),
        }
    end)
end