-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.fetchSearchAutocompleteIfNeeded
-- Decompile time: 4.50 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local HttpService = game:GetService("HttpService")
local DataStatus = require(Parent.DataHydration).DataStatus
local Url = require(Parent.Http).Url
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiTemplateStore = SduiSharedUtilities.getSduiTemplateStore
local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
local prewarmSearchAutocompleteTemplates = require(script.Parent.prewarmSearchAutocompleteTemplates)
local SearchAutocompleteInputDataIdentifier = require(script.Parent.SearchAutocompleteInputDataIdentifier)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)

local function getSearchAutocompleteUrl(a1) -- Line: 20; upvalues: Url (val), HttpService (val); types: a1: string
    return string.format("%sgames-autocomplete/v2/get-suggestion/%s", Url.APIS_URL, HttpService:UrlEncode(a1))
end

return function(a1, a2, a3)
    -- Line: 24
    -- upvalues: getSearchAutocompleteConfigKey (val), prewarmSearchAutocompleteTemplates (val), Parent (val)
    -- upvalues: getSduiApiStore (val), DataStatus (val), SearchAutocompleteInputDataIdentifier (val)
    -- upvalues: SduiResponseType (val), Url (val), HttpService (val), SearchAutocompleteSurface (val)
    -- upvalues: getSduiTemplateStore (val)
    -- types: a1: string, a3: function?
    local u5 = getSearchAutocompleteConfigKey(a1)
    return (prewarmSearchAutocompleteTemplates()):andThen(function()
        -- Line: 30
        -- upvalues: a3 (val), Parent (upval), getSduiApiStore (upval), u5 (val), DataStatus (upval)
        -- upvalues: SearchAutocompleteInputDataIdentifier (upval), SduiResponseType (upval), a1 (val), Url (upval)
        -- upvalues: HttpService (upval), SearchAutocompleteSurface (upval), a2 (val), getSduiTemplateStore (upval)
        -- upvalues: getSearchAutocompleteConfigKey (upval)
        local v1

        if a3 and not a3() then
            return nil
        end

        local search_autocomplete = require(Parent.ServiceContractsProto).apppageplatform.search.search_autocomplete
        local v2 = getSduiApiStore()
        local v3, v4 = v2.getData(u5)
        local u38 = not ((v3.status(false)) == DataStatus.Failed)

        if u38 then
            u38 = not v4

            if u38 then
                u38 = not v2.isInFlight(u5)

                if u38 then
                    u38 = v2.getInputData(u5, SearchAutocompleteInputDataIdentifier) ~= nil
                end
            end
        end

        local fetchIfNeeded = v2.fetchIfNeeded
        local v5 = {enableTemplateCache = true, responseType = SduiResponseType.Protobuf}
        local v6 = a1
        v5.url = string.format("%sgames-autocomplete/v2/get-suggestion/%s", Url.APIS_URL, HttpService:UrlEncode(v6))
        v5.surfaceKey = SearchAutocompleteSurface
        v5.configKey = u5
        v5.loadTimer = a2
        v5.apiProto = search_autocomplete.GetSearchAutocompleteResponse

        function v5.parseTemplateEntriesFromResponse() -- Line: 52
            return {}, {}, {}
        end

        function v5.parseLocalizedLiteralsFromResponse() -- Line: 55; upvalues: getSduiTemplateStore (upval)
            return getSduiTemplateStore().getLocalizedLiterals()
        end

        function v5.isResponseCurrent()
            -- Line: 59
            -- upvalues: getSearchAutocompleteConfigKey (upval), a1 (upval), u5 (upval)
            return (getSearchAutocompleteConfigKey(a1)) == u5
        end

        return (fetchIfNeeded(v5, v1)):andThen(function() -- Line: 63; upvalues: u38 (val)
            return u38
        end)
    end)
end