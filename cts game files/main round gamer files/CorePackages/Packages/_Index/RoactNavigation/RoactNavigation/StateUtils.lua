-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.StateUtils
-- Decompile time: 5.82 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local u8 = {}

function u8.get(a1, a2) -- Line: 31
    for i, j in a1.routes do
        if j.key == a2 then
            return j
        end
    end

    return nil
end

function u8.indexOf(a1, a2) -- Line: 42
    for i, j in a1.routes do
        if j.key == a2 then
            return i
        end
    end

    return nil
end

function u8.has(a1, a2) -- Line: 54
    for i, j in a1.routes do
        if j.key == a2 then
            return true
        end
    end

    return false
end

function u8.push(a1, a2) -- Line: 65; upvalues: u8 (val), Array (val), Object (val)
    local v1 = ("should not push route with duplicated key %s"):format(a2.key)
    assert(u8.indexOf(a1, a2.key) == nil, v1)

    local v2 = Array.concat(
        a1.routes,
        {a2}
    )

    return Object.assign(
        table.clone(a1),
        {index = #v2, routes = v2}
    )
end

function u8.pop(a1) -- Line: 80; upvalues: Object (val)
    if a1.index <= 1 then
        return a1
    end

    local v1 = table.clone(a1.routes)
    table.remove(v1, #v1)

    return Object.assign(
        table.clone(a1),
        {index = #v1, routes = v1}
    )
end

function u8.jumpToIndex(a1, a2) -- Line: 95; upvalues: Object (val)
    if a2 == a1.index then
        return a1
    end

    assert(a1.routes[a2] ~= nil, (("invalid index %d to jump to"):format(a2)))

    return Object.assign(
        table.clone(a1),
        {index = a2}
    )
end

function u8.jumpTo(a1, a2) -- Line: 108; upvalues: u8 (val)
    local v1 = u8.indexOf(a1, a2)
    local v2 = ("attempt to jump to unknown key \"%s\""):format(a2)

    assert(v1 ~= nil, v2)

    return u8.jumpToIndex(a1, v1)
end

function u8.back(a1) -- Line: 116; upvalues: u8 (val)
    local v1 = a1.index - 1

    if not a1.routes[v1] then
        return a1
    end

    return u8.jumpToIndex(a1, v1)
end

function u8.forward(a1) -- Line: 126; upvalues: u8 (val)
    local v1 = a1.index + 1

    if not a1.routes[v1] then
        return a1
    end

    return u8.jumpToIndex(a1, v1)
end

function u8.replaceAndPrune(a1, a2, a3) -- Line: 137; upvalues: u8 (val), Object (val)
    local v1 = u8.indexOf(a1, a2)
    local v2 = u8.replaceAtIndex(a1, v1, a3)

    return Object.assign(
        table.clone(v2),
        {routes = {(unpack(v2.routes, 1, v1))}}
    )
end

function u8.replaceAt(a1, a2, a3, a4) -- Line: 149; upvalues: u8 (val)
    local v1 = u8.indexOf(a1, a2)
    local index = if not a4 then v1 else a1.index
    local v2 = u8.replaceAtIndex(a1, v1, a3)
    v2.index = index

    return v2
end

function u8.replaceAtIndex(a1, a2, a3) -- Line: 159; upvalues: Object (val)
    assert(a1.routes[a2] ~= nil, (("invalid index %d for replacing route %s"):format(a2, a3.key)))

    if a1.routes[a2] == a3 and a2 == a1.index then
        return a1
    end

    local v1 = table.clone(a1.routes)
    v1[a2] = a3

    return Object.assign(
        table.clone(a1),
        {index = a2, routes = v1}
    )
end

function u8.reset(a1, a2, a3) -- Line: 178; upvalues: Object (val)
    local v1 = false

    if type(a2) == "table" then
        v1 = #a2 > 0
    end

    assert(v1, "invalid routes to replace")

    local v2 = if a3 then a3 else #a2
    v1 = #a1.routes

    if v1 == #a2 and a1.index == v2 then
        v1 = true
        local v3 = #a2

        for i = 1, v3 do
            if a1.routes[i] ~= a2[i] then
                v1 = false
                break
            end
        end

        if v1 then
            return a1
        end
    end

    assert(a2[v2] ~= nil, (("invalid index %d to reset"):format(v2)))

    return Object.assign(
        table.clone(a1),
        {index = v2, routes = a2}
    )
end

return u8