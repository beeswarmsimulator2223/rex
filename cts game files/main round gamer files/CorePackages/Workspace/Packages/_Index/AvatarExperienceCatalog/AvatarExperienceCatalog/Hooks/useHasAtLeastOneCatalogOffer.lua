-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useHasAtLeastOneCatalogOffer
-- Decompile time: 1.06 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Signals = require(Parent.Signals)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useAXCatalogStoreContext = require(AvatarExperienceCatalog.Context.useAXCatalogStoreContext)

require(AvatarExperienceCatalog.Stores.createCatalogOffersBannerStore)

local u23 = Signals.createSignal(nil)

return function() -- Line: 32; upvalues: useAXCatalogStoreContext (val), u23 (val), useSignalState (val)
    local catalogOffersBannerStore = useAXCatalogStoreContext().catalogOffersBannerStore
    local v1 = useSignalState(if catalogOffersBannerStore == nil then u23 else catalogOffersBannerStore.getPayload)

    if v1 == nil then
        return false
    end

    local offers = v1.offers
    local v2 = false

    if offers ~= nil then
        v2 = #offers > 0
    end

    return v2
end