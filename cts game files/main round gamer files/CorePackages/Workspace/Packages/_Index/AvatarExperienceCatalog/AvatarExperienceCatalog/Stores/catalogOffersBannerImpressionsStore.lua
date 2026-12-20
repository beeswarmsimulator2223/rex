-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.catalogOffersBannerImpressionsStore
-- Decompile time: 0.38 ms

local u0 = {}
return {
    hasSeenOfferId = function(a1) -- Line: 3; upvalues: u0 (ref); types: a1: string
        return u0[a1] == true
    end,
    addOfferId = function(a1) -- Line: 7; upvalues: u0 (ref); types: a1: string
        u0[a1] = true
    end,
    clearOfferIds = function() -- Line: 11; upvalues: u0 (ref)
        u0 = {}
    end,
}