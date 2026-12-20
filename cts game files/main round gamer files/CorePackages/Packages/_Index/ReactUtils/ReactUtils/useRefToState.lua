-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useRefToState
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 31; upvalues: React (val)
    local v1 = React.useRef(a1)
    v1.current = a1

    return v1
end