-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Utils.reportBulkPurchaseRequestCounters
-- Decompile time: 3.17 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local BulkPurchaseCountersEnum = require(BulkPurchaseApp.Enums.BulkPurchaseCountersEnum)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXMoreBulkPurchaseCounters = require(BulkPurchaseApp.Flags.FFlagAXMoreBulkPurchaseCounters)
local u21 = {}
u21[BulkPurchaseCountersEnum.BulkPurchaseRequestedCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase is requested",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchaseRequestedCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchaseSucceededCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase has succeeded",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchaseSucceededCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchaseFailedCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase has failed",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchaseFailedCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchaseRefreshFailedCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase refresh has failed",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchaseRefreshFailedCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchasePlusUpsellInitatedCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase server plus upsell is initiated",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchasePlusUpsellInitatedCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchasePlusUpsellSucceededCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase server plus upsell is successful",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchasePlusUpsellSucceededCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchasePlusUpsellFailedCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase server plus upsell has failed",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchasePlusUpsellFailedCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 9, 23},
}
u21[BulkPurchaseCountersEnum.BulkPurchasePartialSuccessCounter] = {
    throttlingPercentage = 100,
    description = "Counter fired when bulk purchase has partially succeeded",
    links = "",
    eventName = BulkPurchaseCountersEnum.BulkPurchasePartialSuccessCounter,
    backends = {LoggingProtocol.TelemetryBackends.Counter},
    lastUpdated = {2026, 10, 26},
}

return function(a1, a2)
    -- Line: 79
    -- upvalues: FFlagAXAddPlusUpsellToBulkPurchase (val), FFlagAXMoreBulkPurchaseCounters (val), LoggingProtocol (val)
    -- upvalues: u21 (val)
    -- types: a2: table?
    local v1 = {FFlagAXAddPlusUpsellToBulkPurchase = tostring(FFlagAXAddPlusUpsellToBulkPurchase)}

    if FFlagAXMoreBulkPurchaseCounters and a2 then
        for i, j in a2 do
            v1[i] = j
        end
    end

    LoggingProtocol.default:logRobloxTelemetryCounter(u21[a1], 1, v1)
end