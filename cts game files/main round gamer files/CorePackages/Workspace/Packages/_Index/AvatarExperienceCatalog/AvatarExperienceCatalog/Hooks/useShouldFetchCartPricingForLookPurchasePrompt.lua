-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useShouldFetchCartPricingForLookPurchasePrompt
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local useHasAtLeastOneCatalogOffer = require(script.Parent.useHasAtLeastOneCatalogOffer)

return function() -- Line: 22; upvalues: useHasAtLeastOneCatalogOffer (val), AvatarExperienceFlags (val)
    local v1 = useHasAtLeastOneCatalogOffer()

    if AvatarExperienceFlags.FFlagPurchasePromptCartPricingRequireOffer and not v1 then
        return false
    end

    return true
end