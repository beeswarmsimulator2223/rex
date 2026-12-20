-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.RemoveLook
-- Decompile time: 1.08 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 14; types: a1: string
        return {lookId = a1}
    end
)