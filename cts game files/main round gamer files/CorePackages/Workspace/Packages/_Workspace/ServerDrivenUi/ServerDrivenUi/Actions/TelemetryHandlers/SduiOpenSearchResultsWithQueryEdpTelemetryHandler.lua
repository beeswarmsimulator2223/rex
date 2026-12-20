-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiOpenSearchResultsWithQueryEdpTelemetryHandler
-- Decompile time: 6.58 ms

local Players = game:GetService("Players")
local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local gameDetailsSubpage = require(Parent.DiscoveryAnalytics).Events.gameDetailsSubpage
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local openSearchResultsWithQueryParams = require(ServerDrivenUi.Actions.openSearchResultsWithQueryParams)
local SduiOpenSearchResultsWithQueryTelemetryHandler = require(ServerDrivenUi.Actions.TelemetryHandlers.SduiOpenSearchResultsWithQueryTelemetryHandler)

return function(a1, a2, a3)
    -- Line: 28
    -- upvalues: openSearchResultsWithQueryParams (val), getActionTelemetryFieldValue (val), SduiErrorType (val)
    -- upvalues: SduiOpenSearchResultsWithQueryTelemetryHandler (val), gameDetailsSubpage (val), Players (val)
    local v1 = openSearchResultsWithQueryParams.resolveSearchQuery(a1)
    local v2 = openSearchResultsWithQueryParams.resolveSearchType(a1)

    if v1 ~= nil and v2 ~= nil then
        local v3
        local v4 = getActionTelemetryFieldValue(a1, a2, "subpage")
        local v5 = getActionTelemetryFieldValue(a1, a2, "universeId")
        local v6 = getActionTelemetryFieldValue(a1, a2, "placeId")
        local v7 = getActionTelemetryFieldValue(a1, a2, "eventContext")

        if typeof(v7) ~= "string" or v7 == "" then
            a3.dependencies.logger.reportError(
                SduiErrorType.InvalidActionParams,
                {
                    name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                    message = "Missing or non-string `eventContext` (set on analyticsData for EDP subpage taps)",
                    propName = "eventContext",
                },
                a3.appPage
            )

            v3 = ""
        else
            v3 = v7
        end

        if typeof(v4) == "string" and v4 ~= "" then
            if typeof(v6) == "string" then
                if v6 == "" then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                            propName = "placeId",
                            message = ("Invalid placeId (expected string or number, got %*)"):format((typeof(v6))),
                        },
                        a3.appPage
                    )

                    v6 = ""
                end
            elseif typeof(v6) ~= "number" or v6 == "" then
                a3.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                        propName = "placeId",
                        message = ("Invalid placeId (expected string or number, got %*)"):format((typeof(v6))),
                    },
                    a3.appPage
                )

                v6 = ""
            end

            if typeof(v5) == "string" then
                if v5 == "" then
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                            propName = "universeId",
                            message = ("Invalid universeId (expected string or number, got %*)"):format((typeof(v5))),
                        },
                        a3.appPage
                    )

                    v5 = ""
                end
            elseif typeof(v5) ~= "number" or v5 == "" then
                a3.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                        propName = "universeId",
                        message = ("Invalid universeId (expected string or number, got %*)"):format((typeof(v5))),
                    },
                    a3.appPage
                )

                v5 = ""
            end

            SduiOpenSearchResultsWithQueryTelemetryHandler(a1, a2, a3)

            gameDetailsSubpage(
                {
                    ctx = "OpenSearchResultsWithQuery",
                    uid = tostring(if not Players.LocalPlayer then "" else Players.LocalPlayer.UserId),
                    placeId = tostring(v6),
                    subpage = v4,
                    universeId = tostring(v5),
                    action = v1,
                },
                v3
            )

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "SduiOpenSearchResultsWithQueryEdpTelemetryHandler",
                message = "Missing or non-string `subpage` (set on analyticsData for EDP subpage taps)",
                propName = "subpage",
            },
            a3.appPage
        )
    end
end