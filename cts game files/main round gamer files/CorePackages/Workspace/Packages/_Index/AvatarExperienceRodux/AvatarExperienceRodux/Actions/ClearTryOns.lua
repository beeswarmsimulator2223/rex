-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.ClearTryOns
-- Decompile time: 0.29 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; types: a1: boolean?
        return {retainTryOnColor = a1}
    end
)