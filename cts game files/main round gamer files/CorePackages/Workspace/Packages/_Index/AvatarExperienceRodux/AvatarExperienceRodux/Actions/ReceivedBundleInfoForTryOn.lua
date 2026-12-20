-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.ReceivedBundleInfoForTryOn
-- Decompile time: 0.81 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 12; types: a1: string, a2: string?
        return {itemId = a1, outfitId = a2}
    end
)