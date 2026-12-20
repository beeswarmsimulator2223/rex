-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.flatMap
-- Decompile time: 1.41 ms

local flatMap
local join = require(script.Parent.join)

function flatMap(a1, a2) -- Line: 4; upvalues: join (val), flatMap (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = "expected a table for first argument, got " .. v3

    assert(v3 == "table", v4)

    local v5 = type(a2)
    local v6 = "expected a function for second argument, got " .. v5

    assert(v5 == "function", v6)

    local v7 = {}

    for k, v in pairs(a1) do
        if type(v) ~= "table" then
            v1, v2 = a2(v, k)
            v7[v2 or k] = v1
        else
            v7 = join(flatMap(v, a2), v7)
        end
    end

    return v7
end

return flatMap