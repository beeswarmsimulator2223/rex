-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.GuidedPill.SduiSearchGuidedPillScope
-- Decompile time: 2.12 ms

local Parent = (script:FindFirstAncestor("SearchResults")).Parent
local getSduiClientPageScope = require(Parent.SduiCoreSystem).getSduiClientPageScope
local u10 = {SelectedPill = "selectedPill", Suggestions = "suggestions"}

local function isOptionId(a1) -- Line: 16
    local v1 = false

    if typeof(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

return {
    Fields = u10,
    clear = function(a1) -- Line: 40; upvalues: getSduiClientPageScope (val), u10 (val); types: a1: string
        local v1 = getSduiClientPageScope(a1)
        v1.set(u10.SelectedPill, nil)
        v1.set(u10.Suggestions, nil)
    end,
    getSelectedOptionForRequest = function(a1) -- Line: 22; upvalues: getSduiClientPageScope (val), u10 (val); types: a1: string
        local v1 = getSduiClientPageScope(a1).get(u10.SelectedPill)
        local v2 = false

        if typeof(v1) == "string" then
            v2 = v1 ~= ""
        end

        if v2 then
            return v1
        end

        return nil
    end,
    freezeSuggestions = function(a1, a2) -- Line: 28; upvalues: getSduiClientPageScope (val), u10 (val); types: a1: string, a2: table
        local v1 = getSduiClientPageScope(a1)

        if #a2 ~= 0 and v1.get(u10.Suggestions) == nil then
            v1.set(u10.Suggestions, a2)
        end
    end,
    getSuggestionsForRequest = function(a1) -- Line: 36; upvalues: getSduiClientPageScope (val), u10 (val); types: a1: string
        return getSduiClientPageScope(a1).get(u10.Suggestions)
    end,
}