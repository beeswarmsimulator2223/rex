-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Autocomplete.Sources.PresetsExpressions
-- Decompile time: 8.10 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)

require(script.Parent.Parent.AutocompleteTypes)
require(ChatUIPrimitives.UniversalMessage.Types)
require(ChatUIPrimitives.createExpressionCatalogResource)

local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)
local getPresetIconRichText = require(ChatUIPrimitives.universal.ContentKinds.Preset.getPresetIconRichText)
local messageDraftFromExpressionContent = require(ChatUIPrimitives.universal.messageDraftFromExpressionContent)

local function resolveMinQueryLength(a1) -- Line: 50; types: a1: table?
    local minQueryLength = if a1 == nil then nil else a1.minQueryLength

    if type(minQueryLength) == "number" and minQueryLength > 0 then
        return minQueryLength
    end

    return 2
end

local function getWordStartRank(a1, a2) -- Line: 60; types: a1: string, a2: string
    local v1 = string.find(a1, a2, 1, true)

    while v1 ~= nil do
        if v1 == 1 then
            return 1
        end

        if string.match(string.sub(a1, v1 - 1, v1 - 1), "%w") == nil then
            return 2
        end

        v1 = string.find(a1, a2, v1 + 1, true)
    end

    return nil
end

local function presetText(a1) -- Line: 74
    local content = a1.content

    if content.kind ~= "preset" then
        return nil
    end

    return content.text
end

local function buildIndex(a1) -- Line: 83
    if a1 ~= nil and a1.status == "enabled" then
        local content, text, v1, v2, v3, v4
        local v5 = {}
        local v6 = {}
        local v7 = 0
        local v8 = nil
        local v9 = nil

        for i, j in a1.categoryGroups, v8, v9 do
            v1 = nil
            v2 = nil

            for k, n in j.categories, v1, v2 do
                v3 = nil
                v4 = nil

                for m, i5 in n.items, v3, v4 do
                    v7 = v7 + 1
                    content = i5.content
                    text = if content.kind == "preset" then content.text else nil

                    if text ~= nil and text ~= "" and v5[text] ~= true then
                        v5[text] = true
                        table.insert(
                            v6,
                            {
                                expressionItem = i5,
                                catalogIndex = v7,
                                lowerText = string.lower(text),
                            }
                        )
                    end
                end
            end
        end

        return v6
    end

    return {}
end

local function presetDisplayText(a1) -- Line: 110; types: a1: table
    local text
    local content = a1.expressionItem.content

    if (if content.kind == "preset" then content.text else nil) == nil then
        return ""
    end

    return text
end

local function selectPreset(a1) -- Line: 118; upvalues: messageDraftFromExpressionContent (val); types: a1: table
    local v1 = messageDraftFromExpressionContent(a1.expressionItem.content)

    if v1 == nil then
        return nil
    end

    return {kind = "sendDraft", draft = v1}
end

local function PresetAutocompleteEntry(a1)
    -- Line: 135
    -- upvalues: Foundation (val), getPresetIconRichText (val), React (val), escapeRichText (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {tag = "row align-y-center size-full"},
        {
            label = React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-body-medium content-emphasis",
                    RichText = true,
                    LayoutOrder = 1,
                    Text = ("%* %*"):format(escapeRichText(a1.text), (getPresetIconRichText(Foundation.Hooks.useTokens().Typography.BodyMedium.FontSize))),
                }
            ),
        }
    )
end

local function renderPresetEntry(a1, a2)
    -- Line: 150
    -- upvalues: React (val), PresetAutocompleteEntry (val)
    -- types: a1: table, a2: boolean
    local createElement = React.createElement
    local v1 = {}
    local content = a1.expressionItem.content
    local text = if content.kind == "preset" then content.text else nil
    v1.text = if text ~= nil then text else ""

    return createElement(PresetAutocompleteEntry, v1)
end

