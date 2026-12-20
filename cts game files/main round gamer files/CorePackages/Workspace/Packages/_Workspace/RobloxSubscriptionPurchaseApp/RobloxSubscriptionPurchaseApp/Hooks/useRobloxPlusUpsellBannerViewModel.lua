-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.useRobloxPlusUpsellBannerViewModel
-- Decompile time: 2.68 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local getRobloxSubscriptionProducts = require(RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts)
local isRobloxPlusFreeTrialEligible = require(RobloxSubscriptionPurchaseApp.Utils.isRobloxPlusFreeTrialEligible)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), getRobloxSubscriptionProducts (val), isRobloxPlusFreeTrialEligible (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: getRobloxSubscriptionProducts (upval), u5 (val), isRobloxPlusFreeTrialEligible (upval)
            local u0 = false
            ;((getRobloxSubscriptionProducts()):andThen(function(a1)
                -- Line: 24
                -- upvalues: u0 (ref), u5 (upval), isRobloxPlusFreeTrialEligible (upval)
                if not u0 then
                    u5(isRobloxPlusFreeTrialEligible(a1))
                end
            end)):catch(function() -- Line: 29; upvalues: u0 (ref), u5 (upval)
                if not u0 then
                    u5(false)
                end
            end)

            return function() -- Line: 35; upvalues: u0 (ref)
                u0 = true
            end
        end,
        {}
    )

    local v2 = {}
    local freeTrialText = if not v1 then a1.subscribeText else a1.freeTrialText
    v2.actionText = freeTrialText

    return v2
end