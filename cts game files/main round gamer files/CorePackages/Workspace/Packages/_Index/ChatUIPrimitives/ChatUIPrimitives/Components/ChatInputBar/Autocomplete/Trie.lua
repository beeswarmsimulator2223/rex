-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Autocomplete.Trie
-- Decompile time: 2.46 ms

local u0 = {}
u0.__index = u0

function u0.new(a1) -- Line: 4; upvalues: u0 (val); types: a1: string
    local v1 = setmetatable(
        {},
        u0
    )
    v1.children = {}
    v1.isEndOfWord = false
    v1.data = a1

    return v1
end

local u2 = {}
u2.__index = u2

function u2.new() -- Line: 15; upvalues: u2 (val), u0 (val)
    local v1 = setmetatable(
        {},
        u2
    )
    v1.root = u0.new("")

    return v1
end

function u2.insert(a1, a2) -- Line: 21; upvalues: u0 (val); types: a1: table, a2: string
    local v1
    local root = a1.root
    local v2 = #a2

    for i = 1, v2 do
        v1 = string.sub(a2, i, i)

        if not root.children[v1] then
            root.children[v1] = (u0.new(v1))
        end

        root = root.children[v1]
    end

    root.isEndOfWord = true
end

function u2.autocomplete(a1, a2) -- Line: 33; types: a1: table, a2: string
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

    a1:_collect(root, v2, (string.sub(a2, 1, #a2 - 1)))

    return v2
end

function u2:_collect(a2, a3, a4) -- Line: 48; types: self: table, a3: table, a4: string
    local v1

    if a2.isEndOfWord then
        table.insert(a3, a4 .. a2.data)
    end

    for k, v in pairs(a2.children) do
        v1 = a4 .. a2.data
        self:_collect(v, a3, v1)
    end
end

return u2