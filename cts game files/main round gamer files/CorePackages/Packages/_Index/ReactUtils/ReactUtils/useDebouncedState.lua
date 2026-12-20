-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useDebouncedState
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)
local useDebounce = require(script.Parent.useDebounce)

return function(a1, a2) -- Line: 9; upvalues: React (val), useDebounce (val); types: a2: number?
    local v1, v2 = React.useState(a1)
    return useDebounce(v1, a2), v2
end