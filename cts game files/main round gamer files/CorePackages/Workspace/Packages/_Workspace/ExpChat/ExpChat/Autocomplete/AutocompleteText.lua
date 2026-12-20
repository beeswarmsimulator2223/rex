-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.AutocompleteText
-- Decompile time: 1.06 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Autocomplete = script:FindFirstAncestor("Autocomplete")
local FFlagExpChatAutocompleteSortedIndex = require(ExpChat.Flags.FFlagExpChatAutocompleteSortedIndex)
local SortedPrefixIndex = require(Autocomplete.SortedPrefixIndex)
local Trie = require(Autocomplete.Trie.Trie)
local u21 = {}
u21.__index = u21

function u21.new(a1)
    -- Line: 15
    -- upvalues: u21 (val), FFlagExpChatAutocompleteSortedIndex (val), SortedPrefixIndex (val), Trie (val)
    -- types: a1: function
    local v1 = {}
    setmetatable(v1, u21)

    local v2 = if not FFlagExpChatAutocompleteSortedIndex then
        Trie.new()
    else
        SortedPrefixIndex.new()
    v1.trie = v2
    v1.trie = a1(v1)

    if FFlagExpChatAutocompleteSortedIndex then
        v1.trie:finalize()
    end

    return v1
end

function u21.getResults(a1, a2, a3) -- Line: 29; types: a1: table, a2: string, a3: function?
    local v1 = a1.trie:autocomplete(a2)

    if a3 then
        return a3(v1)
    end

    return v1
end

return u21