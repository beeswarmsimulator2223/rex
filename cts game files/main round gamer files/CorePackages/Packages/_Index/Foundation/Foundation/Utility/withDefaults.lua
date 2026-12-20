-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.withDefaults
-- Decompile time: 2.69 ms

local deepJoin
local Parent = script:FindFirstAncestor("Foundation").Parent
local Dash = require(Parent.Dash)
local ReactIs = require(Parent.ReactIs)

local function isTableNotBinding(a1) -- Line: 7; upvalues: ReactIs (val)
    local v1 = false

    if type(a1) == "table" then
        v1 = not ReactIs.isBinding(a1)
    end

    return v1
end

function deepJoin(a1, a2) -- Line: 11; upvalues: ReactIs (val), deepJoin (val)
    local v1, v2
    local v3 = table.clone(a1)
    local v4 = nil
    local v5 = nil

    for i, j in a2, v4, v5 do
        v1 = false

        if type(j) == "table" then
            v1 = not ReactIs.isBinding(j)
        end

        if not v1 then
            v3[i] = j
        else
            v2 = v3[i]
            v1 = false

            if type(v2) == "table" then
                v1 = not ReactIs.isBinding(v2)
            end

            if not v1 then
                v3[i] = j
            else
                v3[i] = (deepJoin(v3[i], j))
            end
        end
    end

    return v3
end

return function(a1, a2) -- Line: 23; upvalues: deepJoin (val), Dash (val)
    local v1 = {}

    if type(a1) == "table" and type(a2) == "table" then
        for i, j in a2 do
            v1[i] = a1[i]
        end
    end

    return (Dash.union(a1, (deepJoin(a2, v1))))
end