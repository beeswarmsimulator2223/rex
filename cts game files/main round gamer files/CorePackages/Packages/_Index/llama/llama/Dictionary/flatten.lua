-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.flatten
-- Decompile time: 0.87 ms

local flatten
local join = require(script.Parent.join)

function flatten(a1) -- Line: 4; upvalues: join (val), flatten (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}

    for k, v in pairs(a1) do
        if type(v) ~= "table" then
            v3[k] = v
        else
            v3 = join(flatten(v), v3)
        end
    end

    return v3
end

return flatten