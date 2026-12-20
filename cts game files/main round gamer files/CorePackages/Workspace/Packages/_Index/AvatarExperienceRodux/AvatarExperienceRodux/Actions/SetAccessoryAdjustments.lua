-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetAccessoryAdjustments
-- Decompile time: 0.31 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4) -- Line: 13
        return {position = a1, rotation = a2, scale = a3, itemId = a4}
    end
)