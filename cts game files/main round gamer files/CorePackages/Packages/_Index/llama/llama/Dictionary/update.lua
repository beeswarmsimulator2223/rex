-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.update
-- Decompile time: 1.23 ms

local copy = require(script.Parent.copy)

local function noUpdate(a1, a2) -- Line: 4
    return a1, a2
end

local function call(a1, ...) -- Line: 8
    if type(a1) == "function" then
        return a1(...)
    end
end

return function(a1, a2, a3, a4) -- Line: 14; upvalues: copy (val), noUpdate (val), call (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = "expected a table for first argument, got " .. v3

    assert(v3 == "table", v4)
    assert(a2 ~= nil, "expected second argument to be anything but nil, got nil")

    local v5 = copy(a1)
    local v6 = a3 or noUpdate

    if v5[a2] == nil then
        v6, v2 = call(a4, false, a2)
        v1 = v6
        v4 = v2
    else
        v6, v2 = v6(v5[a2], a2)
        call(a4, true, v6, v2 or a2)
    end

    v5[v4 or a2] = v1

    return v5
end