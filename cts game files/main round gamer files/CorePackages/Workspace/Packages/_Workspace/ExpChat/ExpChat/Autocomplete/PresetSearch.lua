-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Autocomplete.PresetSearch
-- Decompile time: 14.97 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint

require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

local Constants = require(ExpChat.PresetChat.Constants)
local u19 = {Substring = 0, WordStart = 1}
local u20 = nil
local u21 = nil

local function flatten(a1)
    -- Line: 59
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val)
    -- types: a1: table
    local contents, text, v1, v2, v3, v4
    local v5 = {}
    local v6 = {}
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1, v8, v9 do
        v1 = nil
        v2 = nil

        for k, n in j.categories, v1, v2 do
            contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                n.messages
            else
                n.contents
            v3 = nil
            v4 = nil

            for m, i5 in contents, v3, v4 do
                if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or i5.kind ~= "Emoji" then
                    text = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                        i5.value
                    else
                        i5.text

                    if v7[text] == nil then
                        v7[text] = i5.presetId
                        table.insert(v5, text)
                        table.insert(v6, (string.lower(text)))
                    end
                end
            end
        end
    end

    return {values = v5, lowerValues = v6, presetIdByValue = v7}
end

local function getCatalog(a1) -- Line: 96; upvalues: Constants (val), u21 (ref), u20 (ref), flatten (val)
    if a1.getIsEnabled(false) then
        local v1 = a1.getAccessLevel(false)

        if v1 == Constants.AccessLevel.Enabled then
            v1 = a1.getCategoryGroups(false)

            if u21 == nil or u20 ~= v1 then
                u20 = v1
                u21 = flatten(v1)
            end

            return u21
        end
    end

    return nil
end

local function getRank(a1, a2) -- Line: 110; types: a1: string, a2: string
    local v1 = string.find(a1, a2, 1, true)

    if v1 == nil then
        return nil
    end

    if v1 == 1 then
        return 1
    end

    if string.match(string.sub(a1, v1 - 1, v1 - 1), "%w") == nil then
        return 2
    end

    return 3
end

local function getWordStartRank(a1, a2) -- Line: 131; types: a1: string, a2: string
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

return {
    MIN_QUERY_LENGTH = 2,
    SearchMode = u19,
    findMatchingPresets = function(a1, a2, a3)
        -- Line: 152
        -- upvalues: getCatalog (val), u19 (val), getWordStartRank (val), getRank (val)
        -- types: a2: string, a3: table?
        local v1
        local minQueryLength = if not a3 then
            2
        else
            if not a3.minQueryLength then 2 else a3.minQueryLength
        local v2 = utf8.len(a2) or #a2

        if v2 < minQueryLength then
            return {}
        end

        local v3 = a1.getPresetCooldownEndsAt(false)

        if v3 ~= nil and os.clock() < v3 then
            return {}
        end

        local v4 = getCatalog(a1)

        if v4 == nil then
            return {}
        end

        local v5 = string.lower(a2)
        local v6 = if not a3 then
            getRank
        else
            if a3.mode ~= u19.WordStart then getRank else getWordStartRank
        local v7 = {}

        for i, j in v4.lowerValues do
            v1 = v6(j, v5)

            if v1 ~= nil then
                table.insert(
                    v7,
                    {rank = v1, index = i}
                )
            end
        end

        table.sort(
            v7,
            function(a1, a2) -- Line: 189
                if a1.rank ~= a2.rank then
                    return a1.rank < a2.rank
                end

                return a1.index < a2.index
            end
        )

        local v8 = table.create(#v7)

        for k, n in v7 do
            table.insert(v8, v4.values[n.index])
        end

        return v8
    end,
    getPresetIdForValue = function(a1, a2) -- Line: 209; upvalues: getCatalog (val); types: a2: string
        local v1 = getCatalog(a1)

        if v1 == nil then
            return nil
        end

        return v1.presetIdByValue[a2]
    end,
}