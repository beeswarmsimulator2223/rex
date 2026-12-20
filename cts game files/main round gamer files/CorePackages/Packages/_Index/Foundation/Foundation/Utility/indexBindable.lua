-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.indexBindable
-- Decompile time: 0.93 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.React)

local ReactIs = require(Parent.ReactIs)
require(Foundation.Components.Types)

return function(a1, a2) -- Line: 10; upvalues: ReactIs (val); types: a2: string
    if ReactIs.isBinding(a1) then
        return a1:map(function(a1) -- Line: 13; upvalues: a2 (val)
            return a1[a2]
        end)
    end

    return a1[a2]
end