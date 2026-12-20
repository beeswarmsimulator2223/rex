-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useOfferModalText
-- Decompile time: 1.17 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local useLocalization = require(InExperienceShop.Parent.Localization).Hooks.useLocalization

return function(a1, a2) -- Line: 9; upvalues: useLocalization (val); types: a1: string, a2: string?
    local v1 = useLocalization({
        viewTerms = "Feature.Catalog.Action.ViewTerms",
        descriptionWithTime = {
            "Feature.InExperienceShop.Label.DescriptionWithTime",
            description = a1,
            timeRemaining = (useLocalization({endTime = {"Feature.InExperienceShop.Label.EndTime", timeRemaining = a2 or ""}})).endTime,
        },
    })
    return {
        bodyText = if a2 == nil then a1 else v1.descriptionWithTime,
        viewTermsText = v1.viewTerms,
    }
end