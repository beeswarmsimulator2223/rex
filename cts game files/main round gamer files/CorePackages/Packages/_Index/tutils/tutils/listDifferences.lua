-- Script path: game:GetService("CorePackages").Packages._Index.tutils.tutils.listDifferences
-- Decompile time: 2.03 ms

local tableDifference = require(script.Parent.tableDifference)

local function membershipTable(a1) -- Line: 8
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[a1[i]] = true
    end

    return v1
end

local function listOfKeys(a1) -- Line: 20
    local v1 = {}

    for k, v in pairs(a1) do
        table.insert(v1, k)
    end

    return v1
end

return function(a1, a2) -- Line: 33; upvalues: tableDifference (val)
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[a1[i]] = true
    end

    v2 = {}
    local v3 = #a2

    for j = 1, v3 do
        v2[a2[j]] = true
    end

    local v4 = {}

    for k, v in pairs((tableDifference(v1, v2))) do
        table.insert(v4, k)
    end

    return v4
end