-- Script path: game:GetService("CorePackages").Packages._Index.GenericPagination.GenericPagination.LinkedList
-- Decompile time: 1.41 ms

local u0 = {}
u0.__index = u0

function u0.createNode(a1) -- Line: 4; upvalues: u0 (val)
    local v1 = {value = a1}
    setmetatable(v1, u0)

    return v1
end

function u0.CreateNext(a1, a2) -- Line: 17; upvalues: u0 (val)
    local v1 = {previous = a1, next = a1.next, value = a2 or {}}

    if a1.next then
        a1.next.previous = v1
    end

    setmetatable(v1, u0)

    a1.next = v1

    return v1
end

function u0.CreatePrevious(a1, a2) -- Line: 34; upvalues: u0 (val)
    local v1 = {previous = a1.previous, next = a1, value = a2 or {}}

    if a1.previous then
        a1.previous.next = v1
    end

    setmetatable(v1, u0)

    a1.previous = v1

    return v1
end

return u0