-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.DataStructures.ArraySet
-- Decompile time: 5.39 ms

local u0 = {}

function u0.__index(a1, a2) -- Line: 55; upvalues: u0 (val)
    if type(a2) == "number" then
        return a1:at(a2)
    end

    return u0[a2]
end

function u0.__len(a1) -- Line: 63
    return a1:size()
end

function u0.__newindex(a1, a2, a3) -- Line: 67
    a1._indexToValue[a2] = a3
end

function u0.__iter(a1) -- Line: 71
    local u1 = 0
    return function() -- Line: 73; upvalues: u1 (ref), a1 (val)
        u1 = u1 + 1

        if u1 <= a1._size then
            return a1._indexToValue[u1]
        end

        return nil
    end
end

function u0:add(a2) -- Line: 83
    if self._valueToIndex[a2] then
        return false
    end

    local v1 = self._size + 1
    self._valueToIndex[a2] = v1
    self._indexToValue[v1] = a2
    self._size = v1

    return true
end

function u0.prependAll(a1, a2) -- Line: 101; types: a1: table, a2: table
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in a2 do
        if not a1._valueToIndex[j] and not v3[j] then
            v3[j] = true
            table.insert(v2, j)
        end
    end

    if #v2 == 0 then
        return false
    end

    local v4 = #v2

    for k = a1._size, 1, -1 do
        v1 = a1._indexToValue[k]
        a1._indexToValue[k + v4] = v1
        a1._valueToIndex[v1] = k + v4
    end

    for n, m in v2 do
        a1._indexToValue[n] = m
        a1._valueToIndex[m] = n
    end

    a1._size = a1._size + v4

    return true
end

function u0.remove(a1, a2) -- Line: 136
    local v1

    if not a1._valueToIndex[a2] then
        return false
    end

    local v2 = a1._valueToIndex[a2]
    a1._valueToIndex[a2] = nil
    local v3 = v2 + 1
    local _size = a1._size

    for i = v3, _size do
        v1 = a1._indexToValue[i]
        a1._indexToValue[i - 1] = v1
        a1._valueToIndex[v1] = i - 1
    end

    a1._indexToValue[a1._size] = nil
    a1._size = a1._size - 1

    return true
end

function u0.has(a1, a2) -- Line: 159
    return a1._valueToIndex[a2] ~= nil
end

function u0.clear(a1) -- Line: 163
    a1._valueToIndex = {}
    a1._indexToValue = {}
    a1._size = 0
end

function u0:size() -- Line: 169
    return self._size
end

function u0:at(a2) -- Line: 174; types: self: table, a2: number
    if not (a2 < 1) and not (self._size < a2) then
        return self._indexToValue[a2]
    end

    return nil
end

function u0.indexOf(a1, a2) -- Line: 183
    return a1._valueToIndex[a2]
end

function u0.toArray(a1) -- Line: 188
    return table.clone(a1._indexToValue)
end

function u0.values(a1) -- Line: 194
    return a1._indexToValue
end

function u0.clone(a1) -- Line: 199; upvalues: u0 (val)
    return u0.new(a1._indexToValue)
end

function u0.new(a1) -- Line: 203; upvalues: u0 (val); types: a1: table?
    local v1 = setmetatable(
        {_size = 0, _valueToIndex = {}, _indexToValue = {}},
        u0
    )

    if a1 then
        for i, j in a1 do
            v1:add(j)
        end
    end

    return v1
end

return u0