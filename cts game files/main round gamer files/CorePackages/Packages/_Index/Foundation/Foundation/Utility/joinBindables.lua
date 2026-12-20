-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.joinBindables
-- Decompile time: 1.34 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)

require(Foundation.Components.Types)

return function(a1, a2) -- Line: 9; upvalues: ReactIs (val), React (val); types: a1: table, a2: function
    local v1 = {}
    local u3 = {}
    local v2 = false

    for i, j in a1 do
        if not ReactIs.isBinding(j) then
            u3[i] = j
        else
            v1[i] = j
            v2 = true
        end
    end

    if not v2 then
        return a2(u3)
    end

    return (React.joinBindings(v1)):map(function(a1) -- Line: 30; upvalues: u3 (val), a2 (val)
        local v1 = table.clone(u3)

        for i, j in a1 do
            v1[i] = j
        end

        return a2(v1)
    end)
end