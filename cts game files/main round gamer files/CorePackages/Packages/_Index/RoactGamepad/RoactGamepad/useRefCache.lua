-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.useRefCache
-- Decompile time: 0.54 ms

local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local createRefCache = require(script.Parent.createRefCache)

return function() -- Line: 18; upvalues: React (val), createRefCache (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        v1.current = createRefCache()
    end

    return v1.current
end