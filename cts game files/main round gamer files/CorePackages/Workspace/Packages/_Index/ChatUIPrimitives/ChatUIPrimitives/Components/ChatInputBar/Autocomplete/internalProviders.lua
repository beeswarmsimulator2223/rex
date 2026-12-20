-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Autocomplete.internalProviders
-- Decompile time: 9.87 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Cryo = require(Parent.Cryo)
local EmojiList = require(Parent.EmojiList)
local Trie = require(script.Parent.Trie)

local function buildEmojiArray() -- Line: 43; upvalues: Cryo (val), EmojiList (val)
    local v1 = {}

    for i, j in Cryo.Dictionary.keys(EmojiList) do
        table.insert(v1, ":" .. j)
    end

    table.sort(v1)

    return v1
end

local u26 = nil

local function searchSortedArray(a1, a2, a3) -- Line: 178; types: a1: table, a2: string, a3: function?
    local v1, v2
    local v3 = a2:lower()
    local v4 = #v3
    local v5 = 1
    local v6 = #a1 + 1
    local v7, v8 = a1, a3

    while v5 < v6 do
        v2 = (v5 + v6) // 2

        if not (v7[v2] < v3) then
            v6 = v2
        else
            v5 = v2 + 1
        end
    end

    v2 = {}
    local v9 = #v7

    for i = v5, v9 do
        v1 = v7[i]

        if string.sub(v1, 1, v4) ~= v3 then
            break
        end

        table.insert(v2, v1)
    end

    if v8 then
        table.sort(v2, v8)
    end

    return v2
end

local function compareEmojiPopularity(a1, a2) -- Line: 212; upvalues: EmojiList (val); types: a1: string, a2: string
    local popularity = EmojiList[string.sub(a1, 2)].popularity
    local popularity_2 = EmojiList[string.sub(a2, 2)].popularity

    if popularity == popularity_2 then
        return a1 < a2
    end

    return popularity < popularity_2
end

