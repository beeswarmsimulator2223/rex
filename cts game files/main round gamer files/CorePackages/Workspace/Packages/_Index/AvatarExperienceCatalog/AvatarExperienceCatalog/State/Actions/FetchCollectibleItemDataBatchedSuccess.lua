-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.State.Actions.FetchCollectibleItemDataBatchedSuccess
-- Decompile time: 0.36 ms

return require((script:FindFirstAncestor("AvatarExperienceCatalog")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 14; types: a1: table
        return {collectibleItemData = a1.collectibleItemData}
    end
)