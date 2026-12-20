-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSearchResultsWithQueryAction
-- Decompile time: 4.25 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local OpenSearchResultsWithQueryBridge = require(Parent.ServerDrivenUi).OpenSearchResultsWithQueryBridge
local openSearchResultsWithQueryParams = require(ServerDrivenUi.Actions.openSearchResultsWithQueryParams)
local FFlagLuaAppSduiSearchAutocomplete = require(Parent.SharedFlags).FFlagLuaAppSduiSearchAutocomplete
local isAutocompleteSelectionFresh = require(ServerDrivenUi.Actions.isAutocompleteSelectionFresh)
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

local function reportInvalidParam(a1, a2, a3)
    -- Line: 27
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.OpenSearchResultsWithQuery, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: openSearchResultsWithQueryParams (val), SduiErrorType (val), SduiActionType (val)
    -- upvalues: FFlagLuaAppSduiSearchAutocomplete (val), getActionTelemetryFieldValue (val)
    -- upvalues: isAutocompleteSelectionFresh (val), OpenSearchResultsWithQueryBridge (val)
    -- types: a4: userdata?
    local v1 = openSearchResultsWithQueryParams.resolveSearchQuery(a1)

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Invalid or missing searchQuery",
                propName = "searchQuery",
                name = SduiActionType.OpenSearchResultsWithQuery,
            },
            a3.appPage
        )
        return
    end

    local v2 = openSearchResultsWithQueryParams.resolveSearchType(a1)

    if v2 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Invalid, unknown, or unsupported searchType",
                propName = "searchType",
                name = SduiActionType.OpenSearchResultsWithQuery,
            },
            a3.appPage
        )
        return
    end

    if FFlagLuaAppSduiSearchAutocomplete
        and openSearchResultsWithQueryParams.resolveIsAutocompleteSuggestion(a1) then
        local v3 = getActionTelemetryFieldValue(a1, a2, "prefix")
        local v4 = getActionTelemetryFieldValue(a1, a2, "position")

        if typeof(v3) == "string"
            and typeof(v4) == "number"
            and isAutocompleteSelectionFresh(a3.configKey, v3, v4, v1) then
            OpenSearchResultsWithQueryBridge.run(v1, v2, true, a3.configKey)
            return
        end

        return
    end

    OpenSearchResultsWithQueryBridge.run(v1, v2)
end