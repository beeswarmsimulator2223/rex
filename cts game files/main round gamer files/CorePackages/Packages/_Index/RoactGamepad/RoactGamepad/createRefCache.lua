-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.createRefCache
-- Decompile time: 0.99 ms

local Parent_2 = script.Parent.Parent
local Roact = require(Parent_2.Roact)

return function() -- Line: 10; upvalues: Roact (val)
    local u0 = {}
    local v1 = {
        __index = function(a1, a2) -- Line: 14; upvalues: Roact (upval), u0 (val)
            local v1 = Roact.createRef()
            u0[a2] = v1

            return v1
        end,
        __tostring = function(a1) -- Line: 20
            local v1 = "{"

            for k, v in pairs(a1) do
                v1 = ("%s\n\t%s -> %s"):format(v1, tostring(k), (tostring(v)))
            end

            return v1 .. "\n}"
        end,
    }

    setmetatable(u0, v1)

    return u0
end