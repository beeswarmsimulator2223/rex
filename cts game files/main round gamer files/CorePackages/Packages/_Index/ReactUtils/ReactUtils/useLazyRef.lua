-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useLazyRef
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 21; upvalues: React (val); types: a1: function
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = a1()
    end

    assert(v1.current ~= nil, "Ref must be defined after initialization function is called")

    return v1
end