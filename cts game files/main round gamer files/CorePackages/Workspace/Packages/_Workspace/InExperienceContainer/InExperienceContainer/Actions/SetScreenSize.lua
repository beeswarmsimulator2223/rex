-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceContainer.InExperienceContainer.Actions.SetScreenSize
-- Decompile time: 0.48 ms

return require((script:FindFirstAncestor("InExperienceContainer")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {screenSize = a1}
    end
)