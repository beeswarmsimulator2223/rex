-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.CharacterHistoryStateChangeButtonActivated
-- Decompile time: 0.60 ms

return require((script:FindFirstAncestor("AvatarExperienceCommon")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 25; types: a1: table
        return {
            type = script.Name,
            isUndo = a1.isUndo,
            equipped = a1.equipped,
            tryOn = a1.tryOn,
        }
    end
)