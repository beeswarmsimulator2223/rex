-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiOpenSearchResultsWithQueryTelemetryHandler
-- Decompile time: 1.14 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local openSearchResultsWithQueryDeeplink = require(Parent.DiscoveryAnalytics).Events.openSearchResultsWithQueryDeeplink

require(Parent.SduiCoreSystem)

local openSearchResultsWithQueryParams = require(ServerDrivenUi.Actions.openSearchResultsWithQueryParams)
local FFlagLuaAppSduiSearchAutocomplete = (require(Parent.SharedFlags)).FFlagLuaAppSduiSearchAutocomplete

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: openSearchResultsWithQueryParams (val), FFlagLuaAppSduiSearchAutocomplete (val)
    -- upvalues: openSearchResultsWithQueryDeeplink (val)
    local v1 = openSearchResultsWithQueryParams.resolveSearchQuery(a1)
    local v2 = openSearchResultsWithQueryParams.resolveSearchType(a1)

    if v1 ~= nil and v2 ~= nil then
        if FFlagLuaAppSduiSearchAutocomplete
            and openSearchResultsWithQueryParams.resolveIsAutocompleteSuggestion(a1) then
            return
        end

        openSearchResultsWithQueryDeeplink(
            a3.appPage,
            {kwd = v1, searchType = v2}
        )
    end
end