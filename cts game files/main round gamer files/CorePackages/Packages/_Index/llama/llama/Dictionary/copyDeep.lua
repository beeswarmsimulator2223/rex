-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.copyDeep
-- Decompile time: 0.66 ms

local copyDeep

function copyDeep(a1) -- Line: 2; upvalues: copyDeep (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}

    for k, v in pairs(a1) do
        if type(v) ~= "table" then
            v3[k] = v
        else
            v3[k] = (copyDeep(v))
        end
    end

    return v3
end

return copyDeep