-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdPlayer.AdPlayer.components.TestAdDisclaimerComponent
-- Decompile time: 1.67 ms

local Parent = script:FindFirstAncestor("AdPlayer").Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local u20 = {
    eligibleDisclaimer = "CoreScripts.Ads.Label.RewardedVideoEligibleDisclaimer",
    ineligibleDisclaimer = "CoreScripts.Ads.Label.RewardedVideoIneligibleDisclaimer",
}

return function(a1)
    -- Line: 18
    -- upvalues: useLocalization (val), u20 (val), useTokens (val), React (val), Text (val)
    -- types: a1: table
    local v1 = useLocalization(u20)
    local v2 = useTokens()
    local createElement = React.createElement
    local v3 = {
        tag = "bg-over-media-0 padding-medium radius-medium auto-xy text-body-large anchor-top-center",
        Position = UDim2.new(0.5, 0, 0, v2.Gap.XLarge),
    }
    local eligibleDisclaimer = if not a1.isEligible then
        v1.ineligibleDisclaimer
    else
        v1.eligibleDisclaimer
    v3.Text = eligibleDisclaimer

    return createElement(Text, v3)
end