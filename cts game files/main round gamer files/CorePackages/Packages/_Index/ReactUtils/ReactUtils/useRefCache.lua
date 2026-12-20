-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useRefCache
-- Decompile time: 1.97 ms

local Parent = (script:FindFirstAncestor("ReactUtils")).Parent
local React = require(Parent.React)

return function() -- Line: 7; upvalues: React (val)
    local v1 = React.useRef(nil)

    if v1.current == nil then
        local u5 = {}
        local v2 = {
            __index = function(a1, a2) -- Line: 14; upvalues: React (upval), u5 (val)
                local v1 = React.createRef()
                u5[a2] = v1

                return v1
            end,
            __tostring = function(a1) -- Line: 19
                local v1 = "{"

                for k, v in pairs(a1) do
                    v1 = ("%s\n\t%s -> %s"):format(v1, tostring(k), (tostring(v)))
                end

                return v1 .. "\n}"
            end,
        }

        setmetatable(u5, v2)

        v1.current = u5
    end

    return v1.current
end