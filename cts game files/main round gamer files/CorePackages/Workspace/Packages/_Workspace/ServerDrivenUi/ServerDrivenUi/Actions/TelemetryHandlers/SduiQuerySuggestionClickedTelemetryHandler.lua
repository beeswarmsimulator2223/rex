-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiQuerySuggestionClickedTelemetryHandler
-- Decompile time: 9.34 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local querySuggestionClicked = require(Parent.DiscoveryAnalytics).Events.querySuggestionClicked
local getActionTelemetryFieldValue = (require(Parent.SduiCoreSystem)).getActionTelemetryFieldValue
local openSearchResultsWithQueryParams = require(ServerDrivenUi.Actions.openSearchResultsWithQueryParams)

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: getActionTelemetryFieldValue (val), openSearchResultsWithQueryParams (val)
    -- upvalues: querySuggestionClicked (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "queryText")
        or openSearchResultsWithQueryParams.resolveSearchQuery(a1)

    if typeof(v1) == "string" and v1 ~= "" then
        local v2 = getActionTelemetryFieldValue(a1, a2, "itemPosition")
        local v3 = getActionTelemetryFieldValue(a1, a2, "collectionPosition")
        local v4 = getActionTelemetryFieldValue(a1, a2, "collectionId")

        querySuggestionClicked(
            a3.appPage,
            {
                componentType = "Pill",
                pos = if typeof(v2) ~= "number" then nil else v2,
                sortPos = tonumber(v3),
                sortId = if v4 == nil then nil else tostring(v4),
                queryText = v1,
            }
        )
    end
end