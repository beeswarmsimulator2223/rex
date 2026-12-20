-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.copyDeep
-- Decompile time: 0.93 ms

local copyDeep

function copyDeep(a1) -- Line: 2; upvalues: copyDeep (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = {}
    local v4 = #a1
    local v5 = a1

    for i = 1, v4 do
        if type(v5[i]) ~= "table" then
            v3[i] = v5[i]
        else
            v3[i] = (copyDeep(v5[i]))
        end
    end

    return v3
end

return copyDeep