-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RoduxSquads.RoduxSquads.Actions.CurrentExperienceInviteUpdated
-- Decompile time: 0.47 ms

return require((script:FindFirstAncestor("RoduxSquads")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 5
        return {payload = {experienceInvite = a1}}
    end
)