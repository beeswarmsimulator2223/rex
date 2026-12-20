-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.useBindable
-- Decompile time: 1.08 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)

require(Foundation.Components.Types)

return function(a1) -- Line: 10; upvalues: React (val), ReactIs (val)
    local v1, v2 = React.useBinding(nil)

    if ReactIs.isBinding(a1) then
        return a1
    end

    v2(a1)

    return v1
end