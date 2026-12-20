-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.startRobuxUpsellPlusPurchase
-- Decompile time: 4.21 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local AppContext = require(PurchasePrompt.Utils.AppContext)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local WindowState = require(PurchasePrompt.Enums.WindowState)
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local PurchaseClientSessionIdType = RobloxSubscriptionPurchaseApp.PurchaseClientSessionIdType

return function(a1)
    -- Line: 24
    -- upvalues: PromptState (val), WindowState (val), PurchaseClientSessionIdType (val)
    -- upvalues: RobloxSubscriptionPurchaseApp (val), RobloxSubscriptionFlowCompleteReason (val), SurfaceName (val)
    -- upvalues: AppContext (val), SurfaceContext (val)
    -- types: a1: table
    a1.setPromptState(PromptState.BlackbirdUpsellInProgress)
    a1.setWindowState(WindowState.Suspended)

    local v1 = if type(a1.purchaseFlowUUID) ~= "string" or a1.purchaseFlowUUID == "" then
        nil
    else
        {
            clientSessionIdType = PurchaseClientSessionIdType.PurchaseFlowUUID,
            clientSessionId = a1.purchaseFlowUUID,
        }
    local initiateRobloxSubscriptionPurchase = RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase
    local v2 = {
        onFlowComplete = function(a1_2) -- Line: 40; upvalues: a1 (val), RobloxSubscriptionFlowCompleteReason (upval)
            if a1.onFlowEnded then
                a1.onFlowEnded()
            end

            if a1_2 ~= RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded then
                a1.completeRequest()
                return
            end

            if a1.onRobloxSubscriptionUpsellSuccess then
                a1.onRobloxSubscriptionUpsellSuccess()
            end

            a1.retryPurchaseAfterUpsell()
        end,
        onBackButtonActivated = function() -- Line: 53; upvalues: a1 (val), PromptState (upval), WindowState (upval)
            if a1.onFlowEnded then
                a1.onFlowEnded()
            end

            a1.setPromptState(PromptState.RobuxUpsell)
            a1.setWindowState(WindowState.Shown)
        end,
    }
    local v3 = if not v1 then nil else {clientSessionId = v1}

    initiateRobloxSubscriptionPurchase(
        {showBackButton = true},
        v2,
        nil,
        SurfaceName.InGameRobuxUpsell,
        if AppContext.get() ~= AppContext.Enum.IN_APP then SurfaceContext.InGame else SurfaceContext.InApp,
        nil,
        v3
    )
end