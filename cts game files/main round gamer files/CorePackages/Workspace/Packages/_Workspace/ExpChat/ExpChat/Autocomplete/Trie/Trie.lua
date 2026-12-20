-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.Trie.Trie
-- Decompile time: 4.31 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Autocomplete = script:FindFirstAncestor("Autocomplete")
local List = require(Parent.llama).List
local TrieNode = require(Autocomplete.Trie.TrieNode)
local u19 = {}
u19.__index = u19

function u19.new() -- Line: 11; upvalues: u19 (val), TrieNode (val)
    local v1 = {}
    setmetatable(v1, u19)

    v1.root = TrieNode.new("")

    return v1
end

function u19.insert(a1, a2) -- Line: 18; upvalues: TrieNode (val); types: a1: table, a2: string
    local v1
    local root = a1.root
    local v2 = #a2

    for i = 1, v2 do
        v1 = string.sub(a2, i, i)

        if not root.children[v1] then
            root.children[v1] = (TrieNode.new(v1))
        end

        root = root.children[v1]
    end

    root.isEndOfWord = true
end

function u19.autocomplete(a1, a2) -- Line: 30; types: a1: table, a2: string
    local v1
    local v2 = {}
    local root = a1.root
    local v3 = #a2

    for i = 1, v3 do
        v1 = string.sub(a2, i, i)

        if not root.children[v1] then
            return v2
        else
            root = root.children[v1]
        end
    end

    return (a1:helper(root, v2, (string.sub(a2, 1, #a2 - 1))))
end

function u19:helper(a2, a3, a4) -- Line: 45; upvalues: List (val); types: self: table, a3: table, a4: string
    local v1

    if a2.isEndOfWord then
        a3 = List.push(a3, a4 .. a2.data)
    end

    for k, v in pairs(a2.children) do
        v1 = a4 .. a2.data
        a3 = self:helper(v, a3, v1)
    end

    return a3
end

return u19