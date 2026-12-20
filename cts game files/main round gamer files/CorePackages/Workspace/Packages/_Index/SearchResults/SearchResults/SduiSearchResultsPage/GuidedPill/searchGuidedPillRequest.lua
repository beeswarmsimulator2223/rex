-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.GuidedPill.searchGuidedPillRequest
-- Decompile time: 7.17 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local Promise = require(Parent.Promise)
local getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope
local getSduiApiStore = require(Parent.SduiSharedUtilities).getSduiApiStore
local SduiSearchGuidedPillScope = require(script.Parent.SduiSearchGuidedPillScope)
local Fields = SduiSearchGuidedPillScope.Fields

local function isBusy(a1) -- Line: 46; upvalues: getSduiApiStore (val); types: a1: string
    return getSduiApiStore().isInFlight(a1)
end

local function nonEmptyString(a1) -- Line: 50; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    return nil
end

local function readBoundSuggestions(a1) -- Line: 54; types: a1: table?
    local displayName, id, v1, v2
    local v3 = {}

    if a1 == nil then
        return v3
    end

    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        id = j.id
        v1 = if id == nil then nil else if id == "" then nil else id
        displayName = j.displayName
        v2 = if displayName == nil then nil else if displayName == "" then nil else displayName

        if v1 ~= nil and string.match(v1, "^sug_%d+$") and v2 ~= nil then
            table.insert(
                v3,
                {id = v1, query = v2}
            )
        end
    end

    return v3
end

local function isKnownOption(a1, a2, a3)
    -- Line: 69
    -- upvalues: SduiSearchGuidedPillScope (val)
    -- types: a1: string, a2: string, a3: table
    if a2 == "orig" then
        return true
    end

    local v1 = SduiSearchGuidedPillScope.getSuggestionsForRequest(a1)

    for i, j in if v1 == nil then a3 else v1 do
        if j.id == a2 then
            return true
        end
    end

    return false
end

local function rollBack(a1, a2, a3)
    -- Line: 83
    -- upvalues: getSduiClientPageScope (val), Fields (val)
    -- types: a1: string, a2: string
    local v1 = getSduiClientPageScope(a1)

    if v1.get(Fields.SelectedPill) ~= a2 then
        return
    end

    v1.set(Fields.SelectedPill, a3)

    if a3 == nil then
        v1.set(Fields.Suggestions, nil)
    end
end

return {
    tapPill = function(a1)
        -- Line: 99
        -- upvalues: getSduiApiStore (val), readBoundSuggestions (val), getSduiClientPageScope (val)
        -- upvalues: SduiSearchGuidedPillScope (val), Fields (val), Promise (val)
        -- types: a1: table
        local u52, v1
        local configKey = a1.configKey
        local selectedOption = a1.selectedOption

        if getSduiApiStore().isInFlight(configKey) then
            return nil
        end

        local v2 = readBoundSuggestions(a1.suggestions)
        local v3 = getSduiClientPageScope(configKey)

        if selectedOption ~= "orig" then
            local v4 = SduiSearchGuidedPillScope.getSuggestionsForRequest(configKey)

            for i, j in if v4 == nil then v2 else v4 do
                if j.id == selectedOption then
                    if false then
                        if a1.onUnknownOption then
                            a1.onUnknownOption()
                        end

                        return nil
                    end

                    u52 = v3.get(Fields.SelectedPill)

                    if typeof(u52) == "string" and u52 == selectedOption then
                        return nil
                    end

                    SduiSearchGuidedPillScope.freezeSuggestions(configKey, v2)
                    v3.set(Fields.SelectedPill, selectedOption)

                    return (((getSduiApiStore()).refreshFromApi({configKey = configKey, loadTimer = a1.loadTimer})):andThen(function(a1)
                        -- Line: 124
                        -- upvalues: SduiSearchGuidedPillScope (upval), configKey (val), Promise (upval)
                        if a1 ~= nil then
                            return a1
                        end

                        SduiSearchGuidedPillScope.clear(configKey)

                        return Promise.reject("Guided pill refresh released")
                    end)):catch(function(a1)
                        -- Line: 132
                        -- upvalues: configKey (val), selectedOption (val), u52 (val), getSduiClientPageScope (upval)
                        -- upvalues: Fields (upval), Promise (upval)
                        local v1 = getSduiClientPageScope(configKey)

                        if v1.get(Fields.SelectedPill) == selectedOption then
                            v1.set(Fields.SelectedPill, u52)

                            if u52 == nil then
                                v1.set(Fields.Suggestions, nil)
                            end
                        end

                        return Promise.reject(a1)
                    end)
                end
            end

            v1 = false
        else
            v1 = true
        end

        if not v1 then
            if a1.onUnknownOption then
                a1.onUnknownOption()
            end

            return nil
        end

        u52 = v3.get(Fields.SelectedPill)

        if typeof(u52) == "string" and u52 == selectedOption then
            return nil
        end

        SduiSearchGuidedPillScope.freezeSuggestions(configKey, v2)
        v3.set(Fields.SelectedPill, selectedOption)

        return (((getSduiApiStore()).refreshFromApi({configKey = configKey, loadTimer = a1.loadTimer})):andThen(function(a1)
            -- Line: 124
            -- upvalues: SduiSearchGuidedPillScope (upval), configKey (val), Promise (upval)
            if a1 ~= nil then
                return a1
            end

            SduiSearchGuidedPillScope.clear(configKey)

            return Promise.reject("Guided pill refresh released")
        end)):catch(function(a1)
            -- Line: 132
            -- upvalues: configKey (val), selectedOption (val), u52 (val), getSduiClientPageScope (upval)
            -- upvalues: Fields (upval), Promise (upval)
            local v1 = getSduiClientPageScope(configKey)

            if v1.get(Fields.SelectedPill) == selectedOption then
                v1.set(Fields.SelectedPill, u52)

                if u52 == nil then
                    v1.set(Fields.Suggestions, nil)
                end
            end

            return Promise.reject(a1)
        end)
    end,
    refreshFeed = function(a1) -- Line: 139; upvalues: getSduiApiStore (val), SduiSearchGuidedPillScope (val); types: a1: table
        local configKey = a1.configKey

        if getSduiApiStore().isInFlight(configKey) then
            return nil
        end

        return (((getSduiApiStore()).refreshFromApi({configKey = a1.configKey, loadTimer = a1.loadTimer})):andThen(function(a1_2)
            -- Line: 145
            -- upvalues: SduiSearchGuidedPillScope (upval), a1 (val)
            if a1_2 == nil then
                SduiSearchGuidedPillScope.clear(a1.configKey)
            end

            return a1_2
        end)):catch(function() -- Line: 151
        end)
    end,
}