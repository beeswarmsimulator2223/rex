-- Script path: game:GetService("ReplicatedStorage").LightningBolt.PartCache.Table
-- Decompile time: 3.93 ms

local new = Random.new
local u1 = {}

for k, v in pairs(table) do
    u1[k] = v
end

function u1.contains(a1, a2) -- Line: 10; upvalues: u1 (val); types: a1: table
    return u1.indexOf(a1, a2) ~= nil
end

function u1.indexOf(a1, a2) -- Line: 14; upvalues: u1 (val); types: a1: table
    local v1 = table.find(a1, a2)

    if v1 then
        return v1
    end

    return u1.keyOf(a1, a2)
end

function u1.keyOf(a1, a2) -- Line: 21; types: a1: table
    for k, v in pairs(a1) do
        if v == a2 then
            return k
        end
    end

    return nil
end

function u1.skip(a1, a2) -- Line: 30; types: a1: table, a2: number
    return table.move(a1, a2 + 1, #a1, 1, (table.create(#a1 - a2)))
end

function u1.take(a1, a2) -- Line: 34; types: a1: table, a2: number
    return table.move(a1, 1, a2, 1, (table.create(a2)))
end

function u1.range(a1, a2, a3) -- Line: 38; types: a1: table, a2: number, a3: number
    return table.move(a1, a2, a3, 1, (table.create(a3 - a2 + 1)))
end

function u1.skipAndTake(a1, a2, a3) -- Line: 42; types: a1: table, a2: number, a3: number
    return table.move(a1, a2 + 1, a2 + a3, 1, (table.create(a3)))
end

function u1.random(a1) -- Line: 46; upvalues: new (val); types: a1: table
    return a1[math.floor(((new()):NextNumber(1, #a1)))]
end

function u1.join(a1, a2) -- Line: 50; types: a1: table, a2: table
    return table.move(a2, 1, #a2, #a1 + 1, (table.create(#a1 + #a2)))
end

function u1.removeObject(a1, a2) -- Line: 56; upvalues: u1 (val); types: a1: table
    local v1 = u1.indexOf(a1, a2)

    if v1 then
        table.remove(a1, v1)
    end
end

function u1.expand(a1, a2) -- Line: 63; types: a1: table, a2: number
    if a2 < 0 then
        error("Cannot expand a table by a negative amount of objects.")
    end

    local v1 = table.create(#a1 + a2)
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = a1[i]
    end

    return v1
end

return u1