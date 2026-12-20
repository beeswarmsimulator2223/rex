-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.ContextStack
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val); types: a1: table
    local children = a1.children

    for i = #a1.providers, 1, -1 do
        children = React.cloneElement(a1.providers[i], nil, children)
    end

    return children
end