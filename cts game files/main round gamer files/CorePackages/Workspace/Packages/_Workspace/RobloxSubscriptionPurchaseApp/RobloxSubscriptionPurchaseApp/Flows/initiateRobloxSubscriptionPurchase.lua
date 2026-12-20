-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.initiateRobloxSubscriptionPurchase
-- Decompile time: 12.90 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local initiateRobloxSubscriptionPurchaseInternal = require(RobloxSubscriptionPurchaseApp.Actions.initiateRobloxSubscriptionPurchaseInternal)
local RobloxSubscriptionOverlayController = require(RobloxSubscriptionPurchaseApp.Flows.RobloxSubscriptionOverlayController)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local SurfaceContext = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceContext)
local SurfaceName = require(RobloxSubscriptionPurchaseApp.Enums.SurfaceName)

require(RobloxSubscriptionPurchaseApp.types)

local Parent = RobloxSubscriptionPurchaseApp.Parent
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local FFlagEnablePlusReferralEntrypointTelemetry = (require(Parent.SharedFlags)).FFlagEnablePlusReferralEntrypointTelemetry

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 21
    -- upvalues: RobloxSubscriptionStore (val), FFlagEnablePlusReferralLandingSheet (val)
    -- upvalues: FFlagEnablePlusReferralEntrypointTelemetry (val), SurfaceContext (val), SurfaceName (val)
    -- upvalues: initiateRobloxSubscriptionPurchaseInternal (val), RobloxSubscriptionOverlayController (val)
    -- types: a3: number?, a8: number?
    local v1 = RobloxSubscriptionStore.get()

    if a2 then
        if a2.onFlowComplete then
            v1.setOnFlowComplete(a2.onFlowComplete)
        end

        if a2.onBackButtonActivated then
            v1.setOnBackButtonActivated(a2.onBackButtonActivated)
        end

        if a2.onCtaOverride then
            v1.setOnCtaOverride(a2.onCtaOverride)
        end
    end

    if a1 then
        v1.setPurchaseUIOptions(a1)
    end

    if a6 then
        v1.setPurchaseFlowOptions(a6)
    end

    if FFlagEnablePlusReferralLandingSheet then
        v1.setReferrerId(a8)
    end

    local v2 = {}

    if a3 ~= nil then
        v2.universeId = a3
    end

    local clientSessionId = if not a7 then nil else a7.clientSessionId
    local entrypoint = if not FFlagEnablePlusReferralEntrypointTelemetry then
        nil
    else
        if not a7 then nil else a7.entrypoint
    local v3 = {
        context = a5 or SurfaceContext.Unspecified,
        surfaceName = a4 or SurfaceName.Unspecified,
        metadata = v2,
        clientSessionId = clientSessionId,
        entrypoint = entrypoint,
    }

    v1.setEntryContext(v3)
    initiateRobloxSubscriptionPurchaseInternal(v3)

    return RobloxSubscriptionOverlayController.render()
end