-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.InventoryRecentSearchTermsAppStorage
-- Decompile time: 0.30 ms

return require(script.Parent.createRecentSearchTermsStorage)(
    "AXInventoryRecentSearches",
    {
        useMemoryStorage = (game:DefineFastFlag("AXInventoryRecentSearchesUseMemStorageDev", false))
            or not (game:GetEngineFeature("AXInventoryRecentSearchesStorageKey")),
    }
)