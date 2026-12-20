-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiSearchSuggestionClickedTelemetryHandler
-- Decompile time: 4.84 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local isAutocompleteSelectionFresh = require(ServerDrivenUi.Actions.isAutocompleteSelectionFresh)
local OpenSearchResultsWithQueryBridge = require(ServerDrivenUi.System.OpenSearchResultsWithQueryBridge)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: getActionTelemetryFieldValue (val), SduiErrorType (val), isAutocompleteSelectionFresh (val)
    -- upvalues: OpenSearchResultsWithQueryBridge (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "prefix")
    local v2 = getActionTelemetryFieldValue(a1, a2, "searchQuery")
    local v3 = getActionTelemetryFieldValue(a1, a2, "position")

    if typeof(a3.configKey) == "string"
        and typeof(v1) == "string"
        and typeof(v2) == "string"
        and typeof(v3) == "number" then
        if not isAutocompleteSelectionFresh(a3.configKey, v1, v3, v2) then
            return
        end

        OpenSearchResultsWithQueryBridge.runSuggestionClicked(a3.configKey, v1, v2, v3)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            name = "SearchSuggestionClickedTelemetryHandler",
            message = "Expected string configKey, prefix and searchQuery and numeric position",
        },
        a3.appPage
    )
end