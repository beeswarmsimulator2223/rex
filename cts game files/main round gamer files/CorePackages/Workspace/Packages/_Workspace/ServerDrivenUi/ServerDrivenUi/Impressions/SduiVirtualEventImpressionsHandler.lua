-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiVirtualEventImpressionsHandler
-- Decompile time: 2.99 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local VirtualEvents = require(Parent.VirtualEvents)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local u15 = {}

return function(a1, a2, a3, a4, a5)
    -- Line: 23
    -- upvalues: u15 (val), SduiLogger (val), SduiErrors (val), findAnalyticsFieldInAncestors (val), VirtualEvents (val)
    -- types: a2: table, a3: table, a5: number?
    if #a2 ~= 0 then
        local v1 = a3 or u15

        if #v1 ~= 0 then
            local eventId, v2
            local v3 = tostring(
                (findAnalyticsFieldInAncestors(
                    "channel",
                    {analyticsData = a4},
                    a1.appPage
                ))
            )
            v1 = 0

            for i, j in a2 do
                v2 = a3[j]

                if v2 ~= nil then
                    eventId = v2.eventId

                    if eventId ~= nil and eventId ~= "" then
                        VirtualEvents.fireVirtualEventImpression({
                            virtualEventId = tostring(eventId),
                            universeId = tostring(v2.universeId or ""),
                            channel = v3,
                        })

                        v1 = v1 + 1
                    end
                end
            end

            if v1 == 0 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogVirtualEventImpressions,
                    {
                        name = "SduiVirtualEventImpressionsHandler",
                        message = "No valid items found for impression indexes",
                    },
                    a1.appPage
                )
            end

            return
        end
    end

    SduiLogger.reportError(
        SduiErrors.SduiErrorType.FailedToLogVirtualEventImpressions,
        {
            name = "SduiVirtualEventImpressionsHandler",
            message = ("No entries to log: impressionIndexes=%*, itemAnalyticsDatas=%*"):format(#a2, #(a3 or u15)),
        },
        a1.appPage
    )
end