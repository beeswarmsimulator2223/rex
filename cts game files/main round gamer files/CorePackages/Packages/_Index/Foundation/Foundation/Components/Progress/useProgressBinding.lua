-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Progress.useProgressBinding
-- Decompile time: 1.16 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.React)

local ReactIs = require(Parent.ReactIs)
require(Foundation.Components.Types)

return function(a1) -- Line: 10; upvalues: ReactIs (val)
    if ReactIs.isBinding(a1) then
        return (a1:map(function(a1) -- Line: 15; types: a1: number
            return (math.clamp(a1 / 100, 0, 1))
        end)), a1 == nil
    end

    return if a1 == nil then nil else math.clamp(a1 / 100, 0, 1), a1 == nil
end