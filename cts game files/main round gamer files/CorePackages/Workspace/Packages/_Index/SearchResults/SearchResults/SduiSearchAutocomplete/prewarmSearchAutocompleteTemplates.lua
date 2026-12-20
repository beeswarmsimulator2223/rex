-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.prewarmSearchAutocompleteTemplates
-- Decompile time: 2.35 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local Promise = require(Parent.Promise)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiErrors = SduiCoreSystem.SduiErrors
local u23 = false

local function hasAutocompleteTemplates()
    -- Line: 15
    -- upvalues: SduiSharedUtilities (val), SearchAutocompleteSurface (val)
    local v1 = SduiSharedUtilities.getSduiTemplateStore()
    local v2 = v1.getCachedRobloxComponentToTemplateId(SearchAutocompleteSurface)
    local SearchAutocompleteList = v2.SearchAutocompleteList
    local SearchAutocompleteSuggestion = v2.SearchAutocompleteSuggestion
    local v3 = false

    if SearchAutocompleteList ~= nil then
        v3 = false

        if SearchAutocompleteSuggestion ~= nil then
            v3 = false

            if v1.getTemplate(SearchAutocompleteList) ~= nil then
                v3 = v1.getTemplate(SearchAutocompleteSuggestion) ~= nil
            end
        end
    end

    return v3
end

return function()
    -- Line: 23
    -- upvalues: SduiSharedUtilities (val), Promise (val), SduiLoadTimer (val), SearchAutocompleteSurface (val)
    -- upvalues: u23 (ref), hasAutocompleteTemplates (val), SduiLogger (val), SduiErrors (val)
    local fetchSduiTemplates = SduiSharedUtilities.fetchSduiTemplates

    if fetchSduiTemplates == nil then
        return Promise.reject("Autocomplete requires client-driven templates")
    end

    local v1 = SduiLoadTimer.createLoadTimer((("%*Prewarm"):format(SearchAutocompleteSurface)))
    v1.start("preload")

    return ((fetchSduiTemplates(
        {surfaceKeys = {SearchAutocompleteSurface}, loadTimer = v1},
        u23
    )):andThen(function() -- Line: 35; upvalues: hasAutocompleteTemplates (upval), Promise (upval), u23 (upval)
        if not hasAutocompleteTemplates() then
            return Promise.reject("Autocomplete templates or mapping are missing")
        end

        u23 = false
    end)):catch(function(a1)
        -- Line: 41
        -- upvalues: u23 (upval), SduiLogger (upval), SduiErrors (upval), SearchAutocompleteSurface (upval)
        -- upvalues: Promise (upval)
        u23 = true
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
            {message = tostring(a1), name = SearchAutocompleteSurface},
            SearchAutocompleteSurface
        )

        return Promise.reject(a1)
    end)
end