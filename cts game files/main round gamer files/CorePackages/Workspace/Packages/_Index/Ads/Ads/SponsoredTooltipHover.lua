-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Ads.Ads.SponsoredTooltipHover
-- Decompile time: 1.01 ms

local Parent = script:FindFirstAncestor("Ads").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local IconWithTooltip = (require(Parent.AppBlox)).IconWithTooltip

return function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), React (val), IconWithTooltip (val), Cryo (val)
    -- types: a1: table
    return React.createElement(
        IconWithTooltip,
        Cryo.Dictionary.join(
            a1,
            {
                triggerPointName = "SponsoredTooltip",
                hoverText = (useLocalization({SponsoredDisclosure = "CoreScripts.Ads.Label.SponsoredAdsDisclosureStatic"})).SponsoredDisclosure,
            }
        )
    )
end