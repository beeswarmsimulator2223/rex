-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetLastToggledLookType
-- Decompile time: 0.44 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 14; types: a1: table
        return {lastToggledLookType = a1.lastToggledLookType}
    end
)