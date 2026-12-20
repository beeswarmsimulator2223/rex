-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.wry.trie.trie
-- Decompile time: 3.06 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
require(Parent_4.LuauPolyfill)

local v1 = {}

local function defaultMakeData() -- Line: 24
    return {}
end

local u10 = {}
u10.__index = u10

function u10.new(a1, a2) -- Line: 67; upvalues: defaultMakeData (val), u10 (val); types: a1: boolean?, a2: function?
    local v1 = a1
    local v2 = a2

    if v1 == nil then
        v1 = true
    end

    if v2 == nil then
        v2 = defaultMakeData
    end

    local v3 = setmetatable(
        {},
        u10
    )
    v3.weakness = v1
    v3.makeData = v2

    return v3
end

function u10.lookup(a1, ...) -- Line: 88
    return a1:lookupArray({...})
end

function u10:lookupArray(a2) -- Line: 97
    local v1 = self

    for i, j in a2 do
        v1 = v1:getChildTrie(j)
    end

    if not v1.data then
        v1.data = self.makeData(table.clone(a2))
    end

    return v1.data
end

function u10:getChildTrie(a2) -- Line: 114; upvalues: u10 (val)
    local weak

    if not self.weakness then
        if self.strong == nil then
            self.strong = {}
        end

        weak = self.strong
    else
        if self.weak == nil then
            self.weak = setmetatable(
                {},
                {__mode = "k"}
            )
        end

        weak = self.weak
    end

    local v1 = weak[a2]

    if not v1 then
        weak[a2] = (u10.new(self.weakness, self.makeData))
    end

    return v1
end

v1.Trie = u10

return v1