return function(a1)
    -- Line: 156
    -- upvalues: buildIndex (val), getWordStartRank (val), Signals (val), selectPreset (val), renderPresetEntry (val)
    -- types: a1: table
    local minQueryLength
    local v1 = false

    if type(a1.id) == "string" then
        v1 = a1.id ~= ""
    end

    assert(v1, "AutocompleteSources.presetChat requires an id")
    assert(type(a1.catalogResource) == "table", "AutocompleteSources.presetChat requires a catalogResource")
    assert(type(a1.getIsAvailable) == "function", "AutocompleteSources.presetChat requires getIsAvailable")

    local catalogResource = a1.catalogResource
    local getIsAvailable = a1.getIsAvailable
    local searchVariant = a1.searchVariant
    local u44 = if type(if searchVariant == nil then nil else searchVariant.minQueryLength)
        ~= "number" then
        2
    else
        if not (minQueryLength > 0) then 2 else minQueryLength
    local u45 = false
    local u46 = false
    local u47 = nil
    local u48 = {}

    local function updateIndex(a1) -- Line: 170; upvalues: u46 (ref), u47 (ref), u48 (ref), buildIndex (upval)
        if u46 and u47 == a1 then
            return
        end

        u46 = true
        u47 = a1
        u48 = buildIndex(a1)
    end

    return {
        id = a1.id,
        matchTrigger = function(a1, a2) -- Line: 179; upvalues: u44 (val); types: a1: string, a2: number
            local v1 = utf8.len(a1)

            if v1 ~= nil and a2 == v1 + 1 and not (v1 < u44) then
                return {replaceStart = 1, query = a1, replaceFinish = v1}
            end

            return nil
        end,
        search = function(a1) -- Line: 191; upvalues: u45 (ref), u48 (ref), getWordStartRank (upval); types: a1: string
            local v1

            if not u45 then
                return {}
            end

            local v2 = string.lower(a1)
            local v3 = {}

            for i, j in u48 do
                v1 = getWordStartRank(j.lowerText, v2)

                if v1 ~= nil then
                    table.insert(
                        v3,
                        {rank = v1, entry = j}
                    )
                end
            end

            table.sort(
                v3,
                function(a1, a2) -- Line: 209
                    if a1.rank ~= a2.rank then
                        return a1.rank < a2.rank
                    end

                    return a1.entry.catalogIndex < a2.entry.catalogIndex
                end
            )

            local v4 = table.create(#v3)

            for k, n in v3 do
                table.insert(
                    v4,
                    {
                        expressionItem = n.entry.expressionItem,
                        catalogIndex = n.entry.catalogIndex,
                    }
                )
            end

            return v4
        end,
        select = selectPreset,
        renderEntry = renderPresetEntry,
        maxResults = a1.maxResults,
        subscribe = function(a1)
            -- Line: 228
            -- upvalues: catalogResource (val), Signals (upval), u45 (ref), getIsAvailable (val), u46 (ref), u47 (ref)
            -- upvalues: u48 (ref), buildIndex (upval)
            -- types: a1: function
            catalogResource.acquire()

            local u4 = false
            local u5 = false
            local u9 = Signals.createEffect(function(a1_2)
                -- Line: 232
                -- upvalues: u45 (upval), getIsAvailable (upval), catalogResource (upval), u46 (upval), u47 (upval)
                -- upvalues: u48 (upval), buildIndex (upval), u4 (ref), u5 (ref), a1 (val)
                u45 = getIsAvailable(a1_2) == true
                local v1 = catalogResource.getCatalog(a1_2)

                if not u46 or u47 ~= v1 then
                    u46 = true
                    u47 = v1
                    u48 = buildIndex(v1)
                end

                if not u4 and u5 then
                    a1()
                    return
                end

                u5 = true
            end)

            return function() -- Line: 241; upvalues: u4 (ref), u9 (val), catalogResource (upval)
                u4 = true
                u9()
                catalogResource.release()
            end
        end,
    }
end