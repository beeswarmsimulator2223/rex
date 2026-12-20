-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.port.LinkedHashMap
-- Decompile time: 2.70 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 27; upvalues: u0 (val)
    return (setmetatable(
        {_keys = {}, _present = {}, _values = {}},
        u0
    ))
end

function u0.newMap(a1) -- Line: 34; upvalues: u0 (val)
    local v1 = u0.new()

    for i, j in a1:entrySet() do
        v1:put(i, j)
    end

    return v1
end

local freeze = table.freeze
local v1 = {
    _keys = table.freeze({}),
    _present = table.freeze({}),
    _values = table.freeze({}),
}
local u17 = freeze((setmetatable(v1, u0)))

function u0.of() -- Line: 50; upvalues: u17 (val)
    return u17
end

function u0:put(a2, a3) -- Line: 55
    local v1 = self._values[a2]

    if self._present[a2] == nil then
        table.insert(self._keys, a2)

        self._present[a2] = true
    end

    self._values[a2] = a3

    return v1
end

function u0.remove(a1, a2) -- Line: 66
    if a1._present[a2] == nil then
        return nil
    end

    local v1 = a1._values[a2]
    table.remove(a1._keys, table.find(a1._keys, a2))

    a1._present[a2] = nil
    a1._values[a2] = nil

    return v1
end

function u0.get(a1, a2) -- Line: 77
    return a1._values[a2]
end

function u0.containsKey(a1, a2) -- Line: 81
    return a1._present[a2] ~= nil
end

function u0.size(a1) -- Line: 85
    return #a1._keys
end

function u0.isEmpty(a1) -- Line: 89
    return #a1._keys == 0
end

function u0:entrySet() -- Line: 95
    local _keys = self._keys
    local _values = self._values
    local u3 = 0

    return function() -- Line: 99; upvalues: u3 (ref), _keys (val), _values (val)
        u3 = u3 + 1
        local v1 = _keys[u3]

        if v1 == nil then
            return nil, nil
        end

        return v1, _values[v1]
    end
end

return u0