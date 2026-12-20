-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.Sources.Emoji
-- Decompile time: 6.34 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local EmojiList = require(Parent.EmojiList)

require(script.Parent.Parent.AutocompleteTypes)

local internalProviders = require(ChatUIPrimitives.Components.ChatInputBar.Autocomplete.internalProviders)
local utf8Range = require(script.Parent.Parent.utf8Range)

local function isWordBoundary(a1) -- Line: 22; types: a1: string
    local v1 = true

    if a1 ~= " " then
        v1 = a1 == "\n"
    end

    return v1
end

local function matchEmojiTrigger(a1, a2) -- Line: 28; upvalues: utf8Range (val); types: a1: string, a2: number
    local v1 = utf8.len(a1)

    if v1 ~= nil and not (a2 < 2) and not (v1 + 1 < a2) then
        local v2, v3
        local v4 = 1

        for i = a2 - 1, 1, -1 do
            v2 = utf8Range.charAt(a1, i)

            if v2 == nil then
                return nil
            end

            v3 = true

            if v2 ~= " " then
                v3 = v2 == "\n"
            end

            if v3 then
                v4 = i + 1
                break
            end
        end

        local function matchFrom(a1_2)
            -- Line: 46
            -- upvalues: a2 (val), utf8Range (upval), a1 (val)
            -- types: a1_2: number
            if a2 - a1_2 < 3 then
                return nil
            end

            local v1 = utf8Range.slice(a1, a1_2, a2 - 1)

            if v1 == nil then
                return nil
            end

            return {query = v1, replaceStart = a1_2, replaceFinish = a2 - 1}
        end

        local v5 = utf8Range.charAt(a1, v4)

        if v5 == nil then
            return nil
        end

        if v5 == ":" then
            if a2 - v4 < 3 then
                return nil
            end

            v3 = utf8Range.slice(a1, v4, a2 - 1)

            if v3 == nil then
                return nil
            end

            return {query = v3, replaceStart = v4, replaceFinish = a2 - 1}
        end

        local v6 = nil

        for j = a2 - 1, v4, -1 do
            if utf8Range.charAt(a1, j) == ":" then
                v6 = j
                break
            end
        end

        if v6 == nil or a2 - v6 < 3 then
            return nil
        end

        local v7 = utf8Range.slice(a1, v6, a2 - 1)

        if v7 == nil then
            return nil
        end

        return {query = v7, replaceStart = v6, replaceFinish = a2 - 1}
    end

    return nil
end

local function matchEmojiCompletion(a1, a2)
    -- Line: 82
    -- upvalues: utf8Range (val), EmojiList (val)
    -- types: a1: string, a2: number
    local v1 = utf8.len(a1)

    if v1 ~= nil and not (a2 - 1 < 3) and not (v1 < a2 - 1) then
        local v2, v3

        if utf8Range.charAt(a1, a2 - 1) ~= ":" then
            return nil
        end

        local v4 = utf8Range.slice(a1, 1, a2 - 1)

        if v4 == nil then
            return nil
        end

        v2, _, v3 = string.find(v4, ":([^:%s]+):$")

        if v3 ~= nil and v2 ~= nil then
            local v5 = EmojiList[string.lower(v3)]

            if v5 == nil then
                return nil
            end

            local v6 = utf8.len((string.sub(v4, 1, v2 - 1)))

            if v6 == nil then
                return nil
            end

            return {replacement = v5.base, replaceStart = v6 + 1, replaceFinish = a2 - 1}
        end

        return nil
    end

    return nil
end

local function compareEmojiPopularity(a1, a2) -- Line: 115; upvalues: EmojiList (val); types: a1: string, a2: string
    local popularity = EmojiList[string.sub(a1, 2)].popularity
    local popularity_2 = EmojiList[string.sub(a2, 2)].popularity

    if popularity == popularity_2 then
        return a1 < a2
    end

    return popularity < popularity_2
end

local function searchEmojis(a1)
    -- Line: 124
    -- upvalues: internalProviders (val), compareEmojiPopularity (val)
    -- types: a1: string
    return internalProviders.searchSortedArray(internalProviders.getEmojiStructure(), a1, compareEmojiPopularity)
end

local function selectEmoji(a1) -- Line: 128; upvalues: EmojiList (val); types: a1: string
    local v1 = EmojiList[string.sub(a1, 2)]
    return {kind = "insert", text = if v1 ~= nil then v1.base else a1}
end

local function renderEmojiEntry(a1, a2)
    -- Line: 136
    -- upvalues: EmojiList (val), React (val), Foundation (val)
    -- types: a1: string, a2: boolean
    local v1 = string.sub(a1, 2)
    local v2 = EmojiList[v1]

    return React.createElement(
        Foundation.View,
        {tag = "row align-y-center gap-large size-full"},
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
end

return function(a1)
    -- Line: 159
    -- upvalues: matchEmojiTrigger (val), searchEmojis (val), selectEmoji (val), renderEmojiEntry (val)
    -- upvalues: matchEmojiCompletion (val)
    -- types: a1: table
    local v1 = false

    if type(a1.id) == "string" then
        v1 = a1.id ~= ""
    end

    assert(v1, "AutocompleteSources.emoji requires an id")

    return {
        id = a1.id,
        matchTrigger = matchEmojiTrigger,
        search = searchEmojis,
        select = selectEmoji,
        renderEntry = renderEmojiEntry,
        matchCompletion = matchEmojiCompletion,
    }
end