return {
    buildTrie = function(a1, a2) -- Line: 26; upvalues: Trie (val), Cryo (val), EmojiList (val); types: a1: table?, a2: boolean?
        local v1 = Trie.new()

        if a1 then
            for i, j in a1 do
                v1:insert((j:lower()))
            end
        end

        if a2 then
            for k, n in Cryo.Dictionary.keys(EmojiList) do
                v1:insert(":" .. n)
            end
        end

        return v1
    end,
    buildEmojiArray = buildEmojiArray,
    buildCommandTrie = function(a1) -- Line: 52; upvalues: Trie (val); types: a1: table
        local v1 = Trie.new()

        for i, j in a1 do
            v1:insert((j:lower()))
        end

        return v1
    end,
    getEmojiStructure = function() -- Line: 64; upvalues: u26 (ref), buildEmojiArray (val)
        if not u26 then
            u26 = buildEmojiArray()
        end

        return u26
    end,
    matchTrigger = function(a1, a2) -- Line: 81; types: a1: string, a2: number
        local v1

        if a2 < 2 then
            return nil
        end

        local v2 = 1

        for i = a2 - 1, 1, -1 do
            v1 = string.sub(a1, i, i)

            if v1 ~= " " and v1 ~= "\n" then
                continue
            end

            v2 = i + 1
            break
        end

        local v3 = string.sub(a1, v2, v2)

        if v3 == "/" then
            if v2 ~= 1 then
                return nil
            end

            return {
                query = string.sub(a1, v2, a2 - 1),
                replaceStart = v2,
                replaceFinish = a2 - 1,
            }
        end

        if v3 == ":" then
            if a2 - v2 < 3 then
                return nil
            end

            return {
                query = string.sub(a1, v2, a2 - 1),
                replaceStart = v2,
                replaceFinish = a2 - 1,
            }
        end

        local v4 = nil

        for j = a2 - 1, v2, -1 do
            if string.sub(a1, j, j) == ":" then
                v4 = j
                break
            end
        end

        if v4 and not (a2 - v4 < 3) then
            v2 = v4
            return {
                query = string.sub(a1, v2, a2 - 1),
                replaceStart = v2,
                replaceFinish = a2 - 1,
            }
        end

        return nil
    end,
    matchColonCompletion = function(a1, a2) -- Line: 129; upvalues: EmojiList (val); types: a1: string, a2: number
        local v1, v2

        if a2 - 1 < 3 then
            return nil
        end

        if string.sub(a1, a2 - 1, a2 - 1) ~= ":" then
            return nil
        end

        v1, _, v2 = string.find(string.sub(a1, 1, a2 - 1), ":([^:%s]+):$")

        if not v2 then
            return nil
        end

        local v3 = EmojiList[string.lower(v2)]

        if v3 then
            return {replacement = v3.base, replaceStart = v1, replaceFinish = a2 - 1}
        end

        return nil
    end,
    search = function(a1, a2) -- Line: 155; upvalues: EmojiList (val); types: a2: string
        local v1 = a1:autocomplete((a2:lower()))
        table.sort(
            v1,
            function(a1, a2) -- Line: 157; upvalues: EmojiList (upval); types: a1: string, a2: string
                local v1 = string.sub(a1, 1, 1) == ":"
                local v2 = string.sub(a2, 1, 1) == ":"

                if v1 and v2 then
                    local popularity = EmojiList[string.sub(a1, 2)].popularity
                    local popularity_2 = EmojiList[string.sub(a2, 2)].popularity

                    if popularity == popularity_2 then
                        return a1 < a2
                    end

                    return popularity < popularity_2
                end

                return a1 < a2
            end
        )

        return v1
    end,
    searchSortedArray = searchSortedArray,
    searchStructures = function(a1, a2)
        -- Line: 229
        -- upvalues: searchSortedArray (val), compareEmojiPopularity (val), EmojiList (val)
        -- types: a1: table, a2: string
        if string.sub(a2, 1, 1) == ":" then
            if not a1.emoji then
                return {}
            end

            return (searchSortedArray(a1.emoji, a2, compareEmojiPopularity))
        end

        if not a1.command then
            return {}
        end

        local v1 = a1.command:autocomplete((a2:lower()))
        table.sort(
            v1,
            function(a1, a2) -- Line: 157; upvalues: EmojiList (upval); types: a1: string, a2: string
                local v1 = string.sub(a1, 1, 1) == ":"
                local v2 = string.sub(a2, 1, 1) == ":"

                if v1 and v2 then
                    local popularity = EmojiList[string.sub(a1, 2)].popularity
                    local popularity_2 = EmojiList[string.sub(a2, 2)].popularity

                    if popularity == popularity_2 then
                        return a1 < a2
                    end

                    return popularity < popularity_2
                end

                return a1 < a2
            end
        )

        return v1
    end,
    formatReplacement = function(a1) -- Line: 243; upvalues: EmojiList (val); types: a1: string
        if string.sub(a1, 1, 1) == ":" then
            return EmojiList[string.sub(a1, 2)].base
        end

        return a1
    end,
    renderEntry = function(a1, a2)
        -- Line: 250
        -- upvalues: EmojiList (val), React (val), Foundation (val)
        -- types: a1: string, a2: boolean
        if string.sub(a1, 1, 1) ~= ":" then
            return React.createElement(
                Foundation.Text,
                {
                    tag = "text-body-medium text-align-x-left content-emphasis",
                    Text = a1,
                    Size = UDim2.fromScale(1, 1),
                }
            )
        end

        local v1 = string.sub(a1, 2)
        local v2 = EmojiList[v1]

        return React.createElement(
            Foundation.View,
            {tag = "row align-y-center gap-large", Size = UDim2.fromScale(1, 1)},
            {
                glyph = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy text-body-medium content-emphasis",
                        LayoutOrder = 1,
                        Text = if not v2 then "" else v2.base,
                    }
                ),
                name = React.createElement(
                    Foundation.Text,
                    {tag = "auto-xy text-body-medium content-emphasis", LayoutOrder = 2, Text = v1}
                ),
            }
        )
    end,
}