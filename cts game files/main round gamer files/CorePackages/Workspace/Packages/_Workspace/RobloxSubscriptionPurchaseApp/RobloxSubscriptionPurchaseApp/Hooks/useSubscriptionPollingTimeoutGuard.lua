-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useSubscriptionPollingTimeoutGuard
-- Decompile time: 3.83 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local finalizeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local FFlagPlusMembershipConfigChangeCheck = require(Parent.SharedFlags).FFlagPlusMembershipConfigChangeCheck
local FIntPlusUpgradePollingTimeoutSeconds = require(RobloxSubscriptionPurchaseApp.Flags.FIntPlusUpgradePollingTimeoutSeconds)
local u45 = game:DefineFastInt("RobloxSubscriptionPurchasePollingTimeoutSeconds", 4)

return function()
    -- Line: 22
    -- upvalues: RobloxSubscriptionStore (val), React (val), SignalsReact (val), PromptState (val)
    -- upvalues: FFlagPlusMembershipConfigChangeCheck (val), FIntPlusUpgradePollingTimeoutSeconds (val), u45 (val)
    -- upvalues: transitionToError (val), ErrorReason (val), finalizeRobloxSubscriptionUpsellFlow (val)
    local v1 = RobloxSubscriptionStore.get()
    local u6 = React.useRef(v1)
    local u10 = SignalsReact.useSignalState(v1.getPromptState)
    local v2 = {u10, (SignalsReact.useSignalState(v1.getIsNativePurchase))}

    React.useEffect(
        function()
            -- Line: 30
            -- upvalues: u10 (val), PromptState (upval), FFlagPlusMembershipConfigChangeCheck (upval), u6 (val)
            -- upvalues: FIntPlusUpgradePollingTimeoutSeconds (upval), u45 (upval), transitionToError (upval)
            -- upvalues: ErrorReason (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
            if u10 ~= PromptState.SubscriptionStatusPolling then
                return
            end

            local u3 = false
            task.delay(
                if not FFlagPlusMembershipConfigChangeCheck then u45 else if u6.current.getMembershipConfigSnapshot() == nil then u45 else FIntPlusUpgradePollingTimeoutSeconds,
                function()
                    -- Line: 45
                    -- upvalues: u3 (ref), u6 (upval), PromptState (upval), transitionToError (upval)
                    -- upvalues: ErrorReason (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
                    if u3 then
                        return
                    end

                    local current = u6.current

                    if current.getPromptState() == PromptState.SubscriptionStatusPolling then
                        if current.getIsNativePurchase() then
                            transitionToError(ErrorReason.GenericError, "useSubscriptionPollingTimeoutGuard")
                            return
                        end

                        finalizeRobloxSubscriptionUpsellFlow(false)
                    end
                end
            )

            return function() -- Line: 64; upvalues: u3 (ref)
                u3 = true
            end
        end,
        v2
    )
end