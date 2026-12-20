-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellTelemetryEvent
-- Decompile time: 2.66 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local SurfaceName = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

require(RobloxSubscriptionPurchaseApp.types)

function logRobloxSubscriptionUpsellTelemetryEvent(a1, a2)
    -- Line: 12
    -- upvalues: RobloxSubscriptionStore (val), SurfaceName (val), LoggingProtocol (val)
    -- types: a2: table?
    local v1 = RobloxSubscriptionStore.get().getEntryContext()
    local surfaceName = if not v1 then SurfaceName.Unspecified else v1.surfaceName
    local v2 = {surface = surfaceName}

    if a2 then
        for i, j in a2 do
            v2[i] = j
        end
    end

    LoggingProtocol.default:logRobloxTelemetryEvent(
        a1,
        {},
        v2
    )
end

return logRobloxSubscriptionUpsellTelemetryEvent