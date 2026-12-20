-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getBindableValue
-- Decompile time: 0.77 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.React)

local ReactIs = require(Parent.ReactIs)
require(Foundation.Components.Types)

return function(a1) -- Line: 10; upvalues: ReactIs (val)
    if ReactIs.isBinding(a1) then
        return a1:getValue()
    end

    return a1
end