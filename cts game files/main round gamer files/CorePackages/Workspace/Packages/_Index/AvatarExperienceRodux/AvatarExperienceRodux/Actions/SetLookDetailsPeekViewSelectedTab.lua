-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Actions.SetLookDetailsPeekViewSelectedTab
-- Decompile time: 0.28 ms

return require((script:FindFirstAncestor("AvatarExperienceRodux")).Parent.Rodux).makeActionCreator(
    "SetLookDetailsPeekViewSelectedTab",
    function(a1) -- Line: 10
        return {selectedTab = a1}
    end
)