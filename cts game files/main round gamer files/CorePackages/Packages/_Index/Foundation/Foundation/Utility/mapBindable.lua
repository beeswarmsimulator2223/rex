-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.mapBindable
-- Decompile time: 0.82 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.React)

local ReactIs = require(Parent.ReactIs)
require(Foundation.Components.Types)

return function(a1, a2) -- Line: 10; upvalues: ReactIs (val); types: a2: function
    if ReactIs.isBinding(a1) then
        return a1:map(a2)
    end

    return a2(a1)
end