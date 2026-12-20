-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.Trie.TrieNode
-- Decompile time: 0.65 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val); types: a1: string
    local v1 = {}
    setmetatable(v1, u0)

    v1.children = {}
    v1.isEndOfWord = false
    v1.data = a1

    return v1
end

return u0