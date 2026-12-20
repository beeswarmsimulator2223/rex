-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useRobloxSubscriptionChangedListener
-- Decompile time: 20.88 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Players = game:GetService("Players")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local finalizeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)

return function(a1)
    -- Line: 18
    -- upvalues: RobloxSubscriptionStore (val), React (val), Players (val), PromptState (val)
    -- upvalues: finalizeRobloxSubscriptionUpsellFlow (val)
    -- types: a1: function?
    local u7 = React.useRef((RobloxSubscriptionStore.get()))
    local v1 = {a1}
    local u13 = React.useMemo(
        function() -- Line: 22; upvalues: a1 (val), Players (upval)
            if a1 then
                return a1
            end

            return function() -- Line: 26; upvalues: Players (upval)
                return Players.LocalPlayer
            end
        end,
        v1
    )
    local v2 = {u13}

    React.useEffect(
        function()
            -- Line: 31
            -- upvalues: u13 (val), u7 (val), PromptState (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
            local u1 = u13()

            if not u1 then
                return nil
            end

            local u11 = (u1:GetPropertyChangedSignal("HasRobloxSubscription")):Connect(function()
                -- Line: 37
                -- upvalues: u1 (val), u7 (upval), PromptState (upval), finalizeRobloxSubscriptionUpsellFlow (upval)
                if u1.HasRobloxSubscription ~= true then
                    return
                end

                if u7.current.getPromptState() == PromptState.SubscriptionStatusPolling then
                    finalizeRobloxSubscriptionUpsellFlow(true)
                end
            end)

            return function() -- Line: 52; upvalues: u11 (val)
                if u11 then
                    u11:Disconnect()
                end
            end
        end,
        v2
    )
end