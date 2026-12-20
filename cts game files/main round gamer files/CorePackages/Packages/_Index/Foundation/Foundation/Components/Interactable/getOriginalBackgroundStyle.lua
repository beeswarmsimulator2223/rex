-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Interactable.getOriginalBackgroundStyle
-- Decompile time: 1.25 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)

require(Foundation.Components.Types)

return function(a1, a2) -- Line: 11; upvalues: ReactIs (val), React (val)
    if ReactIs.isBinding(a1) and ReactIs.isBinding(a2) then
        return React.joinBindings({Color3 = a1, Transparency = a2})
    end

    if ReactIs.isBinding(a1) then
        return a1:map(function(a1) -- Line: 21; upvalues: a2 (val)
            return {Color3 = a1, Transparency = a2}
        end)
    end

    if ReactIs.isBinding(a2) then
        return a2:map(function(a1_2) -- Line: 25; upvalues: a1 (val)
            return {Color3 = a1, Transparency = a1_2}
        end)
    end

    return {Color3 = a1, Transparency = a2}
end