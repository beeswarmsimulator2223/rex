-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiQueryImpressionsHandler
-- Decompile time: 4.31 ms

local Parent = (script:FindFirstAncestor("ServerDrivenUi")).Parent
local TelemetryService = game:GetService("TelemetryService")
local SduiErrors = (require(Parent.SduiCoreSystem)).SduiErrors
local u20 = game:DefineFastInt("SduiQueryImpressionsThrottlingHundredthsPercent", 10000)

return function(a1, a2, a3, a4, a5)
    -- Line: 26
    -- upvalues: SduiErrors (val), u20 (val), TelemetryService (val)
    -- types: a2: table, a3: table, a5: number?
    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.FailedToLogQueryImpressions,
            {name = "SduiQueryImpressionsHandler", message = "Missing collectionAnalyticsData"},
            a1.appPage
        )
        return
    end

    if #a2 ~= 0 and #a3 ~= 0 then
        local v1
        local v2 = {}
        local v3 = {}

        for i, j in a2 do
            v1 = a3[j]

            if not v1 then
                a1.dependencies.logger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogQueryImpressions,
                    {
                        name = "SduiQueryImpressionsHandler",
                        message = ("Missing itemData at index %*"):format(j),
                    },
                    a1.appPage
                )
            else
                table.insert(v2, j)
                table.insert(v3, v1.queryText or "")
            end
        end

        if #v3 == 0 then
            return
        end

        TelemetryService:LogEvent(
            {
                eventName = "queryImpressions",
                description = "Fired when query suggestion items are visible in an SDUI collection",
                backends = {"EventIngest"},
                throttlingPercentage = u20,
                lastUpdated = {26, 6, 24},
            },
            {
                eventContext = a1.appPage,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = {
                    absPositions = table.concat(v2, ","),
                    queryTexts = table.concat(v3, ","),
                    sortPos = a4.collectionPosition,
                    sortId = tostring(a4.collectionId),
                    componentType = a4.collectionComponentType or "Pill",
                },
            }
        )
    end
end