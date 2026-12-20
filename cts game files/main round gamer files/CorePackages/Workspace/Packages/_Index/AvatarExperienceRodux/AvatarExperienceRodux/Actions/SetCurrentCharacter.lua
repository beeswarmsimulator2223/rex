-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetCurrentCharacter
-- Decompile time: 0.29 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {currentCharacter = a1}
    end
)