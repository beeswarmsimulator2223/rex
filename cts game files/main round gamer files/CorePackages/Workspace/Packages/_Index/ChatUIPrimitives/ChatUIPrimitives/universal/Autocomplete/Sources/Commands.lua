-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.Sources.Commands
-- Decompile time: 4.84 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)

require(script.Parent.Parent.AutocompleteTypes)

local utf8Range = require(script.Parent.Parent.utf8Range)

local function isWordBoundary(a1) -- Line: 27; types: a1: string
    local v1 = true

    if a1 ~= " " then
        v1 = a1 == "\n"
    end

    return v1
end

local function matchCommandTrigger(a1, a2) -- Line: 32; upvalues: utf8Range (val); types: a1: string, a2: number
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

        if v4 == 1 and utf8Range.charAt(a1, 1) == "/" then
            local v5 = utf8Range.slice(a1, 1, a2 - 1)

            if v5 ~= nil and v5 ~= "" then
                return {replaceStart = 1, query = v5, replaceFinish = a2 - 1}
            end

            return nil
        end

        return nil
    end

    return nil
end

local function buildSortedAliases(a1, a2) -- Line: 66; types: a1: table
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        for k, n in j(a2) do
            if n.autocompleteVisible ~= false then
                for m, i5 in n.aliases do
                    v1 = string.lower(i5)

                    if not v2[v1] then
                        v2[v1] = true
                        table.insert(v3, v1)
                    end
                end
            end
        end
    end

    table.sort(v3)

    return v3
end

local function searchSortedAliases(a1, a2) -- Line: 87; types: a1: table, a2: string
    local v1, v2
    local v3 = string.lower(a2)
    local v4 = #v3
    local v5 = 1
    local v6 = #a1 + 1
    local v7 = a1

    while v5 < v6 do
        v2 = (v5 + v6) // 2

        if not (v7[v2] < v3) then
            v6 = v2
        else
            v5 = v2 + 1
        end
    end

    v2 = {}
    local v8 = #v7

    for i = v5, v8 do
        v1 = v7[i]

        if string.sub(v1, 1, v4) ~= v3 then
            break
        end

        table.insert(v2, v1)
    end

    return v2
end

local function selectCommand(a1) -- Line: 112; types: a1: string
    return {kind = "insert", text = a1}
end

local function renderCommandEntry(a1, a2)
    -- Line: 119
    -- upvalues: React (val), Foundation (val)
    -- types: a1: string, a2: boolean
    return React.createElement(
        Foundation.View,
        {tag = "row align-y-center size-full"},
        {
            alias = React.createElement(
                Foundation.Text,
                {tag = "auto-xy text-body-medium content-emphasis", LayoutOrder = 1, Text = a1}
            ),
        }
    )
end

return function(a1)
    -- Line: 131
    -- upvalues: searchSortedAliases (val), Signals (val), buildSortedAliases (val), matchCommandTrigger (val)
    -- upvalues: selectCommand (val), renderCommandEntry (val)
    -- types: a1: table
    local v1 = false

    if type(a1.id) == "string" then
        v1 = a1.id ~= ""
    end

    assert(v1, "AutocompleteSources.commands requires an id")
    assert(type(a1.getCommandSets) == "table", "AutocompleteSources.commands requires getCommandSets")

    local getCommandSets = a1.getCommandSets
    local u24 = {}

    return {
        id = a1.id,
        matchTrigger = matchCommandTrigger,
        search = function(a1) -- Line: 138; upvalues: searchSortedAliases (upval), u24 (ref); types: a1: string
            return (searchSortedAliases(u24, a1))
        end,
        select = selectCommand,
        renderEntry = renderCommandEntry,
        maxResults = a1.maxResults,
        subscribe = function(a1)
            -- Line: 144
            -- upvalues: Signals (upval), u24 (ref), buildSortedAliases (upval), getCommandSets (val)
            -- types: a1: function
            local u1 = false
            local u2 = false
            local u6 = Signals.createEffect(function(a1_2)
                -- Line: 147
                -- upvalues: u24 (upval), buildSortedAliases (upval), getCommandSets (upval), u1 (ref), u2 (ref)
                -- upvalues: a1 (val)
                u24 = buildSortedAliases(getCommandSets, a1_2)

                if not u1 and u2 then
                    a1()
                    return
                end

                u2 = true
            end)

            return function() -- Line: 155; upvalues: u1 (ref), u6 (val)
                u1 = true
                u6()
            end
        end,
    }
end