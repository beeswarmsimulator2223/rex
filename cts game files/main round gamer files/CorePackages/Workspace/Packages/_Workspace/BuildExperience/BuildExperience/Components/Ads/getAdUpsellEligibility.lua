-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.getAdUpsellEligibility
-- Decompile time: 1.40 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local AdCampaignEligibility = require(Parent.DataHydration.AdCampaignEligibility)
local adCampaignEligibilityUtils = require(script.Parent.adCampaignEligibilityUtils)
local u15 = {isEligible = false, freePromotionsRemaining = 0, isResolved = true}
local u16 = {isEligible = false, freePromotionsRemaining = 0, isResolved = false}

return function(a1, a2)
    -- Line: 47
    -- upvalues: u15 (val), AdCampaignEligibility (val), u16 (val), adCampaignEligibilityUtils (val)
    -- types: a1: number?
    if a1 ~= nil and a1 ~= 0 then
        local v1 = (a2 or AdCampaignEligibility.getAdCampaignEligibilityStore(false)).getAndFetchEligibility(a1)

        if v1.status(false) ~= "Ready" then
            return u16
        end

        local v2 = v1.data(false)

        if not adCampaignEligibilityUtils.isEligibleForFreePromotion(v2) then
            return u15
        end

        return {
            isEligible = true,
            isResolved = true,
            freePromotionsRemaining = adCampaignEligibilityUtils.freeCreditsRemaining(v2),
        }
    end

    return u15
end