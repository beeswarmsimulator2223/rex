-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.List.update
-- Decompile time: 0.96 ms

local copy = require(script.Parent.copy)

local function noUpdate(a1) -- Line: 4
    return a1
end

local function call(a1, ...) -- Line: 8
    if type(a1) == "function" then
        return a1(...)
    end
end

return function(a1, a2, a3, a4) -- Line: 14; upvalues: copy (val), noUpdate (val), call (val)
    local v1 = type(a1)
    local v2 = "expected a table for first argument, got " .. v1

    assert(v1 == "table", v2)

    local v3 = type(a2)
    v2 = false

    if v3 == "number" then
        v2 = a2 % 1 == 0
    end

    assert(v2, "expected an integer for second argument, got " .. v3)

    local v4 = copy(a1)
    local v5 = a3 or noUpdate

    if v4[a2] == nil then
        v2 = call(a4, false, a2)
    else
        call(a4, true, v5(v4[a2], a2), a2)
    end

    v4[a2] = v2

    return v4
end