-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.OrderedMap
-- Decompile time: 5.86 ms

local u0 = {}
u0.__index = u0

function u0.new(a1, a2, ...) -- Line: 51; upvalues: u0 (val)
    local v1 = {keys = {}, values = {}, getId = a1, sortPredicate = a2}
    setmetatable(v1, u0)
    u0._InsertInPlace(v1, ...)

    return v1
end

function u0:Get(a2) -- Line: 69
    return self.values[a2]
end

function u0.GetByIndex(a1, a2) -- Line: 76
    local v1 = a1.keys[a2]

    if v1 == nil then
        return nil
    end

    return a1.values[v1]
end

function u0.GetIds(a1) -- Line: 89
    return a1.keys
end

function u0:Length() -- Line: 96
    return #self.keys
end

function u0.Delete(a1, ...) -- Line: 109; upvalues: u0 (val)
    local v1
    local v2 = u0.new(a1.getId, a1.sortPredicate)
    local v3 = select("#", ...)

    for k, v in pairs(a1.values) do
        v2.values[k] = v
    end

    for i = 1, v3 do
        v1 = select(i, ...)
        v2.values[v1] = nil
    end

    for i2, j in ipairs(a1.keys) do
        if v2.values[j] ~= nil then
            v2.keys[#v2.keys + 1] = j
        end
    end

    return v2
end

function u0.Insert(a1, ...) -- Line: 143; upvalues: u0 (val)
    local v1 = a1:_Copy()
    u0._InsertInPlace(v1, ...)

    return v1
end

function u0.First(a1) -- Line: 154
    if a1.keys[1] then
        return a1:Get(a1.keys[1])
    end

    return nil
end

function u0.Last(a1) -- Line: 164
    local v1 = #a1.keys

    if a1.keys[v1] then
        return a1:Get(a1.keys[v1])
    end

    return nil
end

function u0:CreateIterator() -- Line: 181
    local u1 = 0
    local u3 = #self.keys

    return function() -- Line: 186; upvalues: u1 (ref), u3 (val), self (val)
        u1 = u1 + 1

        if not (u1 <= u3) then
            return nil, nil, nil
        end

        local v1 = self.keys[u1]

        return v1, self.values[v1], u1
    end
end

function u0.CreateReverseIterator(a1) -- Line: 206
    local u3 = #a1.keys + 1
    return function() -- Line: 210; upvalues: u3 (ref), a1 (val)
        u3 = u3 - 1

        if not (u3 > 0) then
            return nil, nil, nil
        end

        local v1 = a1.keys[u3]

        return v1, a1.values[v1], u3
    end
end

function u0.Map(a1, a2) -- Line: 233; upvalues: u0 (val)
    local v1 = u0.new(a1.getId, a1.sortPredicate)

    for i, j in a1:CreateIterator() do
        v1:_InsertInPlaceUnsorted((a2(j, i)))
    end

    v1:_Sort()

    return v1
end

function u0.Merge(a1, ...) -- Line: 260
    local v1
    local v2 = nil

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if 0 < (v1:Length()) then
            if not v2 then
                v2 = a1:_Copy()
            end

            for j, k in v1:CreateIterator() do
                v2:_InsertInPlaceUnsorted(k)
            end
        end
    end

    if not v2 then
        return a1
    end

    v2:_Sort()

    return v2
end

function u0:_Copy() -- Line: 289; upvalues: u0 (val)
    local v1 = u0.new(self.getId, self.sortPredicate)

    for i, v in ipairs(self.keys) do
        v1.keys[i] = v
    end

    for k, i2 in pairs(self.values) do
        v1.values[k] = i2
    end

    return v1
end

function u0:_InsertInPlaceUnsorted(...) -- Line: 309
    local v1, v2
    local v3 = self

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)
        v2 = v3.getId(v1)

        if not v3.values[v2] then
            table.insert(v3.keys, v2)
        end

        v3.values[v2] = v1
    end
end

function u0:_Sort() -- Line: 328
    table.sort(
        self.keys,
        function(a1, a2) -- Line: 329; upvalues: self (val)
            return self.sortPredicate(self.values[a1], self.values[a2])
        end
    )
end

function u0._InsertInPlace(a1, ...) -- Line: 342
    a1:_InsertInPlaceUnsorted(...)
    a1:_Sort()
end

return u0