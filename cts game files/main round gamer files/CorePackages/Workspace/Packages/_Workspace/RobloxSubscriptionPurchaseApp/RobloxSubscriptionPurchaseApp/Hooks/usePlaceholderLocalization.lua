-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Hooks.usePlaceholderLocalization
-- Decompile time: 2.43 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local FFlagSubscriptionSheetCampaignLocalizations = (require(Parent.SharedFlags)).FFlagSubscriptionSheetCampaignLocalizations
local u20 = {
    ["Feature.RobloxSubscription.Heading.TTGrant"] = "Lorem ipsum dolor sit amet",
    ["Feature.RobloxSubscription.Description.TTGrant"] = "Consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore.",
    ["Feature.RobloxSubscription.Action.TTClaim"] = "Lorem ipsum",
    ["Feature.RobloxSubscription.Label.TTBenefitCustomize"] = "Lorem ipsum dolor",
    ["Feature.RobloxSubscription.Label.TTBenefitDiscount"] = "Sit amet consectetur",
    ["Feature.RobloxSubscription.Label.TTBenefitPrivateServer"] = "Adipiscing elit sed",
    ["Feature.RobloxSubscription.Label.TTBenefitRobux"] = "Eiusmod tempor incididunt",
}
local u28 = {}

return function(a1)
    -- Line: 33
    -- upvalues: FFlagSubscriptionSheetCampaignLocalizations (val), SignalsReact (val), CampaignLocalizations (val)
    -- upvalues: u28 (val), React (val), u20 (val)
    -- types: a1: table
    local u7 = if not FFlagSubscriptionSheetCampaignLocalizations then
        u28
    else
        SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
    return React.useMemo(
        function()
            -- Line: 37
            -- upvalues: a1 (val), u7 (val), FFlagSubscriptionSheetCampaignLocalizations (upval), u20 (upval)
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                v1 = u7[j]

                if not FFlagSubscriptionSheetCampaignLocalizations or not v1 then
                    v2[i] = u20[j] or j
                else
                    v2[i] = v1
                end
            end

            return v2
        end,
        {a1, u7}
    )
end