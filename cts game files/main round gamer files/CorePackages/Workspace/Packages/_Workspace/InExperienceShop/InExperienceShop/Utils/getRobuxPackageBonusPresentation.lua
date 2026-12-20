-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Utils.getRobuxPackageBonusPresentation
-- Decompile time: 1.28 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)
require(InExperienceShop.Api.promoteBonusRobuxPackageToTopPicks)

local BonusPromotionEligibility = require(InExperienceShop.Api.BonusPromotionEligibility)

return function(a1, a2, a3) -- Line: 19; upvalues: BonusPromotionEligibility (val); types: a2: boolean?
    local bonusItemDetails = a1.bonusItemDetails

    if bonusItemDetails == nil then
        return {hasBonusItem = false}
    end

    if a2 ~= true and a3 ~= BonusPromotionEligibility.Ineligible then
        local thumbnail = bonusItemDetails.thumbnail

        if thumbnail == nil then
            return {hasBonusItem = false}
        end

        return {hasBonusItem = true, bonusItemThumbnail = thumbnail}
    end

    return {hasBonusItem = false}
end