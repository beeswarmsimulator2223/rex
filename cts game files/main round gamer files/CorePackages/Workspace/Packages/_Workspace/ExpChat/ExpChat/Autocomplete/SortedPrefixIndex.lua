-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.SortedPrefixIndex
-- Decompile time: 3.18 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 12; upvalues: u0 (val)
    return (setmetatable(
        {isSorted = false, keys = {}},
        u0
    ))
end

function u0.insert(a1, a2) -- Line: 19; types: a1: table, a2: string
    table.insert(a1.keys, a2)

    a1.isSorted = false
end

function u0.setKeys(a1, a2) -- Line: 24; types: a1: table, a2: table
    a1.keys = a2
    a1.isSorted = false
end

function u0:finalize() -- Line: 29
    if self.isSorted then
        return
    end

    table.sort(self.keys)

    local v1 = 0
    local v2 = nil

    for i, j in self.keys do
        if j ~= v2 then
            v1 = v1 + 1
            self.keys[v1] = j
            v2 = j
        end
    end

    local v3 = v1 + 1
    local v4 = #self.keys

    for k = v3, v4 do
        self.keys[k] = nil
    end

    self.isSorted = true
end

local function findFirstAtOrAfter(a1, a2) -- Line: 50; types: a1: table, a2: string
    local v1
    local v2 = 1
    local v3 = #a1 + 1
    local v4, v5 = a1, a2

    while v2 < v3 do
        v1 = math.floor((v2 + v3) / 2)

        if not (v4[v1] < v5) then
            v3 = v1
        else
            v2 = v1 + 1
        end
    end

    return v2
end

function u0.autocomplete(a1, a2) -- Line: 64; upvalues: findFirstAtOrAfter (val); types: a1: table, a2: string
    local v1
    a1:finalize()

    local v2 = {}
    local v3 = findFirstAtOrAfter(a1.keys, a2)
    local v4 = #a1.keys

    for i = v3, v4 do
        v1 = a1.keys[i]

        if string.sub(v1, 1, #a2) ~= a2 then
            break
        end

        table.insert(v2, v1)
    end

    return v2
end

return u0