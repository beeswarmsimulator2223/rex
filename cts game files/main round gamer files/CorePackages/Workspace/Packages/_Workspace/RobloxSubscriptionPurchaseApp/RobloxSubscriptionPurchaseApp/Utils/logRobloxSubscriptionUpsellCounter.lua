-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter
-- Decompile time: 3.44 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local SurfaceName = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

require(RobloxSubscriptionPurchaseApp.types)
require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)

local FFlagEnablePlusReferralTelemetry = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnablePlusReferralTelemetry)
local FFlagEnablePlusReferralEntrypointTelemetry = (require(Parent.SharedFlags)).FFlagEnablePlusReferralEntrypointTelemetry

function logRobloxSubscriptionUpsellCounter(a1)
    -- Line: 17
    -- upvalues: RobloxSubscriptionStore (val), SurfaceName (val), FFlagEnablePlusReferralTelemetry (val)
    -- upvalues: FFlagEnablePlusReferralEntrypointTelemetry (val), LoggingProtocol (val)
    local v1 = RobloxSubscriptionStore.get()
    local v2 = v1.getEntryContext()
    local v3 = v1.getErrorReason()
    local surfaceName = if not v2 then SurfaceName.Unspecified else v2.surfaceName
    local v4 = if not FFlagEnablePlusReferralTelemetry then nil else v1.getReferrerId()
    local v5 = if not v4 then nil else if not (v4 > 0) then nil else v4
    local entrypoint = if not FFlagEnablePlusReferralEntrypointTelemetry then
        nil
    else
        if not v2 then nil else v2.entrypoint
    local default = LoggingProtocol.default
    local v6 = {surface = surfaceName}
    v6.errorReason = v3 and tostring(v3) or nil
    v6.isReferral = if not v5 then nil else "true"
    v6.entrypoint = entrypoint

    default:logRobloxTelemetryCounter(a1, 1, v6)
end

return logRobloxSubscriptionUpsellCounter