-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.DefinitionMap
-- Decompile time: 1.95 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Escaping = require(CommonMark.internal.util.Escaping)
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 30; upvalues: u10 (val); types: a1: string
    return (setmetatable(
        {_type = a1, _keys = {}, _definitions = {}},
        u10
    ))
end

local function putIfAbsentNormalized(a1, a2, a3) -- Line: 35; types: a2: string
    local v1 = a1._definitions[a2]

    if v1 ~= nil then
        return v1
    end

    table.insert(a1._keys, a2)

    a1._definitions[a2] = a3

    return nil
end

function u10.getType(a1) -- Line: 45
    return a1._type
end

function u10.addAll(a1, a2) -- Line: 49
    local v1

    for i, v in ipairs(a2._keys) do
        v1 = a2._definitions[v]

        if a1._definitions[v] == nil then
            table.insert(a1._keys, v)

            a1._definitions[v] = v1
        end
    end
end

function u10.putIfAbsent(a1, a2, a3) -- Line: 56; upvalues: Escaping (val); types: a2: string
    local v1 = Escaping.normalizeLabelContent(a2)
    local v2 = a1._definitions[v1]

    if v2 ~= nil then
        return v2
    end

    table.insert(a1._keys, v1)

    a1._definitions[v1] = a3

    return nil
end

function u10.get(a1, a2) -- Line: 63; upvalues: Escaping (val); types: a2: string
    return a1._definitions[(Escaping.normalizeLabelContent(a2))]
end

function u10.keySet(a1) -- Line: 71
    return table.clone(a1._keys)
end

function u10.values(a1) -- Line: 75
    local v1 = table.create(#a1._keys)

    for i, v in ipairs(a1._keys) do
        v1[i] = a1._definitions[v]
    end

    return v1
end

return u10