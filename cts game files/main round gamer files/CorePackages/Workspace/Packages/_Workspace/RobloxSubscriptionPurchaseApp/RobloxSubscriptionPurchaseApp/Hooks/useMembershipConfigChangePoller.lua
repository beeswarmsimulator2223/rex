-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useMembershipConfigChangePoller
-- Decompile time: 7.63 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local RobloxSubscriptionSignals = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionSignals)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local finalizeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local getRobloxSubscriptionMembershipConfig = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionMembershipConfig)
local MembershipConfigChangeCheck = require(RobloxSubscriptionPurchaseApp.Utils.MembershipConfigChangeCheck)
local FIntPlusUpgradePollingIntervalMs = require(RobloxSubscriptionPurchaseApp.Flags.FIntPlusUpgradePollingIntervalMs)

return function()
    -- Line: 19
    -- upvalues: RobloxSubscriptionStore (val), React (val), SignalsReact (val), PromptState (val)
    -- upvalues: FIntPlusUpgradePollingIntervalMs (val), getRobloxSubscriptionMembershipConfig (val)
    -- upvalues: MembershipConfigChangeCheck (val), RobloxSubscriptionSignals (val)
    -- upvalues: finalizeRobloxSubscriptionUpsellFlow (val)
    local v1 = RobloxSubscriptionStore.get()
    local u6 = React.useRef(v1)
    local u10 = SignalsReact.useSignalState(v1.getPromptState)
    local v2 = {u10}

    React.useEffect(
        function()
            -- Line: 25
            -- upvalues: u10 (val), PromptState (upval), u6 (val), FIntPlusUpgradePollingIntervalMs (upval)
            -- upvalues: getRobloxSubscriptionMembershipConfig (upval), MembershipConfigChangeCheck (upval)
            -- upvalues: RobloxSubscriptionSignals (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
            local scheduleCheck

            if u10 ~= PromptState.SubscriptionStatusPolling then
                return nil
            end

            local current = u6.current
            local u7 = current.getMembershipConfigSnapshot()

            if u7 == nil then
                return nil
            end

            local u9 = false

            local function isStillPolling() -- Line: 37; upvalues: u9 (ref), current (val), PromptState (upval)
                return not u9
                    and current.getPromptState() == PromptState.SubscriptionStatusPolling
            end

            function scheduleCheck()
                -- Line: 41
                -- upvalues: FIntPlusUpgradePollingIntervalMs (upval), u9 (ref), current (val), PromptState (upval)
                -- upvalues: getRobloxSubscriptionMembershipConfig (upval), MembershipConfigChangeCheck (upval)
                -- upvalues: u7 (val), RobloxSubscriptionSignals (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
                -- upvalues: scheduleCheck (val)
                task.delay(
                    FIntPlusUpgradePollingIntervalMs / 1000,
                    function()
                        -- Line: 42
                        -- upvalues: u9 (upval), current (upval), PromptState (upval)
                        -- upvalues: getRobloxSubscriptionMembershipConfig (upval), MembershipConfigChangeCheck (upval)
                        -- upvalues: u7 (upval), RobloxSubscriptionSignals (upval)
                        -- upvalues: finalizeRobloxSubscriptionUpsellFlow (upval), scheduleCheck (upval)
                        if u9
                            or not (current.getPromptState() == PromptState.SubscriptionStatusPolling) then
                            return
                        end

                        ;(getRobloxSubscriptionMembershipConfig()):andThen(function(a1)
                            -- Line: 46
                            -- upvalues: u9 (upval), current (upval), PromptState (upval)
                            -- upvalues: MembershipConfigChangeCheck (upval), u7 (upval)
                            -- upvalues: RobloxSubscriptionSignals (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
                            -- upvalues: scheduleCheck (upval)
                            local v1 = not u9
                                and current.getPromptState() == PromptState.SubscriptionStatusPolling

                            if not v1 then
                                return
                            end

                            if a1 ~= nil and MembershipConfigChangeCheck.isChanged(u7, a1) then
                                v1 = RobloxSubscriptionSignals.get()
                                v1.setHasRobloxSubscriptionUpgradedThisSession(true)

                                if next(u7) ~= nil and v1.getHasRobloxSubscription() then
                                    v1.setExistingSubscriptionUpgradedThisSession(true)
                                end

                                finalizeRobloxSubscriptionUpsellFlow(true)

                                return
                            end

                            scheduleCheck()
                        end)
                    end
                )
            end

            task.delay(
                FIntPlusUpgradePollingIntervalMs / 1000,
                function()
                    -- Line: 42
                    -- upvalues: u9 (ref), current (val), PromptState (upval)
                    -- upvalues: getRobloxSubscriptionMembershipConfig (upval), MembershipConfigChangeCheck (upval)
                    -- upvalues: u7 (val), RobloxSubscriptionSignals (upval)
                    -- upvalues: finalizeRobloxSubscriptionUpsellFlow (upval), scheduleCheck (val)
                    if u9 or not (current.getPromptState() == PromptState.SubscriptionStatusPolling) then
                        return
                    end

                    ;(getRobloxSubscriptionMembershipConfig()):andThen(function(a1)
                        -- Line: 46
                        -- upvalues: u9 (upval), current (upval), PromptState (upval)
                        -- upvalues: MembershipConfigChangeCheck (upval), u7 (upval), RobloxSubscriptionSignals (upval)
                        -- upvalues: finalizeRobloxSubscriptionUpsellFlow (upval), scheduleCheck (upval)
                        local v1 = not u9
                            and current.getPromptState() == PromptState.SubscriptionStatusPolling

                        if not v1 then
                            return
                        end

                        if a1 ~= nil and MembershipConfigChangeCheck.isChanged(u7, a1) then
                            v1 = RobloxSubscriptionSignals.get()
                            v1.setHasRobloxSubscriptionUpgradedThisSession(true)

                            if next(u7) ~= nil and v1.getHasRobloxSubscription() then
                                v1.setExistingSubscriptionUpgradedThisSession(true)
                            end

                            finalizeRobloxSubscriptionUpsellFlow(true)

                            return
                        end

                        scheduleCheck()
                    end)
                end
            )

            return function() -- Line: 66; upvalues: u9 (ref)
                u9 = true
            end
        end,
        v2
    )
end