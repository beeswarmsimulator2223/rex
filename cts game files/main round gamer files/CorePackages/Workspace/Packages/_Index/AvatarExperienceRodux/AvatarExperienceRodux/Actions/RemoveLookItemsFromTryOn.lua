-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.RemoveLookItemsFromTryOn
-- Decompile time: 0.33 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 16; types: a1: string, a2: table, a3: table?
        return {lookId = a1, assetIds = a2, bundleIds = a3}
    end
)